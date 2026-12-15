slot0 = class("MetaPTAwardPreviewLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "MetaPTAwardPreviewUI"
end

slot0.init = function(slot0)
	slot0:initUITextTips()
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initScrollList()
end

slot0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:updatePTInfo()
	slot0:updateScrollList()
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.initUITextTips = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot0._tf:Find("Panel/AwardTpl/PointGray/PointTipText")
	slot3 = slot0._tf:Find("Panel/AwardTpl/GetText")
	slot4 = slot0._tf:Find("Panel/AwardTpl/GotText")

	setText(slot0._tf:Find("Panel/AwardTpl/PointLight/PointTipText"), i18n("meta_pt_point"))
	setText(slot2, i18n("meta_pt_point"))
	setText(slot3, i18n("meta_award_get"))
	setText(slot4, i18n("meta_award_got"))
end

slot0.initData = function(slot0)
	slot0.curMetaProgressVO = slot0.contextData.metaProgressVO
	slot0.ptData = slot0.curMetaProgressVO.metaPtData
	slot0.itemNum = #slot0.ptData.dropList
end

slot0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot1 = slot0._tf:Find("Panel")
	slot2 = slot1:Find("PT")
	slot0.ptNumText = slot2:Find("NumText")
	slot0.ptIcon = slot2:Find("PTIcon")
	slot0.scrollViewTF = slot1:Find("ScrollView")
	slot0.awardContainerTF = slot1:Find("ScrollView/Viewport/Content")
	slot0.awardTpl = slot1:Find("AwardTpl")
	slot3 = slot0._tf:Find("NotchAdapt")
	slot0.nextArrow = slot3:Find("NextBtn")
	slot0.preArrow = slot3:Find("PreBtn")
	slot0.sizeW = GetComponent(slot0.awardTpl, "LayoutElement").preferredWidth
	slot0.spaceW = GetComponent(slot0.awardContainerTF, "HorizontalLayoutGroup").spacing
	slot0.leftW = GetComponent(slot0.awardContainerTF, "HorizontalLayoutGroup").padding.left
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0.initScrollList = function(slot0_1)
	local slot1
	slot0_1.awardUIItemList = UIItemList.New(slot0_1.awardContainerTF, slot0_1.awardTpl)
	slot1 = slot0_1.awardUIItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateAwardTpl(slot2, slot1 + 1)
		end
	end)

	slot1 = slot0_1.scrollViewTF
	slot0_1.scrollRectSC = slot1:GetComponent("ScrollRect")
	slot1 = slot0_1.scrollRectSC.onValueChanged

	slot1:AddListener(function (slot0)
		setActive(slot0_1.preArrow, slot0.x >= 0.01)
		setActive(slot0_1.nextArrow, slot0.x <= 0.99)
	end)
end

slot0.updateScrollList = function(slot0)
	slot1, slot2, slot3 = slot0.curMetaProgressVO.metaPtData:GetLevelProgress()

	slot0.awardUIItemList:align(slot2)
	setLocalPosition(slot0.awardContainerTF, {
		x = -((slot1 - 1) * (slot0.sizeW + slot0.spaceW))
	})

	if slot1 > 1 then
		setActive(slot0.preArrow, true)
	end
end

slot0.updateAwardTpl = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19_1
	slot3 = slot1:Find("Item")
	slot4 = slot3:Find("mask")
	slot5 = slot4:Find("Got")
	slot6 = slot4:Find("Lock")
	slot7 = slot1:Find("PointLight")
	slot8 = slot7:Find("NumText")
	slot9 = slot1:Find("PointGray")
	slot10 = slot9:Find("NumText")
	slot11 = slot1:Find("GetText")
	slot12 = slot1:Find("GotText")
	slot13 = slot1:Find("LockText")
	slot14 = slot1:Find("LineTpl")
	slot15 = slot1:Find("LineTpl/Light")
	slot16 = slot1:Find("LineTpl/Dark")
	slot17 = slot0_1.ptData.dropList[slot2]
	slot18 = slot0_1.ptData.targets[slot2]
	slot19_1 = {
		type = slot17[1],
		id = slot17[2],
		count = slot17[3]
	}

	updateDrop(slot3, slot19_1, {
		hideName = true
	})
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot19_1)
	end, SFX_PANEL)
	setText(slot8, slot18)
	setText(slot10, slot18)
	setText(slot13, "PHASE " .. calcFloor(slot18 / slot0_1.curMetaProgressVO.unlockPTNum * 100) .. "%")

	if slot2 < slot0_1.ptData.level + 1 then
		setActive(slot4, true)
		setActive(slot5, true)
		setActive(slot6, false)
		setActive(slot7, false)
		setActive(slot9, true)
		setActive(slot15, false)
		setActive(slot16, true)
		setActive(slot11, false)
		setActive(slot12, true)
		setActive(slot13, false)
	elseif slot0_1.ptData.count < slot18 then
		setActive(slot4, true)
		setActive(slot5, false)
		setActive(slot6, true)
		setActive(slot7, false)
		setActive(slot9, true)
		setActive(slot15, false)
		setActive(slot16, true)
		setActive(slot11, false)
		setActive(slot12, false)
		setActive(slot13, true)
	else
		setActive(slot4, false)
		setActive(slot5, false)
		setActive(slot6, false)
		setActive(slot7, true)
		setActive(slot9, false)
		setActive(slot15, true)
		setActive(slot16, false)
		setActive(slot11, true)
		setActive(slot12, false)
		setActive(slot13, false)
	end

	if slot2 == 1 then
		setActive(slot14, false)
	end
end

slot0.updatePTInfo = function(slot0)
	setImageSprite(slot0.ptIcon, LoadSprite(slot0.curMetaProgressVO:getPtIconPath()))
	setText(slot0.ptNumText, slot0.ptData.count)
end

return slot0
