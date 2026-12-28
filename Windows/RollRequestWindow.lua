local LibCustomGlow = LibStub("LibCustomGlow-1.0");

-- The window only has room for so many roll buttons at its minimum width. Tiers past this many
-- can still be rolled for by typing /roll 1-N in chat.
local MAX_ROLL_BUTTONS = 6;

local ROLL_BUTTON_ICON =
{
    Normal    = "Interface\\Buttons\\UI-GroupLoot-Dice-Up",
    Highlight = "Interface\\Buttons\\UI-GroupLoot-Dice-Highlight",
    Pushed    = "Interface\\Buttons\\UI-GroupLoot-Dice-Down",
};
local PASS_BUTTON_ICON =
{
    Normal    = "Interface\\Buttons\\UI-GroupLoot-Pass-Up",
    Highlight = "Interface\\Buttons\\UI-GroupLoot-Pass-Highlight",
    Pushed    = "Interface\\Buttons\\UI-GroupLoot-Pass-Down",
};

-- The first roll button is defined in RollRequestWindow.xml, the rest are created on demand and
-- reused, so a tiered roll can offer one button per tier instead of being stuck with three.
local function CreateRollButton(frame)
    local button = CreateFrame("Button", nil, frame);
    button:SetSize(32, 32);
    button:SetPoint("TOP", frame.LabelSender, "BOTTOM", 0, -5);
    button:SetNormalTexture(ROLL_BUTTON_ICON.Normal);
    button:SetHighlightTexture(ROLL_BUTTON_ICON.Highlight, "ADD");
    button:SetPushedTexture(ROLL_BUTTON_ICON.Pushed);
    button.rollMax = 0;
    button.phase = "";

    local multi = button:CreateFontString(nil, "OVERLAY", "GameFontNormalOutline");
    multi:SetAllPoints(button);
    multi:SetJustifyV("BOTTOM");
    multi:SetTextColor(0, 1, 0);
    multi:Hide();
    button.Multi = multi;

    local passedIcon = CreateFrame("Button", nil, button);
    passedIcon:SetPoint("TOPLEFT", button, "TOPLEFT");
    passedIcon:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT");
    passedIcon:SetNormalTexture(PASS_BUTTON_ICON.Normal);
    passedIcon:SetHighlightTexture(PASS_BUTTON_ICON.Highlight, "ADD");
    passedIcon:SetPushedTexture(PASS_BUTTON_ICON.Pushed);
    passedIcon:Disable();
    passedIcon:Hide();
    button.PassedIcon = passedIcon;

    -- Reuse the scripts from the first roll button so every tier behaves the same
    for _, script in ipairs({ "OnClick", "OnEnter", "OnLeave" }) do
        button:SetScript(script, frame.ButtonRoll1:GetScript(script));
    end

    return button;
end

-- Returns the roll button for the given index, creating it if it doesn't exist yet
local function GetRollButton(frame, index)
    frame.RollButtons = frame.RollButtons or { frame.ButtonRoll1, frame.ButtonRoll2, frame.ButtonRoll3 };
    while #frame.RollButtons < index do
        table.insert(frame.RollButtons, CreateRollButton(frame));
    end
    return frame.RollButtons[index];
end

-- Returns the roll button rolling for the given maximum, if the current roll offers one
local function GetRollButtonByMax(frame, rollMax)
    for i = 1, frame.RollButtonCount or 0 do
        if frame.RollButtons[i].rollMax == rollMax then
            return frame.RollButtons[i];
        end
    end
end

-- Marks the first roll button that hasn't been used or passed yet as passed
local function MarkNextRollButtonPassed(frame)
    for i = 1, frame.RollButtonCount or 0 do
        local button = frame.RollButtons[i];
        if not button:IsEnabled() and not button.PassedIcon:IsShown() then
            button.PassedIcon:Show();
            return true;
        end
    end
    return false;
end

-- Builds the list of rolls the request offers, highest roll first. Tiered rolls offer one roll per
-- configured phase, counted down from 100 just like the server does (100, 99, 98, 97, ...).
local function GetRollTiers(roll)
    local tiers = { };
    if not roll.Tiered then
        table.insert(tiers, { Max = 100, Phase = roll.Phases and roll.Phases[1] or "" });
    elseif roll.Phases and roll.Phases[1] then
        for i, phase in ipairs(roll.Phases) do
            if i > MAX_ROLL_BUTTONS then
                break;
            end
            table.insert(tiers, { Max = 101 - i, Phase = phase });
        end
    else
        -- No phases configured, fall back to the three default tiers
        for i = 1, 3 do
            table.insert(tiers, { Max = 101 - i, Phase = "" });
        end
    end
    return tiers;
end

local function RollRequested(self, sender, item, players, custom, duration, maxDuration, phases, acceptRollsAfterTimerEnded, tiered, autoRoll, example)
    local frame = LootReserveRollRequestWindow;
    
    if item:GetID() == 0 and self.RollRequest and self.RollRequest.Example then
        return;
    end

    if LibCustomGlow then
        LibCustomGlow.ButtonGlow_Stop(frame.ItemFrame.IconGlow);
    end

    frame:Hide();
    
    if item:GetID() == 0 then
        return;
    end

    local _, myCount = LootReserve:GetReservesData(players, LootReserve:Me());
    
    if not example then
        if LootReserve.Client.Settings.RollRequestAutoRollReserved == LootReserve.Constants.ReservesAutoRoll.Always then
            autoRoll = true;
        elseif LootReserve.Client.Settings.RollRequestAutoRollReserved == LootReserve.Constants.ReservesAutoRoll.Never then
            autoRoll = false;
        end
        if autoRoll and not custom and (myCount or 0) > 0 then
            LootReserve:PrintMessage("Automatically rolling on reserved item: %s%s", item:GetLink(), (myCount or 1) > 1 and ("x" .. myCount) or "");
            if not LootReserve.Client.Settings.RollRequestAutoRollNotified then
                LootReserve:PrintError("Automatic rolling on reserved items can be disabled in Reserve window settings. (/reserve)");
                LootReserve.Client.Settings.RollRequestAutoRollNotified = true;
            end
            for i = 1, myCount or 1 do
                RandomRoll(1, 100);
            end
            return;
        end
        
        if not self.Settings.RollRequestShow then return; end
        if not LootReserve:Contains(players, LootReserve:Me()) then return; end
        if custom and not self.Settings.RollRequestShowUnusable and (not LootReserve.ItemConditions:IsItemUsableByMe(item:GetID()) and (not self.Settings.RollRequestShowUnusableBoE or item:IsBindOnPickup())) then return; end
    end
    
    local isFavorite = self:IsFavorite(item:GetID());
    if not isFavorite then
        for _, rewardID in ipairs(LootReserve.Data:GetTokenRewards(item:GetID()) or { }) do
            if self:IsFavorite(rewardID) then
                isFavorite = true;
                break;
            end
        end
    end

    self.RollRequest =
    {
        Sender      = sender,
        Item        = item,
        Custom      = custom or nil,
        Tiered      = tiered or nil,
        Duration    = duration,
        MaxDuration = maxDuration and maxDuration > 0 and maxDuration or nil,
        Phases      = phases,
        Example     = example,
        Count       = myCount,
        Persistent  = acceptRollsAfterTimerEnded,
    };
    local roll = self.RollRequest;

    local description = LootReserve:GetItemDescription(item:GetID(), true);
    local name, link, texture = item:GetNameLinkTexture();

    frame.Sender = sender;
    frame.Item = item;
    frame.Roll = roll;
    local text = format("%s %ss for you to roll%s:", LootReserve:ColoredPlayer(roll.Sender), roll.Custom and "offer" or "ask", roll.Custom and (roll.Phases[1] and format(" for |n|cFF00FF00%s|r", roll.Tiered and strjoin(", ", unpack(roll.Phases)) or roll.Phases[1]) or "") or " on a reserved item");
    frame.LabelSender:SetText(text);
    frame.ItemFrame.Icon:SetTexture(texture);
    frame.ItemFrame.Name:SetText((link or name or "|cFFFF4000Loading...|r"):gsub("[%[%]]", ""));
    frame.ItemFrame.Misc:SetText(description);
    frame.ItemFrame.Favorite:SetShown(isFavorite);
    
    local tiers = GetRollTiers(roll);
    local buttons = { };
    for i = 1, #tiers do
        buttons[i] = GetRollButton(frame, i);
    end
    frame.RollButtonCount = #tiers;
    for i, button in ipairs(frame.RollButtons) do
        if i > #tiers then
            button:Hide();
        else
            button:Disable();
            button:SetAlpha(0.25);
            button.rollMax = tiers[i].Max;
            button.phase = tiers[i].Phase;
            button.PassedIcon:Hide();
        end
    end
    frame.ButtonPass:Disable();
    frame.ButtonPass:SetAlpha(0.25);
    
    local contentWidth = 0;
    for i = #tiers, 1, -1 do
        local button = buttons[i];
        button:SetPoint("RIGHT", frame.ButtonPass, "LEFT", -5 - contentWidth, 0);
        button:Show();
        contentWidth = contentWidth + button:GetWidth() + 5;
    end
    
    buttons[1].Multi:SetText(format("x%d", myCount));
    buttons[1].Multi:SetShown(myCount ~= 1);

    frame.DurationFrame:SetShown(self.RollRequest.MaxDuration);
    local durationHeight = frame.DurationFrame:IsShown() and 20 or 0;
    frame.DurationFrame:SetHeight(math.max(durationHeight, 0.00001));

    LootReserve:SetResizeBounds(frame, 364, 90 + durationHeight, 1000, 90 + durationHeight);

    frame:Show();
    
    if LibCustomGlow and (--[[not self.Settings.RollRequestGlowOnlyReserved or--]] not roll.Custom or isFavorite) then
        LibCustomGlow.ButtonGlow_Start(frame.ItemFrame.IconGlow);
    end

    C_Timer.After(1, function()
        if frame.Roll == roll then
            for i = 1, frame.RollButtonCount do
                local button = frame.RollButtons[i];
                button:Enable();
                button:SetAlpha(1);
            end
            frame.ButtonPass:Enable();
            frame.ButtonPass:SetAlpha(1);
        end
    end);

    if not name or not link then
        return true;
    end

    if not self.RollMatcherRegistered then
        self.RollMatcherRegistered = true;
        local rollMatcher = LootReserve:FormatToRegexp(RANDOM_ROLL_RESULT);
        LootReserve:RegisterEvent("CHAT_MSG_SYSTEM", function(text)
            if issecretvalue and issecretvalue(text) then
                return;
            end
            if self.RollRequest and frame:IsShown() then
                local player, roll, min, max = text:match(rollMatcher);
                player = player and LootReserve:Player(player);
                roll, min, max = tonumber(roll), tonumber(min), tonumber(max);
                if player and LootReserve:IsMe(player) and roll and min == 1 and (max == 100 or self.RollRequest.Tiered) then
                    if self.RollRequest.Tiered then
                        local button = GetRollButtonByMax(frame, max);
                        if button then
                            button:Disable();
                            button:SetAlpha(0.5);
                        end
                        if LootReserve.Client.Settings.RollRequestAutoCloseTiered then
                            frame:Hide();
                        end
                    elseif self.RollRequest.Count > 1 then
                        self.RollRequest.Count = self.RollRequest.Count - 1;
                        local myCount = self.RollRequest.Count;
                        frame.ButtonRoll1.Multi:SetText(format("x%d", myCount));
                        frame.ButtonRoll1.Multi:SetShown(myCount ~= 1);
                        
                        -- disabling pass button in case someone forgets they have a second roll and tries to dismiss the popup
                        frame.ButtonPass:Disable();
                        frame.ButtonPass:SetAlpha(0.5);
                    else
                        frame:Hide();
                    end
                end
            end
        end);
        
        local chatTypes =
        {
            "CHAT_MSG_WHISPER",
            "CHAT_MSG_SAY",
            "CHAT_MSG_YELL",
            "CHAT_MSG_PARTY",
            "CHAT_MSG_PARTY_LEADER",
            "CHAT_MSG_RAID",
            "CHAT_MSG_RAID_LEADER",
            "CHAT_MSG_RAID_WARNING",
            "CHAT_MSG_EMOTE",
            "CHAT_MSG_GUILD",
            "CHAT_MSG_OFFICER",
        };
        for _, eventName in ipairs(chatTypes) do
            LootReserve:RegisterEvent(eventName, function(text, sender)
                if issecretvalue and (issecretvalue(text) or issecretvalue(sender)) then
                    return;
                end
                if self.RollRequest and frame:IsShown() then
                    if LootReserve:IsMe(sender) then
                        text = text:lower();
                        if text:match("^pa?s*$") or text == "-1" then
                            if LootReserve.Client.Settings.RollRequestAutoCloseTiered or not self.RollRequest.Tiered then
                                frame:Hide();
                            else
                                if not MarkNextRollButtonPassed(frame) then
                                    frame:Hide();
                                end
                            end
                        end
                    end
                end
            end);
        end
    end
end

function LootReserve.Client:RollRequested(sender, item, ...)
    local args = {...};
    if item:GetID() == 0 then
        RollRequested(LootReserve.Client, sender, item, ...);
    else
        item:OnCache(function()
            return RollRequested(LootReserve.Client, sender, item, unpack(args))
        end);
    end
end

function LootReserve.Client:RespondToRollRequest(tier)
    if not self.RollRequest then return; end
    
    local frame = LootReserveRollRequestWindow;

    if not self.RollRequest.Example then
        if tier then
            for i = 1, self.RollRequest.Count or 1 do
                RandomRoll(1, tier);
            end
        else
            LootReserve.Comm:SendPassRoll(self.RollRequest.Item);
            if not MarkNextRollButtonPassed(frame) then
                frame:Hide();
                return;
            end
        end
    end
    
    if LootReserve.Client.Settings.RollRequestAutoCloseTiered or not self.RollRequest.Tiered then
        frame:Hide();
    end
end