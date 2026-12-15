slot0 = class("BossRushVerZenkerPassedLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BossRushVerZenkerPassedUI"
end

slot0.didEnter = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:OverlayPanel(slot0_1._tf)

	slot1_1 = {
		word = true,
		glow = true
	}
	slot3 = slot0_1._tf

	eachChild(slot3:Find("main"), function (slot0, slot1)
		setActive(slot0, slot1_1[slot0.name] or slot0.name == tostring(BossRushVerZenkerPassedLayer.seriesId))
	end)

	slot3 = slot0_1._tf

	eachChild(slot3:Find("Image/content"), function (slot0, slot1)
		setActive(slot0, slot1 < slot0_1.contextData.maxIndex)
	end)
	slot0_1:combatPreload(function ()
		seriesAsync({
			function (slot0)
				triggerToggle(slot0_1._tf:Find("Image/content"):GetChild(slot0_1.contextData.curIndex - 1), true)
				onDelayTick(slot0, 1.5)
			end,
			function (slot0)
				triggerToggle(slot0_1._tf:Find("Image/content"):GetChild(slot0_1.contextData.curIndex), true)
				onDelayTick(slot0, 1.5)
			end
		}, function ()
			slot0_1:emit(ChallengePassedCombatLoadMediator.FINISH, slot0_1._loadObs)
		end)
	end)
end

slot0.combatPreload = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot6, slot8
	PoolMgr.GetInstance():DestroyAllSprite()

	slot0._loadObs = {}

	ys.Battle.BattleFXPool.GetInstance():Init()

	slot2 = ys.Battle.BattleResourceManager.GetInstance()

	slot2:Init()

	slot3, slot4 = CombatLoadUI.GetTotalResourceList(slot0.contextData)

	for slot8, slot9 in ipairs(slot3) do
		slot2:AddPreloadResource(slot9)
	end

	for slot8, slot9 in ipairs(slot4) do
		slot2:AddPreloadCV(slot9)
	end

	slot6 = 0
	slot8 = pg.UIMgr.GetInstance()

	setActive(slot8:GetMainCamera(), true)

	slot6 = slot2:StartPreload(function ()
		slot1_1()
	end, function (slot0)
	end)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
