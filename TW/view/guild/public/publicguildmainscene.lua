local slot0_0
slot0_0 = class("PublicGuildMainScene", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "PublicGuildMainUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"guildtechnology",
		"ui/guildrespanel",
		"ui/guildmainui_atlas",
		"guildpainting/guild_office_blue"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.OnUpdateDonateList = function(slot0)
	if slot0.page and isa(slot0.page, PublicGuildOfficePage) and slot0.page:GetLoaded() then
		slot0.page:Flush()
	end
end

slot0_0.OnPlayerUpdate = function(slot0, slot1)
	slot0:SetPlayer(slot1)

	if slot0.resPage and slot0.resPage:GetLoaded() then
		slot0.resPage:Update(slot1)
	end
end

slot0_0.OnTechGroupUpdate = function(slot0, slot1)
	if slot0.page and isa(slot0.page, PublicGuildTechnologyPage) and slot0.page:GetLoaded() then
		slot0.page:OnTechGroupUpdate(slot1)
	end
end

slot0_0.RefreshAll = function(slot0)
	if slot0.page and slot0.page:GetLoaded() then
		slot0.page:Show(slot0.publicGuild)
	end
end

slot0_0.SetPublicGuild = function(slot0, slot1)
	slot0.publicGuild = slot1
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0)
	slot0._playerResOb = slot0._tf:Find("blur_panel/adapt/top/res")
	slot0.resPage = PublicGuildResPage.New(slot0._playerResOb, slot0.event)

	slot0.resPage:RegisterView(slot0)

	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")
	slot1 = slot0._tf
	slot0.helpBtn = slot1:Find("blur_panel/adapt/left_length/frame/help")
	slot2 = slot0._tf
	slot0.toggles = {
		slot0._tf:Find("blur_panel/adapt/left_length/frame/scroll_rect/tagRoot/office"),
		slot2:Find("blur_panel/adapt/left_length/frame/scroll_rect/tagRoot/technology")
	}
	slot1 = slot0._tf:Find("pages")
	slot0.pages = {
		PublicGuildOfficePage.New(slot1, slot0.event),
		PublicGuildTechnologyPage.New(slot1, slot0.event)
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	slot1 = pg.GuildPaintingMgr.GetInstance()
	slot3 = slot0_1._tf

	slot1:Enter(slot3:Find("bg/painting"))

	slot1 = slot0_1.resPage

	slot1:ExecuteAction("Update", slot0_1.player)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)

	slot4_1 = function()
		local slot0
		if isa(slot0_1.page, PublicGuildOfficePage) then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("guild_public_office_tip")
			})
		elseif isa(slot0_1.page, PublicGuildTechnologyPage) then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("guild_public_tech_tip")
			})
		end
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)

		if slot4_1 == 1 then
			triggerToggle(slot5, true)
		end
	end
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot2 = slot0.pages[slot1]

	if slot0.page then
		slot0.page:Hide()
	end

	slot2:ExecuteAction("Show", slot0.publicGuild)

	slot0.page = slot2
end

slot0_0.willExit = function(slot0)
	pg.GuildPaintingMgr.GetInstance():Exit()
	slot0.resPage:Destroy()

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end
end

return slot0_0
