local slot0_0
slot0_0 = class("AllBuffDetailLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "TechnologyTreeAllBuffUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
end

slot0_0.didEnter = function(slot0)
	slot0:BlurPanel(slot0._tf)
	slot0:addListener()
	slot0:updateDetail()
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

slot0_0.initData = function(slot0)
	slot0.technologyNationProxy = getProxy(TechnologyNationProxy)
	slot0.tecList = slot0.technologyNationProxy:GetTecList()
	slot0.typeAttrTable, slot0.typeOrder, slot0.typeAttrOrderTable = slot0.technologyNationProxy:getTecBuff()
	slot0.typeOrder = ShipType.FilterOverQuZhuType(slot0.typeOrder)
end

slot0_0.findUI = function(slot0)
	slot0.backBtn = slot0._tf:Find("BG")
	slot0.scrollView = slot0._tf:Find("Scroll View")
	slot0.viewport = slot0.scrollView:Find("Viewport")
	slot0.typeContainer = slot0.viewport:Find("Content")
	slot0.typeItemTpl = slot0._tf:Find("TypeItemTpl")
	slot0.buffItemTpl = slot0._tf:Find("BuffItemTpl")
	slot0.scrollViewGroupCom = GetComponent(slot0.scrollView, "VerticalLayoutGroup")
	slot0.scrollViewFitterCom = GetComponent(slot0.scrollView, "ContentSizeFitter")
	slot0.viewportGroupCom = GetComponent(slot0.viewport, "VerticalLayoutGroup")
	slot0.viewportFitterCom = GetComponent(slot0.viewport, "ContentSizeFitter")
	slot0.setValueBtn = slot0._tf:Find("Scroll View/bg/SetValueBtn")
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.backBtn)
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.setValueBtn, function ()
		if getProxy(ChapterProxy):getActiveChapter(true) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("attrset_disable"))
		else
			slot0_1:emit(AllBuffDetailMediator.OPEN_SET_VALUE_LAYER)
		end
	end, SFX_PANEL)
end

slot0_0.updateDetail = function(slot0_1)
	local slot1
	slot1 = UIItemList.New(slot0_1.typeContainer, slot0_1.typeItemTpl)

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("TypeTitle/TypeImg")
			slot5 = slot2:Find("Container")
			slot6 = slot0_1.typeOrder[slot1 + 1]

			setImageSprite(slot2:Find("TypeTitle/TypeTextImg"), GetSpriteFromAtlas("ShipType", "ch_title_" .. slot6))
			setImageSprite(slot3, GetSpriteFromAtlas("ShipType", "buffitem_tec_" .. slot6), true)
			Canvas.ForceUpdateCanvases()
			slot0_1:updateBuffList(slot5, slot6)
		end
	end)
	slot1:align(#slot0_1.typeOrder)
	Canvas.ForceUpdateCanvases()

	if slot0_1.scrollView.rect.height >= 850 then
		slot0_1.viewportGroupCom.enabled = false
		slot0_1.viewportFitterCom.enabled = false
		slot0_1.scrollViewFitterCom.enabled = false
		slot0_1.scrollView.sizeDelta = Vector2.New(0, 850)
		GetComponent(slot0_1.scrollView, "ScrollRect").enabled = true
	end

	setActive(slot0_1.scrollView, false)
	setActive(slot0_1.scrollView, true)
end

slot0_0.updateBuffList = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1
	slot3 = UIItemList.New(slot1, slot0_1.buffItemTpl)
	slot4_1 = slot0_1.typeAttrTable[slot2_1]
	slot5_1 = slot0_1.typeAttrOrderTable[slot2_1]

	slot3:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8
		if slot0 == UIItemList.EventUpdate then
			slot4 = slot2:Find("ValueText")
			slot5 = slot5_1[slot1 + 1]
			slot6 = slot4_1[slot5]
			slot7 = slot0_1.technologyNationProxy:getSetableAttrAdditionValueByTypeAttr(slot2_1, slot5)

			setText(slot2:Find("AttrText"), AttributeType.Type2Name(pg.attribute_info_by_type[slot5].name))

			slot8 = nil

			if slot7 == slot6 then
				slot8 = "#00FF32FF"
			elseif slot7 == 0 then
				slot8 = "#CA5B5BFF"
			elseif slot7 < slot6 then
				slot8 = "#A5BBD6FF"
			end

			setText(slot4, setColorStr("+" .. slot7, slot8))
		end
	end)
	slot3:align(#slot5_1)
end

return slot0_0
