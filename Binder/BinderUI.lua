local function Size(frame, width, height)
    frame:SetWidth(width)
    frame:SetHeight(height)
end

do
    local frame = CreateFrame("Frame", "Binder_GeneralScripts", nil)
    frame:Hide()
    frame:SetScript("OnEvent", function(self, event, ...)
        Binder_OnEvent(self, event, ...)
    end)
    local function OnLoad(self)
        Binder_OnLoad(self)
    end
    frame:SetScript("OnLoad", OnLoad)
    OnLoad(frame)
end

do
    local frame = CreateFont("Font_For_Selection_Buttons")
    frame:SetJustifyH("LEFT")
    frame:SetShadowOffset(1, -1)
    frame:SetShadowColor(0, 0, 0, 1)
    frame:SetFont("Fonts\\FRIZQT__.TTF", 13)
end

do
    local frame = CreateFrame("Frame", "Binder_Frame", _G["UIParent"])
    frame:Hide()
    frame:SetFrameStrata("LOW")
    frame:SetMovable(true)
    frame:EnableMouse(true)
    Size(frame, 600, 360)
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", frame:GetParent(), "CENTER", 0, 0)
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true,
        edgeSize = 32,
        tileSize = 32,
        insets = {
            left = 10,
            right = 10,
            top = 10,
            bottom = 10
        }
    })
    do
        local frame = CreateFrame("Button", "Binder_Frame_Button3", frame, "UIPanelCloseButton")
        frame:ClearAllPoints()
        frame:SetPoint("TOPRIGHT", frame:GetParent(), "TOPRIGHT", -4, -4)
        frame:SetScript("OnClick", function(self, arg1, down)
            Binder_Toggle()
        end)
        frame:SetScript("OnEnter", function(self)
            Close_Button_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
    end

    frame:SetScript("OnMouseDown", function(self, button)
        self:StartMoving();
    end)
    frame:SetScript("OnMouseUp", function(self, button)
        self:StopMovingOrSizing();
    end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing();
    end)
    frame:SetScript("OnHide", function(self)
        Binder_HideAll();
    end)
    local function OnLoad(self)
        tinsert(UISpecialFrames, self:GetName());
    end
    frame:SetScript("OnLoad", OnLoad)
    OnLoad(frame)
end

do
    local frame = CreateFrame("Frame", "Binder_Title", _G["UIParent"])
    frame:Hide()
    frame:SetFrameStrata("LOW")
    do
        local frame = frame:CreateFontString("Binder_Title_Text1", "ARTWORK", "GameFontNormal")
        frame:SetText("Binder 2.4.2")
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", frame:GetParent(), "CENTER", 0, 0)
    end

    Size(frame, 120, 33)
    frame:ClearAllPoints()
    frame:SetPoint("BOTTOM", _G["Binder_Frame"], "TOP", 0, -11.5)
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true,
        edgeSize = 20,
        tileSize = 16,
        insets = {
            left = 5,
            right = 5,
            top = 5,
            bottom = 5
        }
    })
end

do
    local frame = CreateFrame("Frame", "Loading_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 300, 400)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Binder_Frame"], "TOPLEFT", 0, 0)
end

do
    local frame = CreateFrame("Frame", "Selection_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 262, 120)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Loading_Frame"], "TOPLEFT", 25, -20)
    do
        local frame = frame:CreateFontString("Selection_Frame_Text1", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Выберите профиль:")
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Selection_Frame"], "TOPLEFT", -1, 2)
        frame:SetTextColor(1, 1, 1, 1)
    end

    do
        local frame = frame:CreateTexture("Selection_FrameTexture", "BACKGROUND")
        frame:SetTexture("Interface\\AchievementFrame\\UI-Achievement-Parchment")
        Size(frame, 243, 106)
        frame:ClearAllPoints()
        frame:SetPoint("BOTTOMLEFT", _G["Selection_Frame"], "BOTTOMLEFT", 0, -3)
        frame:SetTexCoord(.5, 0, 0, 1)
    end

    do
        local frame = CreateFrame("ScrollFrame", "BinderScrollBar", frame, "FauxScrollFrameTemplate")
        Size(frame, 240, 100)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Selection_Frame"], "TOPLEFT", 0, -20)
        frame:SetScript("OnVerticalScroll", function(self, offset)
            FauxScrollFrame_OnVerticalScroll(self, offset, 19, BinderScrollBar_Update);
        end)
        frame:SetScript("OnShow", function(self)
            BinderScrollBar_Update()
        end)
    end

    do
        local frame = CreateFrame("Button", "BinderEntry1", frame)
        Size(frame, 220, 19)
        frame:SetNormalFontObject(Font_For_Selection_Buttons)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["BinderScrollBar"], "TOPLEFT", 10, -2)
        frame:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        frame:GetHighlightTexture():SetBlendMode("ADD")
        frame:SetScript("OnClick", function(self, arg1, down)
            ProfileSelection_OnClick(self)
        end)
    end

    do
        local frame = CreateFrame("Button", "BinderEntry2", frame)
        Size(frame, 220, 19)
        frame:SetNormalFontObject(Font_For_Selection_Buttons)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["BinderEntry1"], "BOTTOMLEFT", 0, 0)
        frame:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        frame:GetHighlightTexture():SetBlendMode("ADD")
        frame:SetScript("OnClick", function(self, arg1, down)
            ProfileSelection_OnClick(self)
        end)
    end

    do
        local frame = CreateFrame("Button", "BinderEntry3", frame)
        Size(frame, 220, 19)
        frame:SetNormalFontObject(Font_For_Selection_Buttons)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["BinderEntry2"], "BOTTOMLEFT", 0, 0)
        frame:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        frame:GetHighlightTexture():SetBlendMode("ADD")
        frame:SetScript("OnClick", function(self, arg1, down)
            ProfileSelection_OnClick(self)
        end)
    end

    do
        local frame = CreateFrame("Button", "BinderEntry4", frame)
        Size(frame, 220, 19)
        frame:SetNormalFontObject(Font_For_Selection_Buttons)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["BinderEntry3"], "BOTTOMLEFT", 0, 0)
        frame:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        frame:GetHighlightTexture():SetBlendMode("ADD")
        frame:SetScript("OnClick", function(self, arg1, down)
            ProfileSelection_OnClick(self)
        end)
    end

    do
        local frame = CreateFrame("Button", "BinderEntry5", frame)
        Size(frame, 220, 19)
        frame:SetNormalFontObject(Font_For_Selection_Buttons)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["BinderEntry4"], "BOTTOMLEFT", 0, 0)
        frame:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight")
        frame:GetHighlightTexture():SetBlendMode("ADD")
        frame:SetScript("OnClick", function(self, arg1, down)
            ProfileSelection_OnClick(self)
        end)
    end

end

do
    local frame = CreateFrame("Frame", "Description_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 256, 60)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Selection_Frame"], "BOTTOMLEFT", 0, -32.5)
    frame:SetBackdrop({
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true,
        edgeSize = 16
    })
    do
        local frame = frame:CreateFontString("Description_Frame_Text1", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Описание:")
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Description_Frame"], "TOPLEFT", 0, 18)
        frame:SetTextColor(1, 1, 1, 1)
    end

    do
        local frame = frame:CreateFontString("Description_Frame_Text2", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetJustifyV("TOP")
        frame:SetText("(нет)")
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Description_Frame"], "TOPLEFT", 12, -8)
        frame:SetPoint("BOTTOMRIGHT", _G["Description_Frame"], "BOTTOMRIGHT", -12, 8)
        frame:SetTextColor(1, 1, 1, 1)
    end

end

do
    local frame = CreateFrame("Frame", "ApplyOrDelete_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 270, 125)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Description_Frame"], "BOTTOMLEFT", 0, -2)
    do
        local frame = frame:CreateTexture("ApplyOrDelete_FrameTexture", "BACKGROUND")
        frame:SetTexture("Interface\\MoneyFrame\\UI-MoneyFrame2")
        Size(frame, 270, 125)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["ApplyOrDelete_Frame"], "CENTER", 0, 0)
        frame:SetTexCoord(.65, 0, 0, .8)
    end

    do
        local frame = CreateFrame("Button", "Apply_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Применить")
        Size(frame, 220, 38)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["ApplyOrDelete_Frame"], "CENTER", -5, 28)
        frame:SetScript("OnClick", function(self, arg1, down)
            Apply_OnClick(arg1)
        end)
        frame:SetScript("OnEnter", function(self)
            Binder_ApplyButton_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
        frame:SetScript("OnUpdate", function(self, elapsed)
            Apply_Button_OnUpdate()
        end)
    end

    do
        local frame = CreateFrame("Button", "Delete_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Удалить")
        Size(frame, 100, 38)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["ApplyOrDelete_Frame"], "CENTER", 55, -14)
        frame:SetScript("OnClick", function(self, arg1, down)
            Areyousure_Frame:Show();
        end)
        frame:SetScript("OnEnter", function(self)
            Binder_DeleteButton_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
        frame:SetScript("OnUpdate", function(self, elapsed)
            Delete_Button_OnUpdate()
        end)
    end

    do
        local frame = CreateFrame("Button", "Update_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Обновить")
        Size(frame, 100, 38)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["ApplyOrDelete_Frame"], "CENTER", -65, -14)
        frame:SetScript("OnClick", function(self, arg1, down)
            Update_Confirm_Frame:Show();
        end)
        frame:SetScript("OnEnter", function(self)
            Binder_UpdateButton_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
        frame:SetScript("OnUpdate", function(self, elapsed)
            Update_Button_OnUpdate()
        end)
    end

end

do
    local frame = CreateFrame("Frame", "Update_Confirm_Frame", _G["UIParent"])
    frame:Hide()
    frame:SetFrameStrata("High")
    Size(frame, 350, 95)
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", _G["Binder_Frame"], "CENTER", 0, 0)
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true,
        edgeSize = 32,
        tileSize = 32,
        insets = {
            left = 10,
            right = 10,
            top = 10,
            bottom = 10
        }
    })
    do
        local frame = CreateFrame("Button", "UpdateConfirm_Yes", frame, "UIPanelButtonTemplate")
        frame:SetText("Да")
        Size(frame, 90, 30)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Update_Confirm_Frame"], "CENTER", -60, -15)
        frame:SetScript("OnClick", function(self, arg1, down)
            Update_Confirm_Frame:Hide()
            Update_Profile()
        end)
    end

    do
        local frame = CreateFrame("Button", "UpdateConfirm_No", frame, "UIPanelButtonTemplate")
        frame:SetText("Нет")
        Size(frame, 90, 30)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Update_Confirm_Frame"], "CENTER", 60, -15)
        frame:SetScript("OnClick", function(self, arg1, down)
            Update_Confirm_Frame:Hide();
        end)
    end

    do
        local frame = frame:CreateFontString("Update_Confirm_Frame_Text1", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Вы уверены, что хотите обновить этот профиль?")
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Update_Confirm_Frame"], "CENTER", 0, 20)
        frame:SetTextColor(1, 1, 1, 1)
    end

end

do
    local frame = CreateFrame("Frame", "Areyousure_Frame", _G["UIParent"])
    frame:Hide()
    frame:SetFrameStrata("High")
    Size(frame, 250, 95)
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", _G["Binder_Frame"], "CENTER", 0, 0)
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true,
        edgeSize = 32,
        tileSize = 32,
        insets = {
            left = 10,
            right = 10,
            top = 10,
            bottom = 10
        }
    })
    do
        local frame = CreateFrame("Button", "Areyousure_Yes", frame, "UIPanelButtonTemplate")
        frame:SetText("Да")
        Size(frame, 90, 30)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Areyousure_Frame"], "CENTER", -60, -15)
        frame:SetScript("OnClick", function(self, arg1, down)
            Hide_Areyousure();
            Delete_OnClick(arg1);
        end)
    end

    do
        local frame = CreateFrame("Button", "Areyousure_No", frame, "UIPanelButtonTemplate")
        frame:SetText("Нет")
        Size(frame, 90, 30)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Areyousure_Frame"], "CENTER", 60, -15)
        frame:SetScript("OnClick", function(self, arg1, down)
            Areyousure_Frame:Hide();
        end)
    end

    do
        local frame = frame:CreateFontString("Areyousure_Frame_Text1", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Вы уверены, что хотите удалить?")
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Areyousure_Frame"], "CENTER", 0, 20)
        frame:SetTextColor(1, 1, 1, 1)
    end

end

do
    local frame = CreateFrame("Frame", "Creation_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 300, 200)
    frame:ClearAllPoints()
    frame:SetPoint("TOPRIGHT", _G["Binder_Frame"], "TOPRIGHT", 0, 0)
    do
        local frame = frame:CreateFontString("Creation_Frame_Text1", "ARTWORK", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Создать новый профиль:")
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Creation_Frame"], "TOPLEFT", 10, -25)
        frame:SetTextColor(1, 1, 1, 1)
    end

    do
        local frame = CreateFrame("Button", "Create_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Создать")
        Size(frame, 80, 35)
        frame:ClearAllPoints()
        frame:SetPoint("BOTTOM", _G["Creation_Frame"], "BOTTOM", 0, 20)
        frame:SetScript("OnClick", function(self, arg1, down)
            Create_OnClick(arg1)
        end)
        frame:SetScript("OnUpdate", function(self, elapsed)
            Create_Button_OnUpdate()
        end)
        frame:SetScript("OnEnter", function(self)
            Binder_CreateButton_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
    end

end

do
    local frame = CreateFrame("Frame", "Name_Input_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 275, 30)
    do
        local frame = frame:CreateFontString("Name_Input_Frame_Text1", "OVERLAY", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Введите имя: ")
        frame:ClearAllPoints()
        frame:SetPoint("LEFT", _G["Name_Input_Frame"], "LEFT", 5, 2)
        frame:SetTextColor(1, 1, 1, 1)
    end

    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Creation_Frame"], "TOPLEFT", 12.5, -50)
    do
        local frame = CreateFrame("EditBox", "Name_InputBox", frame, "InputBoxTemplate")
        frame:SetAutoFocus(false)
        Size(frame, 170, 26)
        frame:ClearAllPoints()
        frame:SetPoint("LEFT", _G["Name_Input_Frame"], "LEFT", 93, 0)
    end

end

do
    local frame = CreateFrame("Frame", "Description_Input_Frame", _G["UIParent"])
    frame:Hide()
    Size(frame, 275, 100)
    do
        local frame = frame:CreateFontString("Description_Input_Frame_Text1", "OVERLAY", "GameFontNormal")
        frame:SetJustifyH("LEFT")
        frame:SetText("Введите описание профиля привязок: ")
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Description_Input_Frame"], "TOPLEFT", 5, -5)
        frame:SetTextColor(1, 1, 1, 1)
    end

    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", _G["Creation_Frame"], "TOPLEFT", 12.5, -85)
    do
        local frame = CreateFrame("EditBox", "Description_InputBox", frame, "InputBoxTemplate")
        frame:SetMultiLine(false)
        frame:SetAutoFocus(false)
        Size(frame, 250, 26)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Description_Input_Frame"], "TOPLEFT", 12, -23)
    end

end

do
    local frame = CreateFrame("Frame", "Options_Frame", _G["UIParent"])
    frame:Hide()
    frame:SetToplevel(true)
    Size(frame, 300, 160)
    frame:ClearAllPoints()
    frame:SetPoint("BOTTOMRIGHT", _G["Binder_Frame"], "BOTTOMRIGHT", 0, 0)
    do
        local frame = CreateFrame("CheckButton", "Minimap_CheckButton1", frame, "UICheckButtonTemplate")
        frame:SetText("Скрыть кнопку у миникарты")
        Size(frame, 20, 20)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", _G["Options_Frame"], "TOPLEFT", 10, -10)
        frame:SetScript("OnUpdate", function(self, elapsed)
            Minimap_Checkbox_OnUpdate()
        end)
    end

    do
        local frame = CreateFrame("Button", "Minimap_Reset_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Сброс")
        Size(frame, 100, 30)
        frame:ClearAllPoints()
        frame:SetPoint("TOPRIGHT", _G["Options_Frame"], "TOPRIGHT", -20, -10)
        frame:SetScript("OnClick", function(self, arg1, down)
            Minimap_Reset(arg1)
        end)
        frame:SetScript("OnEnter", function(self)
            Minimap_Reset_OnEnter(self)
        end)
        frame:SetScript("OnLeave", function(self)
            GameTooltip:Hide()
        end)
    end

    do
        local frame = CreateFrame("Button", "Default_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("По умолчанию")
        Size(frame, 100, 30)
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", _G["Minimap_Reset_Button"], "CENTER", 0, -35)
        frame:SetScript("OnClick", function(self, arg1, down)
            Defaults_OnClick(arg1)
        end)
    end

    do
        local frame = CreateFrame("Button", "DeleteAll_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Удалить все")
        Size(frame, 100, 30)
        frame:ClearAllPoints()
        frame:SetPoint("BOTTOMRIGHT", _G["Options_Frame"], "BOTTOMRIGHT", -20, 20)
        frame:SetScript("OnClick", function(self, arg1, down)
            DeleteAll_Button_OnClick()
        end)
        frame:SetScript("OnUpdate", function(self, elapsed)
            DeleteAll_Button_OnUpdate()
        end)
        local function OnLoad(self)
            DeleteAll_Button:Disable()
        end
        frame:SetScript("OnLoad", OnLoad)
        OnLoad(frame)
    end

    do
        local frame = CreateFrame("Button", "KeyBound_Button", frame, "UIPanelButtonTemplate")
        frame:SetText("Редактировать привязки")
        Size(frame, 150, 35)
        frame:ClearAllPoints()
        frame:SetPoint("LEFT", _G["Minimap_CheckButton1"], "LEFT", 0, -40)
        frame:SetScript("OnClick", function(self, arg1, down)
            Binder_KeyBound_Toggle()
        end)
    end

    do
        local frame = frame:CreateFontString("Options_Frame_Text1", "OVERLAY", "GameFontNormalSmall")
        frame:SetJustifyH("LEFT")
        frame:SetText(
            "Эта кнопка удалит все сохраненные профили привязок.|nДля активации вам нужно создать новый профиль с именем|n'Delete All' и затем выбрать его.")
        frame:ClearAllPoints()
        frame:SetPoint("BOTTOMLEFT", _G["Options_Frame"], "BOTTOMLEFT", 5, 25)
        frame:SetTextColor(1, 1, 1, 1)
    end

end

do
    local frame = CreateFrame("Frame", "Divider_Frame1", _G["UIParent"])
    frame:Hide()
    frame:SetToplevel(false)
    Size(frame, 2, 330)
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", _G["Binder_Frame"], "CENTER", 0, 0)
    do
        local frame = frame:CreateTexture("Divider_Frame1_Color", "BACKGROUND")
        frame:SetAllPoints()
        frame:SetTexture(1, 1, 1, .5)
    end

end

do
    local frame = CreateFrame("Frame", "Divider_Frame2", _G["UIParent"])
    frame:Hide()
    frame:SetToplevel(false)
    Size(frame, 270, 2)
    frame:ClearAllPoints()
    frame:SetPoint("BOTTOM", _G["Creation_Frame"], "BOTTOM", -3, 0)
    do
        local frame = frame:CreateTexture("Divider_Frame2_Color", "BACKGROUND")
        frame:SetAllPoints()
        frame:SetTexture(1, 1, 1, .5)
    end

end

do
    local frame = CreateFrame("Button", "Binder_MinimapButton", _G["Minimap"])
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:Hide()
    Size(frame, 31, 31)
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", frame:GetParent(), "CENTER", 0, 0)
    do
        local frame = frame:CreateTexture("Binder_MinimapButton_Icon", "BACKGROUND")
        frame:SetTexture("Interface\\MacroFrame\\MacroFrame-Icon")
        Size(frame, 17, 17)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", frame:GetParent(), "TOPLEFT", 7, -7)
    end

    do
        local frame = frame:CreateTexture(nil, "OVERLAY")
        frame:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
        Size(frame, 53, 53)
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", frame:GetParent(), "TOPLEFT", 0, 0)
    end

    frame:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    frame:GetHighlightTexture():SetBlendMode("ADD")
    frame:SetScript("OnEnter", function(self)
        if (not self.dragging) then
            Binder_MinimapButton_OnEnter(self)
        end
    end)
    frame:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
    end)
    frame:SetScript("OnDragStart", function(self, button)
        self.dragging = true
        GameTooltip:Hide()
        self:LockHighlight()
        Binder_MinimapButton_DraggingFrame:Show()
    end)
    frame:SetScript("OnDragStop", function(self)
        self.dragging = false
        self:UnlockHighlight()
        Binder_MinimapButton_DraggingFrame:Hide()
    end)
    frame:SetScript("OnClick", function(self, arg1, down)
        Binder_Toggle()
    end)
    local function OnLoad(self)
        self:RegisterForClicks("LeftButtonUp")
        self:RegisterForDrag("RightButton")
    end
    frame:SetScript("OnLoad", OnLoad)
    OnLoad(frame)
end
