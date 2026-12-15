slot0 = class("Shrine2022SelectBuffView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "Shrine2022SelectBuffUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:Show()
	slot0:playEnterAni(true)
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:cleanManagedTween()
end

slot0.initData = function(slot0)
	slot0.onSelectFunc = slot0.contextData.onSelect
end

slot0.initUI = function(slot0_1)
	local slot5
	slot0_1.bg = slot0_1._tf:Find("BG")
	slot0_1.cloud1 = slot0_1._tf:Find("Cloud1")
	slot0_1.cloud2 = slot0_1._tf:Find("Cloud2")
	slot0_1.buffListTF = slot0_1._tf:Find("BuffContainer")
	slot0_1.buffListCG = GetComponent(slot0_1.buffListTF, "CanvasGroup")

	for slot4_1 = 1, 3 do
		slot5 = slot0_1.buffListTF

		onButton(slot0_1, slot5:GetChild(slot4_1 - 1), function ()
			if slot0_1.onSelectFunc then
				slot0_1.onSelectFunc(slot4_1)
			end

			slot0_1:closeMySelf()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeMySelf()
	end, SFX_CANCEL)
end

slot0.playEnterAni = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot3_1 = slot1 and 1000 or 0
	slot4_1 = slot1 and 0 or 1000
	slot5_1 = {
		x = slot3_1,
		y = rtf(slot0_1.cloud1).anchoredPosition.y
	}
	slot6_1 = slot1 and -1000 or 0
	slot7_1 = slot1 and 0 or -1000
	slot8_1 = {
		x = slot6_1,
		y = rtf(slot0_1.cloud2).anchoredPosition.y
	}
	slot9_1 = slot1 and 0 or 1
	slot10_1 = slot1 and 1 or 0
	slot0_1.isPlaying = true

	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.cloud1), 0, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.x = slot3_1 + (slot4_1 - slot3_1) * slot0

		setAnchoredPosition(slot0_1.cloud1, slot5_1)

		slot8_1.x = slot6_1 + (slot7_1 - slot6_1) * slot0

		setAnchoredPosition(slot0_1.cloud2, slot8_1)

		slot0_1.buffListCG.alpha = slot9_1 + (slot10_1 - slot9_1) * slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1.isPlaying = false

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0.closeMySelf = function(slot0_1)
	if slot0_1.isPlaying then
		return
	end

	slot0_1:playEnterAni(false, function ()
		slot0_1:Destroy()
	end)
end

return slot0
