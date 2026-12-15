local slot0_0
slot0_0 = class("ActivityBossAisaikesiScene", import(".ActivityBossSceneTemplate"))
slot0_0.ASKSRemasterStage = 1201204

slot0_0.getUIName = function(slot0)
	return "ActivityBossAisaikesiUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot4, slot1_1
	slot0_0.super.didEnter(slot0_1)

	slot1_1 = 0
	slot4 = slot0_1.mainTF

	onButton(slot0_1, slot4:Find("logo"), function ()
		slot1_1 = slot1_1 + 1

		if slot1_1 >= 10 then
			slot0_1:RemasterSuffering()

			slot1_1 = 0

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(10 - slot1_1)
	end)
end

slot0_0.UpdatePage = function(slot0)
	slot0_0.super.UpdatePage(slot0)
end

slot0_0.EnterAnim = function(slot0_1)
	local slot5, slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = function()
		local slot0
		slot0_0.super.EnterAnim(slot0_1)

		slot0 = slot0_1.loader

		slot0:GetPrefab("ui/ASKS_Loop", "", function (slot0)
			setParent(slot0, slot0_1.mainTF)
			setAnchoredPosition(slot0, {
				x = -154.7,
				y = -120.9
			})
			tf(slot0):SetAsFirstSibling()

			slot0_1.raidarAnim = slot0

			setActive(slot0, true)
		end)
	end

	if not slot0_1.contextData.showAni then
		slot1_1()

		return
	end

	slot0_1.contextData.showAni = nil
	slot2_1 = slot0_1.mainTF
	slot2_1 = slot2_1:Find("logo")

	setActive(slot2_1, false)

	slot3_1 = nil

	slot4_1 = function()
		setActive(slot2_1, true)
		setActive(slot3_1, false)
		slot0_1.loader:ReturnPrefab(slot3_1)
	end

	slot5 = slot0_1.loader

	slot5:GetPrefab("ui/asks", "asks", function (slot0)
		local slot2, slot1_2
		setParent(slot0, slot0_1._tf)

		slot3_1 = slot0
		slot1_2 = nil
		slot2 = slot0:GetComponent("DftAniEvent")

		slot2:SetEndEvent(slot4_1)
		slot2:SetTriggerEvent(function ()
			slot1_1()

			slot1_2 = true
		end)
		onButton(slot0_1, slot0, function ()
			local slot0
			slot0 = slot1_2
			slot1_2 = slot0 or slot1_1() or true

			slot4_1()
		end)
	end)
end

slot0_0.RemasterSuffering = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = GameObject.New("Mask")
	slot2 = slot1:AddComponent(typeof(RectTransform))
	slot2.anchorMin = Vector2.zero
	slot2.anchorMax = Vector2.one
	slot3 = slot1:AddComponent(typeof(Image))
	slot3.color = Color.New(0, 0, 0, 1)
	slot3.raycastTarget = false

	slot2:SetParent(slot0_1._tf)

	slot4 = pg.NewStoryMgr.GetInstance()

	slot4:Play("AISAIKESICAIDAN", function ()
		slot0_1:emit(slot0_1.contextData.mediatorClass.ON_PERFORM_COMBAT, slot0_1.ASKSRemasterStage)
	end)
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
	slot0_0.super.willExit(slot0)
end

return slot0_0
