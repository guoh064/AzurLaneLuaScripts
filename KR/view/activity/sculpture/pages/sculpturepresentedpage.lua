local slot0_0
slot0_0 = class("SculpturePresentedPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculpturePresentedUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.container = slot0._tf:Find("frame/container")
	slot0.sendBtn = slot0._tf:Find("frame/btn")

	setAnchoredPosition(slot0.container, {
		x = 0,
		y = -80
	})
end

slot0_0.OnInit = function(slot0)
end

slot0_0.Show = function(slot0_1, slot1, slot2, slot3)
	slot0_1:Clear()
	slot0_0.super.Show(slot0_1)

	slot0_1.id = slot1
	slot0_1.activity = slot2

	if slot3 then
		slot3()
	end

	seriesAsync({
		function (slot0)
			slot0_1:LoadSculpture(slot0)
		end
	}, function ()
		slot0_1:RegisterEvent()
	end)
	pg.BgmMgr.GetInstance():Push(slot0_1.__cname, "story-richang-8")
end

slot0_0.LoadSculpture = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1
	slot2 = slot0_1.activity
	slot3_1 = "gift_" .. slot2:GetResorceName(slot0_1.id)
	slot4 = slot0_1._loader
	slot0_1.requestChar = slot4:GetSpineChar(slot3_1, true, function (slot0)
		slot0.transform:SetParent(slot0_1.container)

		slot0.transform.localScale = Vector3.one
		slot0.transform.localPosition = Vector3(0, 0, 0)

		slot0:GetComponent(typeof(SpineAnimUI)):SetAction("normal", 0)

		slot0_1.charName = slot3_1
		slot0_1.charGo = slot0

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.sendBtn, function ()
		slot0_1:emit(SculptureScene.OPEN_GRATITUDE_PAGE, slot0_1.id)
	end, SFX_PANEL)
end

slot0_0.Clear = function(slot0)
	if slot0.requestChar then
		slot0._loader:CancelRequest(slot0.requestChar)

		slot0.requestChar = nil
	end

	slot0.charName = nil
	slot0.charGo = nil
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.BgmMgr.GetInstance():Pop(slot0.__cname)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Clear()
end

return slot0_0
