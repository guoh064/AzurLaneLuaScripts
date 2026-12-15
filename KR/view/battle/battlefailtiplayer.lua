local slot0_0
slot0_0 = class("BattleFailTipLayer", import("..base.BaseUI"))
slot0_0.PowerUpBtn = {
	EquipLevelUp = 2,
	SkillLevelUp = 3,
	ShipBreakUp = 4,
	ShipLevelUp = 1
}

slot0_0.getUIName = function(slot0)
	return "BattleFailTipUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.battleSystem = slot0.contextData.battleSystem
end

slot0_0.findUI = function(slot0)
	slot0.powerUpTipPanel = slot0._tf:Find("Main")
	slot0.shipLevelUpBtn = slot0.powerUpTipPanel:Find("ShipLevelUpBtn")
	slot0.equipLevelUpBtn = slot0.powerUpTipPanel:Find("EquipLevelUpBtn")
	slot0.skillLevelUpBtn = slot0.powerUpTipPanel:Find("SkillLevelUpBtn")
	slot0.shipBreakUpBtn = slot0.powerUpTipPanel:Find("ShipBreakUpBtn")
	slot0.closeBtn = slot0.powerUpTipPanel:Find("CloseBtn")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.shipLevelUpBtn, function ()
		local slot0
		if slot0_1.battleSystem == SYSTEM_SCENARIO then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("fightfail_up"),
				onYes = function ()
					if slot0_1.contextData.battleSystem == SYSTEM_SCENARIO then
						slot0_1.lastClickBtn = slot0_0.PowerUpBtn.ShipLevelUp

						slot0_1:emit(BattleFailTipMediator.CHAPTER_RETREAT)
					else
						slot0_1:emit(BattleFailTipMediator.GO_HIGEST_CHAPTER)
					end
				end
			})
		else
			slot0_1:emit(BattleFailTipMediator.GO_HIGEST_CHAPTER)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.equipLevelUpBtn, function ()
		local slot0
		if slot0_1.battleSystem == SYSTEM_SCENARIO then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("fightfail_equip"),
				onYes = function ()
					if slot0_1.contextData.battleSystem == SYSTEM_SCENARIO then
						slot0_1.lastClickBtn = slot0_0.PowerUpBtn.EquipLevelUp

						slot0_1:emit(BattleFailTipMediator.CHAPTER_RETREAT)
					else
						slot0_1:emit(BattleFailTipMediator.GO_DOCKYARD_EQUIP)
					end
				end
			})
		else
			slot0_1:emit(BattleFailTipMediator.GO_DOCKYARD_EQUIP)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillLevelUpBtn, function ()
		slot0_1:emit(BattleFailTipMediator.GO_NAVALTACTICS)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shipBreakUpBtn, function ()
		local slot0
		if slot0_1.battleSystem == SYSTEM_SCENARIO then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("fight_strengthen"),
				onYes = function ()
					if slot0_1.contextData.battleSystem == SYSTEM_SCENARIO then
						slot0_1.lastClickBtn = slot0_0.PowerUpBtn.ShipBreakUp

						slot0_1:emit(BattleFailTipMediator.CHAPTER_RETREAT)
					else
						slot0_1:emit(BattleFailTipMediator.GO_DOCKYARD_SHIP)
					end
				end
			})
		else
			slot0_1:emit(BattleFailTipMediator.GO_DOCKYARD_SHIP)
		end
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:aniBeforeEnter()
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0._tf))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.aniBeforeEnter = function(slot0)
	local slot2, slot1_1
	slot1_1 = GetComponent(slot0._tf, "CanvasGroup")
	slot2 = LeanTween.value(go(slot0._tf), 0, 1, 0.6)

	slot2:setOnUpdate(System.Action_float(function (slot0)
		slot1_1.alpha = slot0
	end))
end

return slot0_0
