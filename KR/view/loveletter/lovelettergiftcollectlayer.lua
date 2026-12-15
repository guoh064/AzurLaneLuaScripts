slot0 = class("LoveLetterGiftCollectLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "LoveLetterGiftCollectUI"
end

slot0.optionsPath = {}

slot0.init = function(slot0_1)
	setText(slot0_1.textTitle, i18n("loveactivity_ui_5"))
	setText(slot0_1.textHelp, i18n("loveactivity_ui_7"))
	setText(slot0_1.btnConfirm:Find("Text"), i18n("loveactivity_ui_8"))
	setText(slot0_1.btnSelectConfirm:Find("Text"), i18n("loveactivity_ui_8"))

	slot0_1.itemList = UIItemList.New(slot0_1.rtScrollContent, slot0_1.rtScrollTpl)

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot8
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.tempList[slot1]

			setText(slot2:Find("year"), tostring(slot3_2))

			slot4 = slot0_1.confirmDic[slot3_2]

			setActive(slot2:Find("icon/mask/IconTpl"), slot4)
			setActive(slot2:Find("icon/on"), slot4)
			setActive(slot2:Find("now"), slot4)

			if slot4 then
				slot5, slot6 = unpack(slot0_1.giftItemList[slot4])
				slot8 = slot2:Find("icon/mask/IconTpl")

				updateDrop(slot8, Drop.New({
					count = 1,
					type = DROP_TYPE_ITEM,
					id = slot5,
					extra = slot6
				}))
				setLoveLetterMedal(slot2:Find("now/medal"), getProxy(LoveLetterProxy):GetGroupData(slot0_1.giftGroupList[slot4]))
			end

			setActive(slot2:Find("active/active_off"), not slot4)
			setActive(slot2:Find("active/active_on"), slot4)
			setText(slot2:Find("active/Text"), i18n("loveactivity_ui_6"))

			slot5 = not slot4 and slot0_1.heap:GetLength() > 0 and table.contains(slot0_1.heapDic[slot0_1.heap:GetTop().element], slot3_2)

			setActive(slot2:Find("icon/tip"), slot5)
			setButtonEnabled(slot2:Find("icon"), slot5)

			if slot5 then
				onButton(slot0_1, slot2:Find("icon"), function ()
					slot0_1:OpenSelectWindow(slot3_2)
				end, SFX_PANEL)
			end
		end
	end)
	setActive(slot0_1.rtPanel, true)
	setActive(slot0_1.rtSelectWindow, false)
	slot0_1:BlurPanel(slot0_1._tf)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.rtBg, function ()
		if isActive(slot0_1.rtSelectWindow) then
			slot0_1:CloseSelectWindow()
		else
			slot0_1:closeView()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		local slot0, slot6, slot7
		if slot0_1.heap:GetLength() > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveactivity_ui_19"))

			return
		end

		slot0 = {}

		for slot4, slot5 in pairs(slot0_1.confirmDic) do
			slot6, slot7 = unpack(slot0_1.giftItemList[slot5])

			table.insert(slot0, {
				year = slot4,
				group_id = slot7 or slot0_1.giftGroupList[slot5],
				item_id = slot6
			})
		end

		slot0_1:emit(LoveLetterGiftCollectMediator.ON_RECORD_GIFT, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnSelectClose, function ()
		slot0_1:CloseSelectWindow()
	end, SFX_CANCEL)
	slot0_1:InitGift()
	slot0_1:DropHump()
	slot0_1:UpdateDisplay()
end

slot0.InitGift = function(slot0_1)
	local slot1, slot2, slot8, slot9, slot10, slot11, slot12
	slot0_1.giftItemList = underscore.to_array(slot0_1.contextData.items)
	slot0_1.giftGroupList = {}
	slot0_1.heapDic = {}
	slot1 = getProxy(LoveLetterProxy):GetLoveLetterItemDic()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_1.giftItemList) do
		slot8, slot9 = unpack(slot7)
		slot12 = pg.item_data_statistics[slot8].type == Item.LOVE_LETTER_TYPE

		assert(tobool(slot9) == slot12)

		slot10 = slot8
		slot11 = "_"
		slot12 = slot9 or 0

		for slot14, slot15 in pairs(slot1[slot10 .. slot11 .. slot12]) do
			assert(not slot0_1.giftGroupList[slot6] or slot0_1.giftGroupList[slot6] == slot15)

			slot0_1.giftGroupList[slot6] = slot15
			slot0_1.heapDic[slot6] = slot0_1.heapDic[slot6] or {}

			table.insert(slot0_1.heapDic[slot6], slot14)

			slot2[slot14] = true
		end
	end

	slot0_1.itemDic = slot1
	slot0_1.confirmDic = {}
	slot0_1.heap = Heap.New(underscore.keys(slot0_1.heapDic), function (slot0)
		return #slot0_1.heapDic[slot0]
	end)
	slot0_1.tempList = underscore(slot2):chain():keys():sort():value()

	assert(#slot0_1.giftItemList <= #slot0_1.tempList)
end

slot0.ConfirmItem = function(slot0, slot1, slot2)
	slot0.confirmDic[slot1] = slot2

	for slot6, slot7 in pairs(slot0.heapDic) do
		if table.removebyvalue(slot7, slot1) > 0 then
			slot0.heap:UpdateValue(slot6)
		end
	end
end

slot0.DropHump = function(slot0)
	while slot0.heap:GetLength() > 0 and slot0.heap:GetTop().value == 1 do
		slot1, slot2 = slot0.heap:POP()
		slot0.heapDic[slot1] = nil

		slot0:ConfirmItem(slot0.heapDic[slot1][1], slot1)
	end
end

slot0.UpdateDisplay = function(slot0)
	slot0.itemList:align(#slot0.tempList)
end

slot0.OpenSelectWindow = function(slot0_1, slot1_1)
	local slot5, slot6, slot2_1, slot3_1
	slot6 = slot1_1

	setText(slot0_1.textSelectTitile, i18n("loveactivity_ui_9", slot6))
	setActive(slot0_1.rtPanel, false)
	setActive(slot0_1.rtSelectWindow, true)

	slot2_1 = {}

	for slot6, slot7 in pairs(slot0_1.heapDic) do
		if table.contains(slot7, slot1_1) then
			table.insert(slot2_1, slot6)
		end
	end

	slot3_1 = nil

	UIItemList.StaticAlign(slot0_1.rtSelectScrollContent, slot0_1.rtSelectScrollTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot4, slot5, slot7
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1]
			slot4, slot5 = unpack(slot0_1.giftItemList[slot3_2])
			slot7 = slot2:Find("mask/IconTpl")

			updateDrop(slot7, Drop.New({
				count = 1,
				type = DROP_TYPE_ITEM,
				id = slot4,
				extra = slot5
			}))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot3_1 = slot3_2
				end
			end, SFX_PANEL)
		end
	end)

	slot5 = slot0_1.rtSelectScrollContent

	triggerToggle(slot5:GetChild(0), true)
	onButton(slot0_1, slot0_1.btnSelectConfirm, function ()
		slot0_1.heap:POP(slot3_1)
		slot0_1:ConfirmItem(slot1_1, slot3_1)
		slot0_1:DropHump()
		slot0_1:UpdateDisplay()
		slot0_1:CloseSelectWindow()
	end, SFX_CONFIRM)
end

slot0.CloseSelectWindow = function(slot0)
	setActive(slot0.rtPanel, true)
	setActive(slot0.rtSelectWindow, false)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	slot1 = slot0.itemList

	slot1:each(function (slot0, slot1)
		slot0 = slot0 + 1

		eachChild(slot1:Find("now/medal"), function (slot0, slot1)
			returnLoveLetterMedal(slot0)
		end)
	end)
end

return slot0
