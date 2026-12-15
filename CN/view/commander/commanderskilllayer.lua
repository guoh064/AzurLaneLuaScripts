local slot0_0
slot0_0 = class("CommanderSkillLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CommanderSkillUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0.contextData.skill

	if slot2 then
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderSkillIcon, slot2:getConfig("icon")))
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0)
	slot1 = slot0.contextData.skill
	slot0.backBtn = slot0._tf:Find("top/btnBack")
	slot0.skillInfoName = slot0._tf:Find("panel/bg/skill_name")
	slot0.skillInfoLv = slot0._tf:Find("panel/bg/skill_lv")
	slot0.skillInfoIntro = slot0._tf:Find("panel/bg/help_panel/skill_intro")
	slot0.skillInfoIcon = slot0._tf:Find("panel/bg/skill_icon")
	slot0.buttonList = slot0._tf:Find("panel/buttonList")
	slot0.skillDescTF = slot0._tf:Find("panel/bg/help_panel/Viewport/content/introTF")
	slot0.skillDescContent = slot0._tf:Find("panel/bg/help_panel/Viewport/content")

	setText(slot0.skillInfoName, slot1:getConfig("name"))
	setText(slot0.skillInfoLv, "Lv." .. slot1:getLevel())

	slot0.skillDescList = UIItemList.New(slot0.skillDescContent, slot0.skillDescTF)

	GetImageSpriteFromAtlasAsync("commanderskillicon/" .. slot1:getConfig("icon"), "", slot0.skillInfoIcon)
	slot0:SetLocaliza()
end

slot0_0.SetLocaliza = function(slot0)
	setText(slot0._tf:Find("top/title_list/infomation/title"), i18n("words_information"))
	setText(slot0._tf:Find("panel/buttonList/ok_button/Image"), i18n("word_ok"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("panel/buttonList/ok_button"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.commonFlag = defaultValue(slot0_1.contextData.commonFlag, true)

	slot0_1:UpdateList()
end

slot0_0.UpdateList = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = slot0_1.contextData.skill
	slot2 = slot1:getConfig("lv")
	slot3_1 = slot1:GetSkillGroup()
	slot4_1 = slot1:getConfig("lv")

	slot0_1.skillDescList:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]
			slot5 = slot0_1:GetColor(slot3.lv <= slot4_1)

			setText(slot2, "<color=" .. slot5 .. ">" .. slot0_1:GetDesc(slot0_1.commonFlag, slot3) .. (slot4_1 < slot3.lv and "(Lv." .. slot3.lv .. i18n("word_take_effect") .. ")" or "") .. "</color>")
			setText(slot2:Find("level"), "<color=" .. slot5 .. ">" .. "Lv." .. slot3.lv .. "</color>")
		end
	end)
	slot0_1.skillDescList:align(#slot3_1)
end

slot0_0.GetDesc = function(slot0, slot1, slot2)
	if not slot1 and slot2.desc_world and slot2.desc_world ~= "" then
		return slot2.desc_world
	else
		return slot2.desc
	end
end

slot0_0.GetColor = function(slot0, slot1)
	return "#FFFFFFFF"
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.backBtn)
end

return slot0_0
