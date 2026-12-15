local slot0_0
slot0_0 = class("BackYardDecorationPutlistPage", import(".BackYardDecorationBasePage"))
slot0_0.SELECTED_FURNITRUE = "BackYardDecorationPutlistPage:SELECTED_FURNITRUE"

slot0_0.getUIName = function(slot0)
	return "BackYardPutListPage"
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1:bind(BackYardDecrationLayer.INNER_SELECTED_FURNITRUE, function (slot0, slot1)
		slot0_1:Selected(slot1)
	end)

	slot0_1._bg = slot0_1._tf:Find("frame")
	slot0_1.scrollRect = slot0_1._tf:Find("frame/frame/scrollrect"):GetComponent("LScrollRect")
	slot0_1.scrollRectTF = slot0_1._tf:Find("frame/frame/scrollrect")
	slot0_1.emptyTF = slot0_1._tf:Find("frame/frame/empty")
	slot0_1.arr = slot0_1._tf:Find("frame/frame/arr")

	setText(slot0_1._tf:Find("frame/title/Text"), i18n("courtyard_label_putlist_title"))
end

slot0_0.OnInit = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.arr, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = function()
		if slot0_1.timer then
			slot0_1.timer:Stop()

			slot0_1.timer = nil
		end
	end

	slot2_1 = function(slot0)
		slot0_1.timer = Timer.New(slot0, 0.8, 1)

		slot0_1.timer:Start()
	end

	slot3_1 = function(slot0)
		local slot1, slot2, slot8, slot9, slot10, slot11, slot12
		slot1 = slot0_0.change2ScrPos(slot0_1.scrollRectTF:Find("content"), slot0.position)
		slot2 = nil

		for slot6, slot7 in pairs(slot0_1.cards) do
			slot8 = slot7._tf
			slot9 = slot8.localPosition.x
			slot10 = slot8.localPosition.y
			slot11 = Vector2(slot9 + slot8.rect.width / 2, slot10 + slot8.rect.height / 2)
			slot12 = Vector2(slot9 + slot8.rect.width / 2, slot10 - slot8.rect.height / 2)

			if Vector2(slot9 - slot8.rect.width / 2, slot10 - slot8.rect.height / 2).x < slot1.x and slot1.x < slot12.x and slot12.y < slot1.y and slot1.y < slot11.y then
				slot2 = slot7

				break
			end
		end

		return slot2
	end

	slot4 = GetOrAddComponent(slot0_1.scrollRectTF, typeof(EventTriggerListener))

	slot4:AddPointDownFunc(function (slot0, slot1)
		local slot2_2
		slot2_2 = slot3_1(slot1)
		slot0_1.downPosition = slot1.position

		if slot2_2 then
			slot1_1()
			slot2_1(function ()
				slot0_1.lock = true

				slot0_1.contextData.furnitureDescMsgBox:ExecuteAction("SetUp", slot2_2.furniture, slot2_2._tf.position, true)
			end)
		end
	end)
	slot4:AddPointUpFunc(function (slot0, slot1)
		local slot2, slot3
		slot1_1()

		if slot0_1.lock then
			slot2 = slot0_1.contextData.furnitureDescMsgBox

			slot2:ExecuteAction("Hide")
			onNextTick(function ()
				slot0_1.lock = false
			end)
		else
			if Vector2.Distance(slot1.position, slot0_1.downPosition) > 1 then
				return
			end

			slot3 = slot3_1(slot1)

			if slot3 then
				slot0_1:emit(BackYardDecorationMediator.ON_SELECTED_FURNITRUE, slot3.furniture.id)
				slot3:MarkOrUnMark(slot0_1.card.furniture.id)

				slot0_1.selectedId = slot0_1.card.furniture.id

				slot0_1:emit(slot0_0.SELECTED_FURNITRUE)
			end
		end
	end)
end

slot0_0.ClearMark = function(slot0)
	slot0.selectedId = nil

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:MarkOrUnMark(slot0.selectedId)
	end
end

slot0_0.Selected = function(slot0, slot1)
	slot0:ClearMark()

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.furniture and slot6.furniture.id == slot1 then
			slot6:MarkOrUnMark(slot1)

			break
		end
	end

	slot0.selectedId = slot1
end

slot0_0.change2ScrPos = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = BackYardDecorationPutCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1], slot0.selectedId)
end

slot0_0.OnDisplayList = function(slot0)
	local slot2
	slot0.displays = {}
	slot2 = slot0.dorm:GetTheme(getProxy(DormProxy).floor)
	slot3 = {}

	if slot2 then
		slot3 = slot2:GetAllFurniture()
	end

	for slot7, slot8 in pairs(slot3) do
		table.insert(slot0.displays, Furniture.New({
			count = 1,
			id = slot8.configId
		}))
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return slot0:getConfig("type") < slot1:getConfig("type")
	end)
	setActive(slot0.emptyTF, #slot0.displays == 0)

	slot0.scrollRect.enabled = true

	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0_0.Show = function(slot0_1)
	local slot2
	slot0_0.super.Show(slot0_1)

	slot2 = LeanTween.value(slot0_1._bg.gameObject, slot0_1._bg.anchoredPosition.x, 0, 0.4)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1._bg, {
			x = slot0
		})
	end))

	slot2:setOnComplete(System.Action(function ()
		if slot0_1.OnShow then
			slot0_1.OnShow(true)
		end
	end))

	if slot0_1.OnShowImmediately then
		slot0_1.OnShowImmediately()
	end
end

slot0_0.Hide = function(slot0_1)
	local slot5, slot6
	slot6 = 0.4

	slot5 = function()
		slot0_0.super.Hide(slot0_1)

		if slot0_1.OnShow then
			slot0_1.OnShow(false)
		end
	end

	LeanTween.value(slot0_1._bg.gameObject, 0, -slot0_1._bg.rect.width, slot6):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1._bg, {
			x = slot0
		})
	end)):setOnComplete(System.Action(slot5))

	for slot5, slot6 in pairs(slot0_1.cards) do
		slot6:Clear()
	end
end

slot0_0.OnDormUpdated = function(slot0)
	slot0:OnDisplayList()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
