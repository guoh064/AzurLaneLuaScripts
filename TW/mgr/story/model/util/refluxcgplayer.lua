local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("ReFluxCGPlayer", import("..animation.StoryAnimtion"))
slot1_0 = "anim_CG_1_show"
slot2_0 = "anim_CG_1"
slot3_0 = "anim_CG_2"
slot4_0 = "anim_CG_1_hide"
slot5_0 = "anim_CG_textfx"

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.topBox = slot0._tf:Find("CGbox_top")
	slot0.bottomBox = slot0._tf:Find("CGbox_bottom")
	slot0.topDft = slot0.topBox:GetComponent(typeof(DftAniEvent))
	slot0.topAnim = slot0.topBox:GetComponent(typeof(Animation))
	slot0.bottomDft = slot0.bottomBox:GetComponent(typeof(DftAniEvent))
	slot0.bottomAnim = slot0.bottomBox:GetComponent(typeof(Animation))
	slot0.topBg = slot0.topBox:Find("1/mask/CG1"):GetComponent(typeof(Image))
	slot0.bottomBg = slot0.bottomBox:Find("2/CG2"):GetComponent(typeof(Image))
	slot0.blurSize = pg.UIMgr.GetInstance().cameraBlurs[pg.UIMgr.CameraUI][1].blurSize
	slot0.title = slot0.topBox:Find("text")
	slot0.titleAnim = slot0.title:GetComponent(typeof(Animation))
	slot0.titleDft = slot0.title:GetComponent(typeof(DftAniEvent))
	slot0.titleTxt = slot0.title:Find("animroot/text"):GetComponent(typeof(Text))
end

slot0_0.Play = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	assert(#slot1 >= 3, "bgs can not be empty")
	slot0_1:UpdateLayout(slot1[1], slot1[2])

	slot3_1 = {}

	table.insert(slot3_1, function (slot0)
		slot0_1:PlayEnterAnimation(slot0)
	end)

	slot4 = #slot1 - 2
	slot0_1.speed = 1

	for slot8 = 3, #slot1 do
		local slot9_1
		slot9_1 = slot1[slot8]

		if slot8 == slot4 then
			table.insert(slot3_1, function (slot0)
				slot0_1:PlayTitleAniamtion(slot0)
			end)
		end

		table.insert(slot3_1, function (slot0)
			slot0_1:PlayTurnAnimation(slot0_1.speed, slot0)
		end)
		table.insert(slot3_1, function (slot0)
			slot0_1:ReplaceGC(slot9_1, slot0)
		end)
	end

	parallelAsync({
		function (slot0)
			seriesAsync(slot3_1, slot0)
		end,
		function (slot0)
			slot0_1.titleAnimCallback = slot0
		end
	}, function ()
		seriesAsync({
			function (slot0)
				slot0_1:PlayExitAnimation(slot0)
			end,
			function (slot0)
				slot0_1:ResetCG(slot0)
			end
		}, slot2_1)
	end)
end

slot0_0.ResetCG = function(slot0, slot1)
	slot0:ResetLayout()
	slot0:ResetBlurSize()
	slot1()
end

slot0_0.UpdateSpeed = function(slot0)
	slot0.speed = slot0.speed + 0.2
	slot0.speed = math.clamp(slot0.speed, 1, 2)
end

slot0_0.UpdateLayout = function(slot0, slot1, slot2)
	setActive(slot0.title, false)
	pg.UIMgr.GetInstance():BlurPanel(slot0.topBox)
	setParent(slot0.bottomBox, pg.UIMgr.GetInstance().UIOrigin)

	slot0.topBg.sprite = LoadSprite("bg/" .. slot1)
	slot0.bottomBg.sprite = LoadSprite("bg/" .. slot2)
end

slot0_0.ResetLayout = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.topBox, slot0._tf)
	setParent(slot0.bottomBox, slot0._tf)
end

slot0_0.PlayTitleAniamtion = function(slot0_1, slot1)
	slot0_1.titleAnim:Stop()

	slot0_1.titleTxt.text = ""

	slot0_1:SetTriggerEvent(slot0_1.titleDft, function ()
		slot0_1.titleTxt.text = i18n("refux_cg_title")
	end)
	slot0_1:SetEndEvent(slot0_1.titleDft, function ()
		if slot0_1.titleAnimCallback then
			slot0_1.titleAnimCallback()

			slot0_1.titleAnimCallback = nil
		end
	end)
	slot0_1.titleAnim:Play(slot5_0)
	setActive(slot0_1.title, true)
	slot1()
end

slot0_0.PlayEnterAnimation = function(slot0, slot1)
	slot0:SetEndEvent(slot0.topDft, slot1)
	slot0.topAnim:Play(slot1_0)
end

slot0_0.PlayExitAnimation = function(slot0, slot1)
	setActive(slot0.bottomBox, false)
	slot0:SetEndEvent(slot0.topDft, slot1)
	slot0.topAnim:Play(slot4_0)
end

slot0_0.PlayTurnAnimation = function(slot0_1, slot1_1, slot2)
	slot0_1:StopAniamtion(slot0_1.topAnim, slot2_0)
	slot0_1:StopAniamtion(slot0_1.bottomAnim, slot3_0)
	parallelAsync({
		function (slot0)
			slot0_1:SetEndEvent(slot0_1.topDft, slot0)
			slot0_1:PlayAniamtion(slot0_1.topAnim, slot1_1, slot2_0)
		end,
		function (slot0)
			slot0_1:SetEndEvent(slot0_1.bottomDft, slot0)
			slot0_1:PlayAniamtion(slot0_1.bottomAnim, slot1_1, slot3_0)
		end,
		function (slot0)
			slot0_1:UpdateBlurSize(3, 0, 0.35 / slot1_1, slot0)
		end
	}, slot2)
end

slot0_0.UpdateBlurSize = function(slot0, slot1, slot2, slot3, slot4)
	local slot5_1
	slot5_1 = pg.UIMgr.GetInstance().cameraBlurs[pg.UIMgr.CameraUI][1]

	slot0:TweenValue(slot0._tf, slot1, slot2, slot3, 0, function (slot0)
		slot5_1.blurSize = slot0
	end, slot4)
end

slot0_0.ResetBlurSize = function(slot0)
	pg.UIMgr.GetInstance().cameraBlurs[pg.UIMgr.CameraUI][1].blurSize = slot0.blurSize
end

slot0_0.ReplaceGC = function(slot0, slot1, slot2)
	slot0:UpdateSpeed()
	slot0:StopAniamtion(slot0.topAnim, slot2_0)
	slot0:StopAniamtion(slot0.bottomAnim, slot3_0)

	slot0.topBg.sprite = slot0.bottomBg.sprite
	slot0.bottomBg.sprite = LoadSprite("bg/" .. slot1)

	slot2()
end

slot0_0.SetEndEvent = function(slot0, slot1_1, slot2_1)
	slot1_1:SetEndEvent(nil)
	slot1_1:SetEndEvent(function ()
		slot1_1:SetEndEvent(nil)
		slot2_1()
	end)
end

slot0_0.SetTriggerEvent = function(slot0, slot1_1, slot2_1)
	slot1_1:SetTriggerEvent(nil)
	slot1_1:SetTriggerEvent(function ()
		slot1_1:SetTriggerEvent(nil)
		slot2_1()
	end)
end

slot0_0.PlayAniamtion = function(slot0, slot1, slot2, slot3)
	slot1:get_Item(slot3).speed = slot2

	slot1:Play(slot3)
end

slot0_0.StopAniamtion = function(slot0, slot1, slot2)
	slot1:get_Item(slot2).speed = 1
	slot1:get_Item(slot2).time = 0

	slot1:Rewind(slot2)
	slot1:Sample()
end

slot0_0.Dispose = function(slot0)
	slot0.topDft:SetEndEvent(nil)
	slot0.bottomDft:SetEndEvent(nil)
	slot0.titleDft:SetEndEvent(nil)
	slot0.titleDft:SetTriggerEvent(nil)
	slot0:ResetLayout()

	slot0._go = nil
	slot0._tf = nil
	slot0.topBox = nil
	slot0.bottomBox = nil
	slot0.topDft = nil

	slot0:ClearAnimation()
end

return slot0_0
