EventConst = require("view/event/EventConst")
slot0 = class("EventDetailPanel")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	pg.DelegateInfo.New(slot0_1)

	slot0_1.go = slot1
	slot0_1.tr = slot1.transform
	slot0_1.dispatch = slot2
	slot3 = slot0_1.tr
	slot0_1.btn = slot3:Find("btn").gameObject

	setText(findTF(slot0_1.tr, "btn_recommend/text"), pg.gametip.event_ui_recommend.tip)
	setText(findTF(slot0_1.tr, "btn_recommend_disable/text"), pg.gametip.event_ui_recommend.tip)
	setText(findTF(slot0_1.tr, "consume/label"), pg.gametip.event_ui_consume.tip)
	setText(findTF(slot0_1.tr, "btn/start/text"), pg.gametip.event_ui_start.tip)
	setText(findTF(slot0_1.tr, "btn_disable/text"), pg.gametip.event_ui_start.tip)
	setText(findTF(slot0_1.tr, "btn/giveup/text"), pg.gametip.event_ui_giveup.tip)
	setText(findTF(slot0_1.tr, "btn/finish/text"), pg.gametip.event_ui_finish.tip)

	slot0_1.conditions = findTF(slot0_1.tr, "conditions")
	slot0_1.condition1 = findTF(slot0_1.conditions, "condition_1/mask/Text")
	slot0_1.condition2 = findTF(slot0_1.conditions, "condition_2/mask/Text")
	slot0_1.condition3 = findTF(slot0_1.conditions, "condition_3/mask/Text")
	slot3 = slot0_1.tr
	slot0_1.consume = slot3:Find("consume/Text")
	slot3 = slot0_1.tr
	slot0_1.leftShips = slot3:Find("frame/ship_contain_left")
	slot3 = slot0_1.tr
	slot0_1.rightShips = slot3:Find("frame/ship_contain_right")
	slot3 = slot0_1.tr
	slot0_1.disabeleBtn = slot3:Find("btn_disable").gameObject
	slot3 = slot0_1.tr
	slot0_1.recommentBtn = slot3:Find("btn_recommend")
	slot3 = slot0_1.tr
	slot0_1.recommentDisable = slot3:Find("btn_recommend_disable")
	slot3 = slot0_1.tr
	slot0_1.usePrevFormationBtn = slot3:Find("use_prev_formation")
	slot0_1.shipItems = {}

	eachChild(slot0_1.leftShips, function (slot0)
		table.insert(slot0_1.shipItems, 1, slot0)
	end)
	eachChild(slot0_1.rightShips, function (slot0)
		table.insert(slot0_1.shipItems, 4, slot0)
	end)
	onButton(slot0_1, slot0_1.btn, function ()
		slot0_1:onFuncClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.recommentBtn, function ()
		local slot0, slot1, slot3
		slot0 = getProxy(BayProxy)
		slot1 = slot0:getDelegationRecommendShips(slot0_1.event)

		if #slot1 > 0 then
			table.insertto(slot0_1.event.shipIds, slot1)
			slot0_1:Flush()
		else
			local slot2_2
			slot2_2 = slot0:getDelegationRecommendShipsLV1(slot0_1.event)

			if #slot2_2 > 0 then
				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					content = i18n("event_recommend_level1"),
					onYes = function ()
						table.insertto(slot0_1.event.shipIds, slot2_2)
						slot0_1:Flush()
					end
				})
			elseif not slot0_1.event:reachNum() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("event_recommend_fail"))
			end
		end
	end)
	onButton(slot0_1, slot0_1.usePrevFormationBtn, function ()
		slot0_1:UsePrevFormation()
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1, slot2)
	slot0.index = slot1
	slot0.event = slot2

	slot0:Flush()
end

slot0.UsePrevFormation = function(slot0)
	local slot1, slot2
	if slot0.event and slot0.event:ExistPrevFormation() then
		slot1 = slot0.event:GetPrevFormation()
		slot2 = {}
		slot3 = false
		slot4 = false
		slot8 = slot1

		for slot8, slot9 in ipairs(getProxy(BayProxy):getShipList(slot8)) do
			if slot9 then
				slot10, slot11 = ShipStatus.ShipStatusConflict("inEvent", slot9)

				if slot10 == ShipStatus.STATE_CHANGE_FAIL then
					slot3 = true
				elseif slot10 == ShipStatus.STATE_CHANGE_CHECK then
					slot4 = true
				else
					table.insert(slot2, slot9.id)
				end
			end
		end

		if slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("collect_tip"))
		end

		if slot4 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("collect_tip2"))
		end

		slot0.event:setShipIds(slot2)
		slot0:Flush()
	end
end

slot0.Flush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot11, slot14, slot15, slot16, slot12_1
	setActive(slot0_1.usePrevFormationBtn, slot0_1.event:ExistPrevFormation() and slot0_1.event:GetState() == EventInfo.StateNone and slot0_1.event:CanRecordPrevFormation())
	eachChild(slot0_1.btn, function (slot0)
		local slot1
		slot1 = slot0_1.event:GetState()

		if slot1 == EventInfo.StateNone and slot0.name == "start" then
			SetActive(slot0, true)
		elseif slot1 == EventInfo.StateActive and slot0.name == "giveup" then
			SetActive(slot0, true)
		elseif slot1 == EventInfo.StateFinish and slot0.name == "finish" then
			SetActive(slot0, true)
		else
			SetActive(slot0, false)
		end
	end)

	slot1 = slot0_1.event:reachLevel()
	slot2 = slot0_1.event:reachNum()
	slot3 = slot0_1.event:reachTypes()

	SetActive(slot0_1.disabeleBtn, not slot1 or not slot2 or not slot3)

	slot4 = slot0_1.event:getShipList()
	slot5 = slot0_1.event.template

	setScrollText(slot0_1.condition1, slot0_1:setConditionStr(i18n("event_condition_ship_level", slot5.ship_lv), slot1))
	setActive(findTF(slot0_1.conditions, "condition_1/mark"), slot1)
	setActive(findTF(slot0_1.conditions, "condition_1/mark1"), not slot1)
	setScrollText(slot0_1.condition2, slot0_1:setConditionStr(i18n("event_condition_ship_count", slot5.ship_num), slot2))
	setActive(findTF(slot0_1.conditions, "condition_2/mark"), slot2)
	setActive(findTF(slot0_1.conditions, "condition_2/mark1"), not slot2)
	setScrollText(slot0_1.condition3, slot0_1:setConditionStr(slot0_1.event:getTypesStr(), slot3))
	setActive(findTF(slot0_1.conditions, "condition_3/mark"), slot3)
	setActive(findTF(slot0_1.conditions, "condition_3/mark1"), not slot3)

	slot11 = slot0_1.event
	slot12_1 = slot11

	setText(slot0_1.consume, slot11.getOilConsume(slot12_1))

	for slot12_1, slot13 in ipairs(slot0_1.shipItems) do
		slot14 = slot13:Find("shiptpl")
		slot15 = slot13:Find("emptytpl")
		slot16 = slot12_1 <= #slot4

		SetActive(slot14, slot16)
		SetActive(slot15, not slot16)

		if slot16 then
			updateShip(slot14, slot4[slot12_1], {
				initStar = true
			})
			setText(findTF(slot14, "icon_bg/lv/Text"), slot4[slot12_1].level)
			onButton(slot0_1, slot14:Find("icon_bg"), function ()
				slot0_1:onRemoveClick(slot12_1)
			end, SFX_PANEL)
		else
			onButton(slot0_1, slot15, function ()
				slot0_1:onChangeClick()
			end)
		end
	end

	if slot0_1.event:GetState() == EventInfo.StateNone then
		SetActive(slot0_1.recommentBtn, true)
		SetActive(slot0_1.recommentDisable, false)
	else
		SetActive(slot0_1.recommentBtn, false)
		SetActive(slot0_1.recommentDisable, true)
	end
end

slot0.setConditionStr = function(slot0, slot1, slot2)
	return slot2 and setColorStr(slot1, COLOR_YELLOW) or setColorStr(slot1, "#F35842FF")
end

slot0.Clear = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

slot0.onChangeClick = function(slot0)
	if slot0.event:GetState() == EventInfo.StateNone then
		slot0.dispatch(EventConst.EVENT_OPEN_DOCK, slot0.event)
	end
end

slot0.onRemoveClick = function(slot0, slot1)
	if slot0.event:GetState() == EventInfo.StateNone then
		table.remove(slot0.event.shipIds, slot1)
		slot0:Flush()
	end
end

slot0.onFuncClick = function(slot0)
	local slot1
	slot1 = slot0.event:GetState()

	if slot1 == EventInfo.StateNone then
		slot0.dispatch(EventConst.EVENT_START, slot0.event)
	elseif slot1 == EventInfo.StateActive then
		slot0.dispatch(EventConst.EVENT_GIVEUP, slot0.event)
	elseif slot1 == EventInfo.StateFinish then
		slot0.dispatch(EventConst.EVENT_FINISH, slot0.event)
	end
end

return slot0
