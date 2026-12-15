local slot0_0, slot1_0
slot0_0 = class("ShipModLayer", import("..base.BaseUI"))
slot1_0 = 12
slot0_0.IGNORE_ID = 4

slot0_0.getUIName = function(slot0)
	return "ShipModUI"
end

slot0_0.getGroupName = function(slot0)
	return "ShipMainScene"
end

slot0_0.setShipVOs = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.init = function(slot0)
	slot0.blurPanelTF = slot0._tf:Find("blur_panel")
	slot0.mainPanel = slot0._tf:Find("blur_panel/main")
	slot0.shipContainer = slot0.mainPanel:Find("bg/add_ship_panel/ships")
	slot0.attrsPanel = slot0.mainPanel:Find("bg/property_panel/attrs")

	setText(slot0.mainPanel:Find("bg/add_ship_panel/title/tip"), i18n("ship_mod_exp_to_attr_tip"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.mainPanel:Find("ok_btn"), function ()
		local slot0, slot1
		slot0 = function()
			local slot0, slot1
			slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1.shipVO)

			if not slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot1)

				return
			end

			if not slot0_1.contextData.materialShipIds or #slot0_1.contextData.materialShipIds == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

				return
			else
				slot0_1:startModShip()
			end
		end

		if slot0_1.shipVO:isActivityNpc() then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("npc_strength_tip"),
				onYes = slot0
			})
		else
			slot0()
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.mainPanel:Find("cancel_btn"), function ()
		local slot0
		slot0 = slot0_1.contextData.materialShipIds

		if not slot0 or table.getCount(slot0) == 0 then
			return
		end

		slot0_1:clearAllShip()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.mainPanel:Find("select_btn"), function ()
		slot0_1:emit(ShipModMediator.ON_AUTO_SELECT_SHIP)
	end, SFX_CANCEL)
	slot0_1:initAttrs()

	slot0_1.inited = true

	slot0_1:emit(ShipModMediator.LOADEND, slot0_1.mainPanel)
	slot0_1:blurPanel(true)
end

slot0_0.blurPanel = function(slot0, slot1)
	if slot1 then
		slot0:OverlayPanel(slot0.blurPanelTF, {
			pbList = {
				slot0.mainPanel:Find("bg")
			},
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
	else
		slot0:UnOverlayPanel(slot0.blurPanelTF, slot0._tf)
	end
end

slot0_0.startModShip = function(slot0_1)
	local slot1
	if not slot0_1.hasAddition then
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("ship_mod_no_addition_tip"),
			onYes = function ()
				slot0_1:emit(ShipModMediator.MOD_SHIP, slot0_1.shipVO.id)
			end
		})
	else
		slot0_1:emit(ShipModMediator.MOD_SHIP, slot0_1.shipVO.id)
	end
end

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1

	slot0:initSelectedShips()

	if slot0.inited then
		slot0:initAttrs()
	end
end

slot0_0.clearAllShip = function(slot0_1)
	local slot5
	for slot4 = 1, slot1_0 do
		slot5 = slot0_1.shipContainer
		slot5 = slot5:GetChild(slot4 - 1)

		setActive(slot5:Find("IconTpl"), false)
		onButton(slot0_1, slot5:Find("add"), function ()
			slot0_1:emit(ShipModMediator.ON_SELECT_MATERIAL_SHIPS)
		end, SFX_PANEL)
	end

	slot0_1.contextData.materialShipIds = nil

	slot0_1:updateAttrs()
end

slot0_0.initSelectedShips = function(slot0_1)
	local slot1, slot2, slot7
	slot1 = slot0_1.contextData.materialShipIds
	slot1 = slot1 or {}
	slot2 = table.getCount(slot1)

	for slot6 = 1, slot1_0 do
		slot7 = slot0_1.shipContainer:GetChild(slot6 - 1)

		if slot6 <= slot2 then
			slot0_1:updateShip(slot7, slot1[slot6])
		else
			onButton(slot0_1, slot7:Find("add"), function ()
				slot0_1:emit(ShipModMediator.ON_SELECT_MATERIAL_SHIPS)
			end, SFX_PANEL)
		end

		setActive(slot7:Find("IconTpl"), slot6 <= slot2)
	end
end

slot0_0.updateShip = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1.shipVOs[slot2_1]

	onButton(slot0_1, slot1_1, function ()
		local slot5
		for slot3, slot4 in ipairs(slot0_1.contextData.materialShipIds) do
			if slot2_1 == slot4 then
				slot5 = slot1_1:Find("add")

				setActive(slot1_1:Find("IconTpl"), false)
				onButton(slot0_1, slot5, function ()
					slot0_1:emit(ShipModMediator.ON_SELECT_MATERIAL_SHIPS)
				end, SFX_PANEL)
				table.remove(slot0_1.contextData.materialShipIds, slot3)
				slot0_1:updateAttrs()

				break
			end
		end
	end, SFX_PANEL)
	updateShip(slot1_1:Find("IconTpl"), slot3, {
		initStar = true
	})
	setText(slot1_1:Find("IconTpl/icon_bg/lv/Text"), slot3.level)
end

slot0_0.initAttrs = function(slot0)
	slot0.attrTFs = {}

	for slot4, slot5 in pairs(ShipModAttr.ID_TO_ATTR) do
		if slot0.IGNORE_ID ~= slot4 then
			slot0.attrTFs[slot4] = slot0.attrsPanel:Find("attr_" .. slot4)
		end
	end

	slot0:updateAttrs()
end

slot0_0.updateAttrs = function(slot0)
	slot0.hasAddition = nil

	for slot4, slot5 in pairs(slot0.attrTFs) do
		slot0:updateAttr(slot4)
	end
end

slot0_0.updateAttr = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot16, slot17
	slot2 = slot0.attrTFs[slot1]
	slot3 = slot2:Find("info")
	slot4 = slot2:GetComponent(typeof(CanvasGroup))
	slot5 = ShipModAttr.ID_TO_ATTR[slot1]
	slot6 = slot0.shipVO:getModAttrTopLimit(slot5)
	slot7 = intProperties(slot0.shipVO:getShipProperties())
	slot9 = slot0_0.getExpAddition(slot0.shipVO, slot0:getMaterialShips(slot0.contextData.materialShipIds), slot5)
	slot10 = slot0.shipVO:getModExpRatio(slot5)
	slot11 = math.max(slot0.shipVO:getModExpRatio(slot5), 1)

	if slot9 ~= 0 then
		slot0.hasAddition = true
	end

	slot12 = slot0.shipVO:getModAttrBaseMax(slot5)
	slot13 = slot0.getRemainExp(slot0.shipVO, slot5)

	setText(slot3:Find("info_container/addition"), "+" .. math.max(math.min(math.floor((slot13 + slot9) / slot11), slot12 - slot7[slot5]), 0))
	setText(slot3:Find("info_container/name"), AttributeType.Type2Name(slot5))
	setText(slot3:Find("max_container/Text"), slot12)
	setText(slot3:Find("info_container/value"), slot7[slot5])

	slot4.alpha = slot7[slot5] == 0 and 0.3 or 1

	slot0:setSliderValue(slot3:Find("prev_slider"):GetComponent(typeof(Slider)), (slot9 + slot13) / slot11)

	slot16 = slot13 / slot11
	slot17 = slot13 + slot9 .. "/" .. slot10

	if slot12 == slot7[slot5] and slot7[slot5] ~= 0 then
		slot16 = 1
		slot17 = "MAX"
	end

	slot0:setSliderValue(slot3:Find("cur_slider"):GetComponent(typeof(Slider)), slot16)
	setText(slot2:Find("exp_container/Text"), slot17)
end

slot0_0.modAttrAnim = function(slot0_1, slot1, slot2, slot3)
	local slot6, slot15, slot16, slot20, slot21, slot4_1, slot5_1
	slot4_1 = slot3 or 0.3
	slot5_1 = intProperties(slot1:getShipProperties())
	slot6 = intProperties(slot2:getShipProperties())
	slot0_1.tweens = {}

	for slot10, slot11 in pairs(slot0_1.attrTFs) do
		local slot12_1, slot14_1
		slot12_1 = ShipModAttr.ID_TO_ATTR[slot10]
		slot14_1 = slot0_1.shipVO:getModAttrBaseMax(slot12_1)

		if slot1:getModAttrTopLimit(slot12_1) == 0 then
			slot0_1:updateAttr(slot10)
		else
			local slot17_1, slot19_1, slot22_1, slot24_1, slot25_1, slot26_1, slot27_1
			slot15 = slot0_1.attrTFs[slot10]
			slot16 = slot15:Find("info")
			slot17_1 = slot16:Find("info_container/value")
			slot19_1 = math.max(slot1:getModExpRatio(slot12_1), 1)
			slot20 = slot16:Find("cur_slider")
			slot21 = slot16:Find("prev_slider")
			slot22_1 = slot20:GetComponent(typeof(Slider))
			slot24_1 = slot0_1.getRemainExp(slot1, slot12_1)
			slot25_1 = slot16:Find("info_container/addition")
			slot26_1 = slot15:Find("exp_container/Text")

			slot0_1:setSliderValue(slot21:GetComponent(typeof(Slider)), 0)
			setText(slot15:Find("exp_container/Text"), slot24_1 .. "/" .. slot19_1)

			slot27_1 = function(slot0, slot1)
				setText(slot17_1, slot0)
				setText(slot25_1, "+" .. slot1)
			end

			if slot5_1[slot12_1] - slot6[slot12_1] >= 1 then
				local slot28_1
				slot28_1 = slot6[slot12_1]

				slot0_1:tweenValue(slot22_1, slot22_1.value, 1, slot4_1, nil, function (slot0)
					slot0_1:setSliderValue(slot22_1, slot0)
				end, function ()
					local slot0, slot1
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BREAK_OUT_FULL)

					slot28_1 = slot28_1 + 1

					slot27_1(slot28_1, slot5_1[slot12_1] - slot28_1)

					slot0 = slot5_1[slot12_1] - slot28_1

					if slot0 > 0 then
						slot1 = slot0_1

						slot1:tweenValue(slot22_1, 0, 1, slot4_1, nil, function (slot0)
							slot0_1:setSliderValue(slot22_1, slot0)
						end, function ()
							local slot0
							pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BREAK_OUT_FULL)

							slot28_1 = slot28_1 + 1

							slot27_1(slot28_1, slot5_1[slot12_1] - slot28_1)

							if slot28_1 == slot5_1[slot12_1] then
								slot0 = slot0_1

								slot0:tweenValue(slot22_1, 0, slot24_1 / slot19_1, slot4_1, nil, function (slot0)
									slot0_1:setSliderValue(slot22_1, slot0)
								end, function ()
									if slot14_1 == slot5_1[slot12_1] then
										slot0_1:setSliderValue(slot22_1, 1)
										setText(slot26_1, "MAX")
									end
								end)
							end
						end, slot0)
					else
						slot1 = slot0_1

						slot1:tweenValue(slot22_1, 0, slot24_1 / slot19_1, slot4_1, nil, function (slot0)
							slot0_1:setSliderValue(slot22_1, slot0)
						end, function ()
							if slot14_1 == slot5_1[slot12_1] then
								slot0_1:setSliderValue(slot22_1, 1)
								setText(slot26_1, "MAX")
							end
						end)
					end
				end)
			else
				slot0_1:tweenValue(slot22_1, slot22_1.value, slot24_1 / slot19_1, slot4_1, nil, function (slot0)
					slot0_1:setSliderValue(slot22_1, slot0)
				end, function ()
					if slot14_1 == slot5_1[slot12_1] then
						slot0_1:setSliderValue(slot22_1, 1)
						setText(slot26_1, "MAX")
					end
				end)
			end
		end
	end
end

slot0_0.tweenValue = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6_1, slot7_1, slot8)
	local slot9
	assert(not slot0.exited, "tween after ui exited")

	if not slot0.tweens then
		return
	end

	slot0.tweens[slot1] = slot1

	LeanTween.cancel(go(slot1))

	slot9 = LeanTween.value(go(slot1), slot2, slot3, slot4):setOnUpdate(System.Action_float(function (slot0)
		if slot6_1 then
			slot6_1(slot0)
		end
	end))
	slot9 = slot9:setDelay(slot5 or 0):setOnComplete(System.Action(function ()
		if slot7_1 then
			slot7_1()
		end
	end))

	if slot8 and slot8 > 0 then
		slot9:setRepeat(slot8)
	end
end

slot0_0.getBuffExp = function()
	local slot1, slot8
	slot1 = 0

	for slot5, slot6 in ipairs(BuffHelper.GetShipModExpBuff()) do
		slot7 = math.max
		slot8 = slot6 and slot6:getConfig("benefit_effect") / 100
		slot1 = slot7(slot8 or 0, slot1)
	end

	return slot1
end

slot0_0.getModExpAdditions = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot12, slot18, slot19, slot20
	slot2 = pg.ship_data_template
	slot3 = slot2[slot0.configId].group_type
	slot4 = pg.ship_data_strengthen
	slot5 = {}
	slot6 = slot0_0.getBuffExp()

	for slot10, slot11 in pairs(ShipModAttr.ID_TO_ATTR) do
		slot12 = 0

		if slot10 ~= ShipModLayer.IGNORE_ID then
			for slot16, slot17 in pairs(slot1) do
				slot18 = slot2[slot17.configId]
				slot19 = slot18.strengthen_id

				assert(slot4[slot19], "ship_data_strengthen>>" .. slot19)

				slot20 = slot4[slot19].attr_exp[slot10 - 1]

				if slot18.group_type == slot3 then
					slot20 = slot20 * 2
				end

				slot12 = slot12 + slot20
			end
		end

		slot5[slot11] = math.floor(slot12 * (1 + slot6))
	end

	return slot5
end

slot0_0.getMaterialShips = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = ipairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		table.insert(slot2, slot0.shipVOs[slot7])
	end

	return slot2
end

slot0_0.getExpAddition = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0_0.getModExpAdditions(slot0, slot1)

	if slot0:getModAttrTopLimit(slot2) == 0 then
		return 0, 0
	else
		slot4 = Clone(slot0)

		slot4:addModAttrExp(slot2, slot3[slot2])

		return slot4:getModProperties(slot2) - slot0:getModProperties(slot2)
	end
end

slot0_0.getRemainExp = function(slot0, slot1)
	return slot0:getModProperties(slot1) % math.max(slot0:getModExpRatio(slot1), 1)
end

slot0_0.setSliderValue = function(slot0, slot1, slot2)
	slot1.value = slot2 == 0 and slot2 or math.max(slot2, 0.08)
end

slot0_0.willExit = function(slot0)
	slot0:blurPanel(false)

	slot1 = pairs
	slot2 = slot0.tweens or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(go(slot5))
	end

	slot0.tweens = nil
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(BaseUI.ON_BACK_PRESSED, true)
end

return slot0_0
