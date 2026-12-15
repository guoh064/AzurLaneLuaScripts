local slot0_0
slot0_0 = class("SVAchievement", import("view.base.BaseSubView"))
slot0_0.HideView = "SVAchievement.HideView"

slot0_0.getUIName = function(slot0)
	return "SVAchievement"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot1 = slot1:Find("display")
	slot2 = slot0_1._tf.rect.width / slot1.rect.width
	slot1.localScale = Vector3.New(slot2, slot2, 0)
	slot0_1.rtDesc = slot1:Find("desc")
	slot3 = slot0_1.rtDesc
	slot0_1.rtStar = slot3:Find("star")

	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.isClosing then
			return
		end

		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.Show = function(slot0)
	setAnchoredPosition(slot0.rtStar, Vector2.New(100, 0))
	setActive(slot0.rtStar:Find("SVAstar"), false)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0_0.Hide = function(slot0_1)
	local slot2, slot1_1
	slot0_1.isClosing = true
	slot1_1 = slot0_1.rtDesc
	slot1_1 = slot1_1:InverseTransformPoint(slot0_1.starWorldPos)
	slot2 = {}

	table.insert(slot2, function (slot0)
		setActive(slot0_1.rtStar:Find("SVAstar"), true)
		LeanTween.moveLocal(go(slot0_1.rtStar), Vector3.New(slot1_1.x, slot1_1.y, 0), 0.5):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot2, function (slot0)
		Timer.New(slot0, 1.1):Start()
	end)
	seriesAsync(slot2, function ()
		slot0_1.isClosing = false

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
		setActive(slot0_1._tf, false)
		slot0_1:emit(slot0_0.HideView)
	end)
end

slot0_0.Setup = function(slot0, slot1, slot2)
	setText(slot0.rtDesc, slot1.config.target_desc)

	slot0.starWorldPos = slot2
end

return slot0_0
