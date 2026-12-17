local slot0_0
slot0_0 = class("SpWeaponSkillInfoLayer", import("view.ship.SkillInfoLayer"))

slot0_0.getUIName = function(slot0)
	return "SkillInfoUI"
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("panel/buttonList/ok_button"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		slot0_1:emit(SkillInfoMediator.WARP_TO_TACTIC)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.metaBtn, function ()
		local slot1, slot2
		slot1, slot2 = nil

		if slot0_1.contextData.shipId then
			slot2 = getProxy(BayProxy):getShipById(slot0_1.contextData.shipId)
			slot1 = slot2:isMetaShip()
		end

		if slot1 then
			slot0_1:emit(SkillInfoMediator.WARP_TO_META_TACTICS, slot2.configId)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnTypeNormal, function ()
		slot0_1:showInfo(false)
		slot0_1:flushTypeBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnTypeWorld, function ()
		slot0_1:showInfo(true)
		slot0_1:flushTypeBtn()
	end, SFX_PANEL)

	if tobool(pg.skill_world_display[slot0_1.contextData.skillId]) then
		slot0_1:flushTypeBtn()
	else
		setActive(slot0_1.btnTypeNormal, false)
		setActive(slot0_1.btnTypeWorld, false)
	end

	slot0_1:showBase()
	slot0_1:showInfo(false)
	setText(slot0_1._tf:Find("panel/top/title_list/infomation/title"), i18n("words_information"))
	setText(slot0_1.buttonList:Find("ok_button/Image"), i18n("text_confirm"))
	setText(slot0_1.buttonList:Find("level_button/Image"), i18n("msgbox_text_upgrade"))
end

slot0_0.flushTypeBtn = function(slot0)
	setActive(slot0.btnTypeNormal, slot0.isWorld)
	setActive(slot0.btnTypeWorld, not slot0.isWorld)
end

slot0_0.showBase = function(slot0)
	local slot1
	slot1 = slot0.contextData.skillId
	slot3 = getSkillName(slot1)

	if not slot0.contextData.unlock then
		slot3 = setColorStr(slot3, "#a2a2a2")
	end

	setText(slot0.skillInfoName, slot3)

	slot4 = getSkillConfig(slot1)

	assert(slot4)
	LoadImageSpriteAsync("skillicon/" .. slot4.icon, "", slot0.skillInfoIcon)
	setActive(slot0.upgradeBtn, false)
	setActive(slot0.metaBtn, false)
end

slot0_0.showInfo = function(slot0, slot1)
	local slot3, slot5
	slot0.isWorld = slot1
	slot2 = slot0.contextData.skillId
	slot3 = slot0.contextData.skillOnShip
	slot4 = slot0.contextData.unlock
	slot5 = slot3 and slot3.level
	slot5 = slot5 or 1

	setText(slot0.skillInfoLv, "Lv." .. slot5)

	slot6 = getSkillDesc(slot2, slot5, slot1)

	if not slot4 then
		slot6 = setColorStr(i18n("spweapon_tip_skill_locked") .. slot6, "#a2a2a2")
	end

	setText(slot0.skillInfoIntro, slot6)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
