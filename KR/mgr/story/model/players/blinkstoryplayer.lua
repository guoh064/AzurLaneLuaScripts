local slot0_0, slot1_0
slot0_0 = class("BlinkStoryPlayer", import(".StoryPlayer"))

slot0_0.UpdateBg = function(slot0, slot1)
	slot0_0.super.UpdateBg(slot0, slot1)

	slot0.blurOptimized = pg.UIMgr.GetInstance().cameraBlurs[pg.UIMgr.CameraOverlay][1]
	slot0.blurFlag = false
	slot0.defaultBlueValues = {
		downsample = slot0.blurOptimized.downsample,
		blurSize = slot0.blurOptimized.blurSize,
		blurIteration = slot0.blurOptimized.blurIteration
	}
end

slot0_0.LoadEffects = function(slot0_1, slot1_1, slot2)
	parallelAsync({
		function (slot0)
			slot0_1:PlayOpenEyeEffect(slot1_1, slot0)
		end,
		function (slot0)
			slot0_0.super.LoadEffects(slot0_1, slot1_1, slot0)
		end
	}, slot2)
end

slot0_0.PlayOpenEyeEffect = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot1_1:GetOpenEyeData()

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadOpenEyeEffect(function (slot0)
				slot0_1.targetGo = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:ApplyOpenEyeEffect(slot1_1, slot3_1, slot0_1.targetGo, slot0)
		end,
		function (slot0)
			slot0_1:ClearTarget()
			slot0()
		end
	}, slot2)
end

slot0_0.ClearTarget = function(slot0)
	if slot0.targetGo then
		slot0.targetGo:GetComponent(typeof(Image)).material:SetFloat("_EyeClose", 1)
		Object.Destroy(slot0.targetGo)

		slot0.targetGo = nil
	end
end

slot0_0.LoadOpenEyeEffect = function(slot0_1, slot1_1)
	LoadAnyAsync("effect/openEye", "", typeof(GameObject), function (slot0)
		setParent(slot0, slot0_1.topEffectTr)

		slot0.transform.localScale = Vector3.one

		setActive(slot0, true)
		slot1_1(slot0)
	end)
end

slot1_0 = function(slot0, slot1_1, slot2, slot3, slot4)
	slot0:TweenValueWithEase(slot0._go, slot2.x, slot2.y, slot2.z, 0, slot3, function (slot0)
		slot1_1:SetFloat("_EyeClose", slot0)
	end, slot4)
end

slot0_0.ApplyOpenEyeEffect = function(slot0_1, slot1_1, slot2, slot3, slot4)
	local slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	setActive(slot0_1.bgPanel, true)

	slot5_1 = slot2.open
	slot6_1 = slot2.close
	slot7_1 = slot2.hold
	slot8_1 = slot2.ease
	slot9_1 = slot3:GetComponent(typeof(Image)).material

	seriesAsync({
		function (slot0)
			parallelAsync({
				function (slot0)
					slot1_0(slot0_1, slot9_1, slot6_1, slot8_1, slot0)
				end,
				function (slot0)
					slot0_1:ClearToBlur(slot1_1, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			parallelAsync({
				function (slot0)
					slot0_1:UpdateNextBg(slot1_1, slot0)
				end,
				function (slot0)
					slot1_0(slot0_1, slot9_1, slot7_1, slot8_1, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			parallelAsync({
				function (slot0)
					slot1_0(slot0_1, slot9_1, slot5_1, slot8_1, slot0)
				end,
				function (slot0)
					slot0_1:BlurToClear(slot1_1, slot0)
				end
			}, slot0)
		end
	}, slot4)
end

slot0_0.ClearToBlur = function(slot0_1, slot1, slot2)
	slot0_1.blurFlag = true
	slot0_1.blurOptimized.downsample = 0
	slot0_1.blurOptimized.blurSize = 0
	slot0_1.blurOptimized.blurIteration = 0
	slot0_1.blurOptimized.enabled = true

	slot0_1:TweenValueWithEase(slot0_1._go, 0, 3, slot1.closeTime * slot1.blurTimeFactor[1], 0, slot1.ease, function (slot0)
		slot0_1.blurOptimized.blurSize = slot0
		slot0_1.blurOptimized.blurIteration = slot0
	end, slot2)
end

slot0_0.BlurToClear = function(slot0_1, slot1, slot2_1)
	slot0_1:TweenValueWithEase(slot0_1._go, 3, 0, slot1.openTime * slot1.blurTimeFactor[2], 0, slot1.ease, function (slot0)
		slot0_1.blurOptimized.blurSize = slot0
		slot0_1.blurOptimized.blurIteration = slot0
	end, function ()
		slot0_1:ClearBlur()
		slot2_1()
	end)
end

slot0_0.ClearBlur = function(slot0)
	if slot0.blurFlag then
		slot0.blurOptimized.enabled = false
		slot0.blurOptimized.downsample = slot0.defaultBlueValues.downsample
		slot0.blurOptimized.blurSize = slot0.defaultBlueValues.blurSize
		slot0.blurOptimized.blurIteration = slot0.defaultBlueValues.blurIteration
		slot0.blurFlag = false
	end
end

slot0_0.UpdateNextBg = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetNextBgName()

	if not slot3 then
		slot2()

		return
	end

	setActive(slot0.bgPanel, true)

	slot0.bgPanelCg.alpha = 1
	slot4 = slot0.bgImage
	slot4.color = Color.New(1, 1, 1)
	slot4.sprite = slot0:GetBg(slot3)

	slot2()
end

slot0_0.RegisetEvent = function(slot0, slot1, slot2)
	slot2()
end

slot0_0.OnClear = function(slot0)
	slot0:ClearTarget()
	slot0:ClearBlur()
end

slot0_0.OnEnd = function(slot0)
	slot0:ClearTarget()
	slot0:ClearBlur()
end

return slot0_0
