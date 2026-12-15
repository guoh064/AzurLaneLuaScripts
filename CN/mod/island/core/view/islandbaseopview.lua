local slot0_0
slot0_0 = class("IslandBaseOpView", import(".IslandBaseSubView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)
	slot0:Init()

	slot0.enableCnt = 0
end

slot0_0.DoInit = function(slot0, slot1, slot2)
	slot0_0.super.DoInit(slot0, slot1, slot2)

	if slot0:GetEnterAnimationName() or slot0:GetExitAnimationName() then
		slot0.animataion = slot1:GetComponent(typeof(Animation))
		slot0.dftAniEvent = slot0.animataion:GetComponent(typeof(DftAniEvent))
	end
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0:GetView().opContainer
end

slot0_0.TryDisable = function(slot0_1, slot1)
	if slot0_1.exiting then
		return
	end

	slot0_1.enableCnt = slot0_1.enableCnt - 1

	if slot0_1.enableCnt == 0 then
		slot0_1.exiting = true

		slot0_1:HideUI(slot1, function ()
			slot0_1.exiting = false

			slot0_1:OnDisable()
		end)
	end
end

slot0_0.CloseAndReset = function(slot0)
	if slot0.enableCnt <= 0 then
		return
	end

	slot0.enableCnt = 1

	slot0:TryDisable()
end

slot0_0.TryEnable = function(slot0)
	slot0.enableCnt = slot0.enableCnt + 1

	if slot0.enableCnt == 1 then
		slot0:ShowUI()
		slot0:OnEnable()
	end
end

slot0_0.ShowOrHideGameObject = function(slot0, slot1, slot2)
	slot3 = GetOrAddComponent(slot1, typeof(CanvasGroup))
	slot3.alpha = slot2 and 1 or 0
	slot3.blocksRaycasts = slot2
end

slot0_0.HideUI = function(slot0_1, slot1, slot2_1)
	if defaultValue(slot1, true) then
		slot0_1:PlayExitAnimation(function ()
			slot0_1:ShowOrHideGameObject(slot0_1._go, false)
			slot2_1()
		end)
	else
		slot0_1:ShowOrHideGameObject(slot0_1._go, false)
		slot2_1()
	end
end

slot0_0.ShowUI = function(slot0)
	slot0:PlayeEnterAnimation()
	slot0:ShowOrHideGameObject(slot0._go, true)
end

slot0_0.PlayeEnterAnimation = function(slot0)
	local slot1
	slot1 = slot0:GetEnterAnimationName()

	if slot1 then
		slot0.animataion:Play(slot1)
	end
end

slot0_0.PlayExitAnimation = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1:GetExitAnimationName()

	if slot2 then
		slot0_1.dftAniEvent:SetEndEvent(function ()
			slot0_1.dftAniEvent:SetEndEvent(nil)
			slot1_1()
		end)
		slot0_1.animataion:Play(slot2)
	else
		slot1_1()
	end
end

slot0_0.OnBeforeLoaded = function(slot0)
	slot0.enableCnt = 1
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	if slot0.dftAniEvent then
		slot0.dftAniEvent:SetEndEvent(nil)
	end
end

slot0_0.OnDisable = function(slot0)
end

slot0_0.OnEnable = function(slot0)
end

slot0_0.GetEnterAnimationName = function(slot0)
	return nil
end

slot0_0.GetExitAnimationName = function(slot0)
	return nil
end

return slot0_0
