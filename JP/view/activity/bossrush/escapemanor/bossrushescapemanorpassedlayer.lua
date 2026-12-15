slot0 = class("BossRushEscapeManorPassedLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BossRushEscapeManorPassedUI"
end

slot0.didEnter = function(slot0_1)
	local slot1_1, slot3_1, slot2_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:OverlayPanel(slot0_1._tf)

	slot1_1 = {
		glow = true
	}
	slot3_1 = slot0_1._tf

	eachChild(slot3_1:Find("Main"), function (slot0, slot1)
		setActive(slot0, slot1_1[slot0.name] or slot0.name == tostring(BossRushEscapeManorPassedLayer.seriesId))
	end)

	slot2_1 = function(slot0, slot1)
		setActive(slot0:Find("UnFinished"), slot1 > 0)
		setActive(slot0:Find("Challengeing"), slot1 == 0)
		setActive(slot0:Find("Finished"), slot1 < 0)
	end

	slot3_1 = function(slot0_2, slot1)
		setSlider(slot0_1.rtSlider, 0, slot1 - 1, slot0_2 - 1)
		UIItemList.StaticAlign(slot0_1.rtContent, slot0_1.rtTpl, slot1 - 1, function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot2_1(slot2:Find("left"), slot1 - slot0_2)
				slot2_1(slot2:Find("right"), slot1 + 1 - slot0_2)
			end
		end)
	end

	seriesAsync({
		function (slot0)
			slot3_1(slot0_1.contextData.curIndex, slot0_1.contextData.maxIndex)
			onDelayTick(slot0, 0.5)
		end
	}, function ()
		local slot0, slot1, slot3
		slot0 = slot0_1.contextData.curIndex
		slot1 = slot0_1.contextData.maxIndex

		slot2_1(slot0_1.rtContent:GetChild(slot0 - 1):Find("left"), -1)

		if slot0 > 1 then
			slot2_1(slot0_1.rtContent:GetChild(slot0 - 2):Find("right"), -1)
		end

		slot3 = slot0_1

		slot3:combatPreload(function ()
			seriesAsync({
				function (slot0)
					slot3_1(slot0_1.contextData.curIndex + 1, slot0_1.contextData.maxIndex)
					onDelayTick(slot0, 1.5)
				end
			}, function ()
				slot0_1:emit(ChallengePassedCombatLoadMediator.FINISH, slot0_1._loadObs)
			end)
		end)
	end)
end

slot0.combatPreload = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot8, slot6_1
	PoolMgr.GetInstance():DestroyAllSprite()

	slot0_1._loadObs = {}

	ys.Battle.BattleFXPool.GetInstance():Init()

	slot2 = ys.Battle.BattleResourceManager.GetInstance()

	slot2:Init()

	slot3, slot4 = CombatLoadUI.GetTotalResourceList(slot0_1.contextData)

	for slot8, slot9 in ipairs(slot3) do
		slot2:AddPreloadResource(slot9)
	end

	for slot8, slot9 in ipairs(slot4) do
		slot2:AddPreloadCV(slot9)
	end

	slot6_1 = 0
	slot8 = pg.UIMgr.GetInstance()

	setActive(slot8:GetMainCamera(), true)

	slot6_1 = slot2:StartPreload(function ()
		slot1_1()
	end, function (slot0)
		local slot1
		slot1 = nil

		setSlider(slot0_1.rtSlider, 0, slot0_1.contextData.maxIndex - 1, slot0_1.contextData.curIndex - 1 + (slot6_1 == 0 and 0 or slot0 / slot6_1))
	end)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
