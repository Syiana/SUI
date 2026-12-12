local Module = SUI:NewModule("Chat.Core");

function Module:OnEnable()
	local db = SUI.db.profile.chat
	local defaultChatFont = (SUI.BlizzardFonts and SUI.BlizzardFonts.chat) or "Fonts\\FRIZQT__.TTF"
	if (db.style == 'Custom') then
		local LSM = LibStub("LibSharedMedia-3.0")
		local fontSettings = db.settings and db.settings.chat and db.settings.chat.font or {}

		local function ResolveChatFont()
			if not fontSettings.name or fontSettings.name == "Default" then
				return defaultChatFont
			end

			if type(fontSettings.name) == "string" and (fontSettings.name:find("\\", 1, true) or fontSettings.name:find("/", 1, true)) then
				return fontSettings.name
			end

			return LSM:Fetch("font", fontSettings.name) or defaultChatFont
		end

		CHAT_FRAME_FADE_TIME = 0.3
		CHAT_FRAME_FADE_OUT_TIME = 1
		CHAT_TAB_HIDE_DELAY = 0.3
		CHAT_FRAME_TAB_ALERTING_MOUSEOVER_ALPHA = 1
		CHAT_FRAME_TAB_ALERTING_NOMOUSE_ALPHA = 1
		--CHAT_FRAME_TAB_SELECTED_MOUSEOVER_ALPHA = 1
		--CHAT_FRAME_TAB_SELECTED_NOMOUSE_ALPHA = 0
		--CHAT_FRAME_TAB_NORMAL_MOUSEOVER_ALPHA = 1
		--CHAT_FRAME_TAB_NORMAL_NOMOUSE_ALPHA = 0


		-- Set chat style
		local function SetChatStyle(frame)
			local id = frame:GetID()
			local chat = frame:GetName()

			_G[chat]:SetFrameLevel(5)

			-- Removes crap from the bottom of the chatbox so it can go to the bottom of the screen
			_G[chat]:SetClampedToScreen(false)

			-- Stop the chat chat from fading out
			_G[chat]:SetFading(true)

			-- Move the chat edit box
			_G[chat .. "EditBox"]:ClearAllPoints()

			if (db.top) then
				_G[chat .. "EditBox"]:SetPoint("BOTTOMLEFT", ChatFrame1, "TOPLEFT", -7, 25)
				_G[chat .. "EditBox"]:SetPoint("BOTTOMRIGHT", ChatFrame1, "TOPRIGHT", 10, 25)
			else
				_G[chat .. "EditBox"]:SetPoint("TOPLEFT", ChatFrame1, "BOTTOMLEFT", -7, -5)
				_G[chat .. "EditBox"]:SetPoint("TOPRIGHT", ChatFrame1, "BOTTOMRIGHT", 10, -5)
			end

			-- Hide textures
			for j = 1, #CHAT_FRAME_TEXTURES do
				if chat .. CHAT_FRAME_TEXTURES[j] ~= chat .. "Background" then
					_G[chat .. CHAT_FRAME_TEXTURES[j]]:SetTexture(nil)
				end
			end

			-- Removes Default ChatFrame Tabs texture
			-- Classic Era names the tab art parts differently (ChatTabArtTemplate in Classic/FloatingChatFrame.xml)
			local tab = _G[format("ChatFrame%sTab", id)]
			local tabParts = {
				{ "Left", "leftTexture" }, { "Middle", "middleTexture" }, { "Right", "rightTexture" },
				{ "ActiveLeft", "leftSelectedTexture" }, { "ActiveMiddle", "middleSelectedTexture" }, { "ActiveRight", "rightSelectedTexture" },
				{ "HighlightLeft", "leftHighlightTexture" }, { "HighlightMiddle", "middleHighlightTexture" }, { "HighlightRight", "rightHighlightTexture" }
			}
			for _, keys in ipairs(tabParts) do
				(tab[keys[1]] or tab[keys[2]]):SetTexture(nil)
			end

			-- Hiding off the new chat tab selected feature (Classic Era: the minimize button belongs to the chat frame)
			local minimizeButton = _G[format("ChatFrame%sButtonFrameMinimizeButton", id)] or frame.minimizeButton
			minimizeButton:Hide()
			_G[format("ChatFrame%sButtonFrame", id)]:Hide()

			-- Hides off the retarded new circle around the editbox
			_G[format("ChatFrame%sEditBoxLeft", id)]:Hide()
			_G[format("ChatFrame%sEditBoxMid", id)]:Hide()
			_G[format("ChatFrame%sEditBoxRight", id)]:Hide()

			_G[format("ChatFrame%sTabGlow", id)]:Hide()

			-- Hide scroll bar (Classic Era: the chat frame has no ScrollBar, Classic/FloatingChatFrame.xml)
			if not SUI.Client.classic then
				_G[format("ChatFrame%s", id)].ScrollBar.Back:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Forward:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Begin:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Middle:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.End:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Thumb:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Thumb.Begin:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Thumb.Middle:Hide()
				_G[format("ChatFrame%s", id)].ScrollBar.Track.Thumb.End:Hide()

				-- Hide off editbox artwork (Classic Era: only Left/Mid/Right exist, hidden above)
				local a, b, c = select(6, _G[chat .. "EditBox"]:GetRegions())
				a:Hide()
				b:Hide()
				c:Hide()
			end

			-- Hide bubble tex/glow
			if _G[chat .. "Tab"].conversationIcon then _G[chat .. "Tab"].conversationIcon:Hide() end

			-- Disable alt key usage
			_G[chat .. "EditBox"]:SetAltArrowKeyMode(false)

			-- Hide editbox on login
			_G[chat .. "EditBox"]:Hide()

			-- Script to hide editbox instead of fading editbox to 0.35 alpha via IM Style
			_G[chat .. "EditBox"]:HookScript("OnEditFocusGained", function(self) self:Show() end)
			_G[chat .. "EditBox"]:HookScript("OnEditFocusLost", function(self) if self:GetText() == "" then self:Hide() end end)

			-- Hide edit box every time we click on a tab
			_G[chat .. "Tab"]:HookScript("OnClick", function() _G[chat .. "EditBox"]:Hide() end)

			frame.skinned = true
		end

		-- Setup chatframes 1 to 10 on login
		local function SetupChat()
			for i = 1, NUM_CHAT_WINDOWS do
				local frame = _G[format("ChatFrame%s", i)]
				SetChatStyle(frame)
			end
		end

		local function SetupChatPosAndFont()
			for i = 1, NUM_CHAT_WINDOWS do
				local chat = _G[format("ChatFrame%s", i)]
				local fontSize = db.settings and db.settings.chat and db.settings.chat.font and db.settings.chat.font.size or 12
				local chatFont = ResolveChatFont()

				-- Min. size for chat font
				if fontSize < 11 then
					FCF_SetChatWindowFontSize(nil, chat, 11)
				else
					FCF_SetChatWindowFontSize(nil, chat, fontSize)
				end

				-- Font and font style for chat
				chat:SetFont(chatFont, fontSize, "")
			end
		end

		-- Setup temp chat (BN, WHISPER) when needed
		local function SetupTempChat()
			local frame = FCF_GetCurrentChatFrame()
			if frame.skinned then return end
			SetChatStyle(frame)
		end

		hooksecurefunc("FCF_OpenTemporaryWindow", SetupTempChat)

		--	Loot icons
		if (db.looticons) then
			local function AddLootIcons(_, _, message, ...)
				local function Icon(link)
					local texture = GetItemIcon(link)
					return "\124T" .. texture .. ":12:12:0:0:64:64:5:59:5:59\124t" .. link
				end

				message = message:gsub("(\124c%x+\124Hitem:.-\124h\124r)", Icon)
				return false, message, ...
			end

			ChatFrame_AddMessageEventFilter("CHAT_MSG_LOOT", AddLootIcons)
		end

		-- init
		SetupChat()
		SetupChatPosAndFont()
	end
end
