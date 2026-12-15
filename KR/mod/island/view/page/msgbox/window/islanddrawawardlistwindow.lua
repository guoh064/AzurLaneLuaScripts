local slot0_0
slot0_0 = class("IslandDrawAwardListWindow", import("Mod.Island.View.page.msgbox.window.IslandBaseMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandDrawAwardListMsgBox"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2
	setText(slot0_1.rtTitle, i18n("island_draw_S_order_title"))
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.toggleList = UIItemList.New(slot0_1.rtToggles, slot0_1.rtToggleTpl)
	slot1 = slot0_1.toggleList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3, slot4 = unpack(slot0_1.countAwardList[slot1])
			slot2.name = slot3
			slot5 = pg.island_draw_reward[slot3]
			slot6 = Drop.New({
				type = slot5.drop_type,
				id = slot5.drop_id
			})

			IslandShopDrawAwardPage.ShowDropInfo(slot6, slot2:Find("mask/Image"))
			setScrollText(slot2:Find("name/Text"), slot6:getName())
			setText(slot2:Find("got/got/Text"), i18n("island_draw_get"))
			setActive(slot2:Find("got"), not slot4)
			slot0_1:detachOnCardButton(slot2)

			if slot4 then
				slot0_1:attachOnCardButton(slot2)
			end
		end
	end)

	slot0_1.marksList = UIItemList.New(slot0_1.rtMarks, slot0_1.rtMakrsTpl)
	slot1 = slot0_1.marksList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3, slot4 = unpack(slot0_1.countAwardList[slot1])

			setActive(slot2:Find("mark"), slot4)
			setText(slot2:Find("mark/Text"), slot1)
		end
	end)

	slot2 = slot0_1.btnConfirm

	setText(slot2:Find("Text"), i18n("word_ok"))
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:emit(IslandMediator.DRAW_AWARD_OPERATION, {
			op = "set_list",
			activity_id = slot0_1.activity.id,
			list = underscore(slot0_1.countAwardList):chain():filter(function (slot0)
				return slot0[2]
			end):map(function (slot0)
				return slot0[1]
			end):value()
		})
		slot0_1:Hide()
	end, SFX_CONFIRM)
end

slot0_0.detachOnCardButton = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot1, "EventTriggerListener")

	slot2:RemovePointClickFunc()
	slot2:RemoveBeginDragFunc()
	slot2:RemoveDragFunc()
	slot2:RemoveDragEndFunc()
end

slot0_0.attachOnCardButton = function(slot0_1, slot1_1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = GetOrAddComponent(slot1_1, "EventTriggerListener")
	slot3_1 = slot1_1.parent
	slot4_1 = {}

	slot2_1:AddBeginDragFunc(function ()
		if slot0_1.carddrag then
			return
		end

		slot0_1._currentDragDelegate = slot2_1
		slot0_1.carddrag = slot1_1

		for slot3 = 1, slot0_1.count do
			slot4_1[slot3] = slot3_1:GetChild(slot3 - 1).localPosition.x
		end

		slot0_1.before = slot1_1:GetSiblingIndex() + 1
		slot0_1.after = slot0_1.before
		slot0_1.copyCard = cloneTplTo(slot1_1, slot3_1, "copy")

		slot0_1.copyCard:SetSiblingIndex(slot0_1.before - 1)

		GetOrAddComponent(slot0_1.copyCard, typeof(CanvasGroup)).alpha = 0
		GetOrAddComponent(slot1_1, typeof(LayoutElement)).ignoreLayout = true

		slot1_1:SetAsLastSibling()
		LeanTween.scale(slot1_1, Vector3(1.1, 1.1, 1), 0.3)
	end)
	slot2_1:AddDragFunc(function (slot0, slot1)
		local slot2, slot3, slot7
		if slot0_1.carddrag ~= slot1_1 then
			return
		end

		slot2 = slot1_1.localPosition
		slot7 = #slot4_1
		slot2.x = math.clamp(slot0_1:change2ScrPos(slot3_1, slot1.position).x, slot4_1[1], slot4_1[slot7])
		slot1_1.localPosition = slot2
		slot3 = 1

		for slot7, slot8 in ipairs(slot4_1) do
			if not slot4_1[slot7 + 1] or slot2.x < (slot8 + slot4_1[slot7 + 1]) / 2 then
				slot3 = slot7

				break
			end
		end

		if slot3 ~= slot0_1.after then
			slot0_1.after = slot3

			slot0_1.copyCard:SetSiblingIndex(slot0_1.after - 1)
		end
	end)
	slot2_1:AddDragEndFunc(function (slot0, slot1)
		local slot3, slot2_2
		if slot0_1.carddrag ~= slot1_1 then
			return
		end

		slot2_2 = slot0_1._forceDropCharacter
		slot0_1._forceDropCharacter = nil
		slot0_1._currentDragDelegate = nil
		slot2_1.enabled = false
		slot3 = {}

		table.insert(slot3, function (slot0)
			if slot2_2 then
				slot1_1.localScale = Vector3(1, 1, 1)

				slot0()
			else
				parallelAsync({
					function (slot0)
						LeanTween.moveLocalX(slot1_1.gameObject, slot4_1[slot0_1.after], math.min(math.abs(slot1_1.localPosition.x - slot4_1[slot0_1.after]) / 200, 1) * 0.3):setEase(LeanTweenType.easeOutCubic):setOnComplete(System.Action(slot0))
					end,
					function (slot0)
						LeanTween.scale(slot1_1, Vector3(1, 1, 1), 0.3):setOnComplete(System.Action(slot0))
					end
				}, slot0)
			end
		end)
		seriesAsync(slot3, function ()
			Destroy(slot0_1.copyCard)

			slot0_1.copyCard = nil

			slot1_1:SetSiblingIndex(slot0_1.after - 1)

			GetOrAddComponent(slot1_1, typeof(LayoutElement)).ignoreLayout = false

			table.insert(slot0_1.countAwardList, slot0_1.after, table.remove(slot0_1.countAwardList, slot0_1.before))

			slot0_1.before = nil
			slot0_1.after = nil
			slot2_1.enabled = true
			slot0_1.carddrag = nil
		end)
	end)
end

slot0_0.ForceDropChar = function(slot0)
	if slot0._currentDragDelegate then
		slot0._forceDropCharacter = true

		LuaHelper.triggerEndDrag(slot0._currentDragDelegate)
	end
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:UpdateActivity(slot0.settings.activity)
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.countAwardList = slot1:GetList()

	mergeSort(slot0.countAwardList, CompareFuncs({
		function (slot0)
			return slot0[2] and 0 or 1
		end
	}, true))

	slot0.count = #underscore.filter(slot0.countAwardList, function (slot0)
		return slot0[2]
	end)

	slot0.toggleList:align(#slot0.countAwardList)
	slot0.marksList:align(#slot0.countAwardList)
	setText(slot0.rtCountWord, i18n("island_draw_S_order"))
end

return slot0_0
