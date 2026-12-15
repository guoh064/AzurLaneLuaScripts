local slot0_0
slot0_0 = class("CourtyardPlayTheLutePage", import(".CourtYardBaseSubPage"))

slot0_0.getUIName = function(slot0)
	return "CourtyardPlayTheLuteui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("back")
	slot0.tpl = slot0._tf:Find("keys/key")
	slot1 = slot0._tf
	slot0.noteTr = slot1:Find("prints/tansou_yinfu")
	slot0.keyTplPool = {
		slot0.tpl
	}
	slot0.tpls = {}
end

slot0_0.Show = function(slot0_1, slot1)
	slot0_1.furniture = slot1
	Input.multiTouchEnabled = true

	if slot0_1.isInit then
		slot0_1:BlurPanel()
	else
		seriesAsync({
			function (slot0)
				slot0_1:InitKeys(slot0)
			end,
			function (slot0)
				slot0_1.isInit = true

				slot0_1:RegisetEvent()
				onNextTick(slot0)
			end,
			function (slot0)
				slot0_1:BlurPanel()
				slot0()
			end
		})
	end
end

slot0_0.BlurPanel = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.GetKeys = function(slot0)
	return {
		{
			"7D",
			"pipa_1"
		},
		{
			"1",
			"pipa_2"
		},
		{
			"2",
			"pipa_5"
		},
		{
			"3",
			"pipa_7"
		},
		{
			"4",
			"pipa_9"
		},
		{
			"5",
			"pipa_11"
		},
		{
			"6",
			"pipa_13"
		},
		{
			"7",
			"pipa_15"
		},
		{
			"D1",
			"pipa_3"
		},
		{
			"D2",
			"pipa_6"
		},
		{
			"D3",
			"pipa_8"
		},
		{
			"D4",
			"pipa_10"
		},
		{
			"D5",
			"pipa_12"
		},
		{
			"D6",
			"pipa_14"
		},
		{
			"D7",
			"pipa_16"
		},
		{
			"DD1",
			"pipa_4"
		}
	}
end

slot0_0.GetTpl = function(slot0)
	if #slot0.keyTplPool > 0 then
		return table.remove(slot0.keyTplPool, 1)
	else
		slot1 = slot0.tpl

		return Object.Instantiate(slot1, slot1.parent)
	end
end

slot0_0.InitKeys = function(slot0_1, slot1)
	local slot3
	slot3 = {}

	for slot7_1, slot8_1 in ipairs(slot0_1:GetKeys()) do
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = slot0_1:GetTpl()

			slot0_1:InitKey(slot1, slot8_1[1], slot8_1[2])
			table.insert(slot0_1.tpls, slot1)

			if slot7_1 % 3 == 0 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot3, slot1)
end

slot0_0.InitKey = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = slot1_1:Find("Text")
	slot4 = slot4:GetComponent(typeof(Image))
	slot4.sprite = GetSpriteFromAtlas("ui/CourtyardLute_atlas", slot2_1)

	slot4:SetNativeSize()

	slot5_1 = slot1_1:Find("sel")

	onButton(slot0_1, slot1_1, function ()
		setActive(slot5_1, true)
		slot0_1:AnimationForKey(slot1_1)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot3_1)
		slot0_1:OnStartPlay(slot2_1)
	end)

	slot6 = slot1_1:Find("animation")
	slot6 = slot6:GetComponent(typeof(DftAniEvent))

	slot6:SetEndEvent(function ()
		setActive(slot5_1, false)
		slot0_1:OnEndPlay(slot2_1)
	end)
end

slot0_0.OnStartPlay = function(slot0, slot1)
end

slot0_0.OnEndPlay = function(slot0, slot1)
end

slot0_0.AnimationForKey = function(slot0, slot1)
	slot2 = slot1:Find("animation"):GetComponent(typeof(Animation))

	slot2:Stop()
	slot2:Play()
end

slot0_0.ClearAnimationForKey = function(slot0, slot1)
	slot1:Find("animation"):GetComponent(typeof(Animation)):Stop()
	slot1:Find("animation"):GetComponent(typeof(DftAniEvent)):SetEndEvent(nil)
end

slot0_0.RegisetEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX)
end

slot0_0.Hide = function(slot0)
	Input.multiTouchEnabled = false

	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0:Emit("StopPlayMusicalInstruments", slot0.furniture.id)
end

slot0_0.ClearAllAnimation = function(slot0)
	for slot4, slot5 in ipairs(slot0.tpls) do
		slot0:ClearAnimationForKey(slot5)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearAllAnimation()

	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
