local slot0_0
slot0_0 = class("EducateCollectLayerTemplate", import("..base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	assert(nil, "getUIName方法必须由子类实现")
end

slot0_0.initConfig = function(slot0)
	assert(nil, "initConfig方法必须由子类实现")
end

slot0_0.init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:Find("anim_root")
	slot0_1.anim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("anim_root")
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("anim_root/bg")
	slot1 = slot0_1._tf
	slot0_1.windowTF = slot1:Find("anim_root/window")
	slot1 = slot0_1.windowTF
	slot0_1.curCntTF = slot1:Find("collect/cur")
	slot1 = slot0_1.windowTF
	slot0_1.allCntTF = slot1:Find("collect/all")
	slot1 = slot0_1.windowTF
	slot0_1.pageTF = slot1:Find("page")
	slot1 = slot0_1.windowTF
	slot0_1.nextBtn = slot1:Find("next_btn")
	slot1 = slot0_1.windowTF
	slot0_1.lastBtn = slot1:Find("last_btn")
	slot1 = slot0_1.windowTF
	slot0_1.paginationTF = slot1:Find("pagination")
	slot1 = slot0_1._tf
	slot0_1.performTF = slot1:Find("anim_root/perform")

	setActive(slot0_1.performTF, false)
	slot0_1:initConfig()

	slot0_1.onePageCnt = slot0_1.pageTF.childCount
	slot0_1.pages = math.ceil(#slot0_1.config.all / slot0_1.onePageCnt)
	slot0_1.curPageIndex = 1

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:playAnimClose()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:playAnimChange()

		slot0_1.curPageIndex = slot0_1.curPageIndex + 1

		slot0_1:updatePage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lastBtn, function ()
		slot0_1:playAnimChange()

		slot0_1.curPageIndex = slot0_1.curPageIndex - 1

		slot0_1:updatePage()
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 2
	})
	eachChild(slot0_1.pageTF, function (slot0)
		local slot1
		slot1 = slot0:Find("lock/unlock_btn/Text")

		slot1:GetComponent("RichText"):AddSprite("gold", slot0_1._tf:Find("res/gold"):GetComponent(typeof(Image)).sprite)
		setText(slot1, i18n("child_could_buy"))
	end)
end

slot0_0.updatePage = function(slot0)
	local slot6, slot7
	setActive(slot0.nextBtn, slot0.pages ~= 1 and slot0.curPageIndex < slot0.pages)
	setActive(slot0.lastBtn, slot0.pages ~= 1 and slot0.curPageIndex > 1)
	setText(slot0.paginationTF, slot0.curPageIndex .. "/" .. slot0.pages)

	slot1 = (slot0.curPageIndex - 1) * slot0.onePageCnt

	for slot5 = 1, slot0.onePageCnt do
		slot6 = slot0.pageTF:Find("frame_" .. slot5)
		slot7 = slot0.config[slot0.config.all[slot1 + slot5]]

		if slot7 then
			setActive(slot6, true)
			slot0:updateItem(slot7, slot6)
		else
			setActive(slot6, false)
		end
	end
end

slot0_0.updateItem = function(slot0, slot1, slot2)
	assert(nil, "updateItem方法必须由子类实现")
end

slot0_0.playAnimChange = function(slot0)
	assert(nil, "playAnimClose方法必须由子类实现")
end

slot0_0.playAnimClose = function(slot0)
	assert(nil, "playAnimClose方法必须由子类实现")
end

slot0_0.onBackPressed = function(slot0)
	slot0:playAnimClose()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
