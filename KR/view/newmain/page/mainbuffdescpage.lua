local slot0_0
slot0_0 = class("MainBuffDescPage", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0_1, slot1, slot2, slot3)
	slot0_1:bind(NewMainScene.ON_BUFF_DESC, function (slot0, slot1, slot2)
		slot0_1:ExecuteAction("Show", slot1, slot2)
	end)
end

slot0_0.getUIName = function(slot0)
	return "MainUIBuffDescWindow"
end

slot0_0.OnLoaded = function(slot0)
	slot0.descTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)
	slot0:RemoveDescTimer()
	slot0:AddCloseTimer()
	slot0:UpdateDesc(slot1)

	slot0._tf.localPosition = slot2
	slot0._parentTf = slot0._tf.parent

	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0_0.UpdateDesc = function(slot0_1, slot1_1)
	if slot1_1:getConfig("max_time") <= 0 then
		slot0_1.descTxt.text = slot1_1:getConfig("desc")

		return
	end

	slot0_1.descTimer = Timer.New(function ()
		slot0_1:UpdateDescPreSce(slot1_1)
	end, 1, -1)

	slot0_1.descTimer:Start()
	slot0_1.descTimer.func()
end

slot0_0.UpdateDescPreSce = function(slot0, slot1)
	local slot4
	slot2 = slot1:getConfig("desc")
	slot4 = slot1.timestamp - pg.TimeMgr.GetInstance():GetServerTime()

	if slot4 > 0 then
		slot0.descTxt.text = string.gsub(slot2, "$1", pg.TimeMgr.GetInstance():DescCDTime(slot4))
	else
		slot0:Hide()
	end
end

slot0_0.RemoveDescTimer = function(slot0)
	if slot0.descTimer then
		slot0.descTimer:Stop()

		slot0.descTimer = nil
	end
end

slot0_0.AddCloseTimer = function(slot0_1)
	slot0_1:RemoveCloseTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:Hide()
	end, 7, 1)

	slot0_1.timer:Start()
end

slot0_0.RemoveCloseTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0:RemoveCloseTimer()
	slot0:RemoveDescTimer()
end

slot0_0.Disable = function(slot0)
	if slot0:GetLoaded() and slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveCloseTimer()
	slot0:RemoveDescTimer()
end

return slot0_0
