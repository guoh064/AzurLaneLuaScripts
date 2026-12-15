local slot0_0
slot0_0 = class("NewEducateCollectLayerTemplate", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	assert(nil, "getUIName方法必须由子类实现")
end

slot0_0.getGroupName = function(slot0)
	return "NewEducateBaseUI"
end

slot0_0.initConfig = function(slot0)
	assert(nil, "initConfig方法必须由子类实现")
end

slot0_0.init = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.closeBtn = slot0_1._tf:Find("anim_root/bg")
	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.curCntTF = slot0_1.windowTF:Find("collect/cur")
	slot0_1.allCntTF = slot0_1.windowTF:Find("collect/all")
	slot0_1.pageTF = slot0_1.windowTF:Find("page")
	slot0_1.nextBtn = slot0_1.windowTF:Find("next_btn")
	slot0_1.lastBtn = slot0_1.windowTF:Find("last_btn")
	slot0_1.paginationTF = slot0_1.windowTF:Find("pagination")
	slot0_1.performTF = slot0_1._tf:Find("anim_root/perform")

	setActive(slot0_1.performTF, false)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:PlayAnimClose()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:PlayAnimChange()

		slot0_1.curPageIndex = slot0_1.curPageIndex + 1

		slot0_1:UpdatePage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lastBtn, function ()
		slot0_1:PlayAnimChange()

		slot0_1.curPageIndex = slot0_1.curPageIndex - 1

		slot0_1:UpdatePage()
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 2
	})
end

slot0_0.InitPageInfo = function(slot0)
	slot0:initConfig()

	slot0.onePageCnt = slot0.pageTF.childCount
	slot0.pages = math.ceil(#slot0.allIds / slot0.onePageCnt)
	slot0.curPageIndex = 1
end

slot0_0.UpdatePage = function(slot0)
	local slot6, slot7
	setActive(slot0.nextBtn, slot0.pages ~= 1 and slot0.curPageIndex < slot0.pages)
	setActive(slot0.lastBtn, slot0.pages ~= 1 and slot0.curPageIndex > 1)
	setText(slot0.paginationTF, slot0.curPageIndex .. "/" .. slot0.pages)

	slot1 = (slot0.curPageIndex - 1) * slot0.onePageCnt

	for slot5 = 1, slot0.onePageCnt do
		slot6 = slot0.pageTF:Find("frame_" .. slot5)
		slot7 = slot0.allIds[slot1 + slot5]

		if slot7 then
			setActive(slot6, true)
			slot0:UpdateItem(slot7, slot6)
		else
			setActive(slot6, false)
		end
	end
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	assert(nil, "updateItem方法必须由子类实现")
end

slot0_0.PlayAnimChange = function(slot0)
	assert(nil, "playAnimClose方法必须由子类实现")
end

slot0_0.onBackPressed = function(slot0)
	slot0:PlayAnimClose()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
