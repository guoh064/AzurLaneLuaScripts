slot0 = class("FileDownloadPanel", import(".MsgboxSubPanel"))

slot0.getUIName = function(slot0)
	return "FileDownloadBox"
end

slot0.OnInit = function(slot0)
	slot0:findUI()
	slot0:addListener()
end

slot0.UpdateView = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1.onYes

	slot1.onYes = function()
		pg.FileDownloadMgr.GetInstance():SetRemind(slot0_1.curStopValue)
		slot2_1()
	end

	slot0_1:PreRefresh(slot1)
	setText(slot0_1.contextText, slot1.content)

	rtf(slot0_1.viewParent._window).sizeDelta = Vector2.New(1000, 638)

	setActive(slot0_1.toggleTF, not slot1.hideToggle)
	slot0_1:PostRefresh(slot1)
end

slot0.findUI = function(slot0)
	slot0.contextText = slot0._tf:Find("Context")
	slot0.toggleTF = slot0._tf:Find("Toggle")
	slot0.tickTF = slot0.toggleTF:Find("Tip/TickBG/Tick")
end

slot0.addListener = function(slot0_1)
	slot0_1.curStopValue = false

	onToggle(slot0_1, slot0_1.toggleTF, function (slot0)
		slot0_1.curStopValue = slot0
	end, SFX_CONFIRM, SFX_CANCEL)
end

return slot0
