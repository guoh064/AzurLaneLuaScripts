local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("ShipRemouldLayer", import("..base.BaseUI"))
slot1_0 = 5
slot2_0 = 6
slot3_0 = 1
slot4_0 = 9
slot5_0 = 55
slot6_0 = Vector2(-5, 25)

slot0_0.getUIName = function(slot0)
	return "ShipRemouldUI"
end

slot0_0.getGroupName = function(slot0)
	return "ShipMainScene"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"modicon"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	slot0.container = slot0._tf:Find("main/bg/container")
	slot0.gridContainer = slot0.container:Find("grids")
	slot0.gridTF = slot0.gridContainer:Find("grid_tpl")
	slot0.height = slot0.gridTF.sizeDelta.y + slot5_0
	slot0.width = slot0.gridTF.sizeDelta.x + slot4_0
	slot0.startPos = Vector2(-1 * (slot2_0 / 2 - 0.5) * slot0.width + slot6_0.x, (slot1_0 / 2 - 0.5) * slot0.height + slot6_0.y)
	slot0.containerWidth = slot2_0 * slot0.gridTF.sizeDelta.x + (slot2_0 - 1) * slot4_0
	slot0.containerHeight = slot1_0 * slot0.gridTF.sizeDelta.y + (slot1_0 - 1) * slot5_0
	slot0.container.sizeDelta = Vector2(slot0.containerWidth, slot0.containerHeight)

	setActive(slot0.gridTF, false)

	slot0.infoPanel = slot0._tf:Find("main/info_panel")
	slot0.itemContainer = slot0.infoPanel:Find("usages/items")
	slot0.itemTF = slot0.itemContainer:Find("itemTF")
	slot0.infoName = slot0.infoPanel:Find("name_container/Text"):GetComponent(typeof(Text))
	slot0.attrContainer = slot0.infoPanel:Find("align/attrs")
	slot0.attrTpl = slot0:getTpl("attr", slot0.attrContainer)
	slot0.attrTplD = slot0:getTpl("attrd", slot0.attrContainer)
	slot0.confirmBtn = slot0.infoPanel:Find("confirm_btn/activity")
	slot0.inactiveBtn = slot0.infoPanel:Find("confirm_btn/inactivity")
	slot0.completedteBtn = slot0.infoPanel:Find("confirm_btn/complete")
	slot0.shipTF = slot0._tf:Find("main/info_panel/usages/shipTF")
	slot0.skillDesc = slot0.infoPanel:Find("align/skill_desc/text")
	slot0.shipContainer = slot0.infoPanel:Find("char_container")
	slot0.lineTpl = slot0._tf:Find("resources/line")
	slot0.lineContainer = slot0.container:Find("grids/lines")
	slot0.helpBtn = GameObject.Find("/OverlayCamera/Overlay/UIMain/common/help_btn")

	if not IsNil(slot0.helpBtn) then
		setActive(slot0.helpBtn, false)
	end

	slot0.tooltip = slot0._tf:Find("tooltip")

	setActive(slot0.tooltip, false)
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1

	if slot0.curtransformId then
		slot0:updateInfo(slot0.curtransformId)
	end
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemsVO = slot1
end

slot0_0.getItemCount = function(slot0, slot1)
	return (slot0.itemsVO[slot1] or Item.New({
		count = 0,
		id = slot1
	})).count
end

slot0_0.setShipVO = function(slot0, slot1)
	slot0.shipVO = slot1
	slot0.shipGroupId = math.floor(slot0.shipVO:getGroupId())
end

slot0_0.getShipTranformData = function(slot0)
	local slot2
	slot1 = pg.ship_data_trans[slot0.shipGroupId]

	assert(slot1, "config missed [pg.ship_data_trans] shipGroup>>>." .. slot0.shipGroupId)

	slot2 = {}

	for slot6, slot7 in ipairs(slot1.transform_list) do
		for slot11, slot12 in ipairs(slot7) do
			slot2[slot12[2]] = Vector2(slot6, slot12[1])
		end
	end

	return slot2
end

slot0_0.didEnter = function(slot0)
	slot0:initTranformInfo()
	slot0:initShipModel()
end

slot0_0.initTranformInfo = function(slot0_1)
	local slot6
	slot0_1.transformIds = slot0_1:getShipTranformData()
	slot0_1.grids = {}

	for slot4_1, slot5 in pairs(slot0_1.transformIds) do
		slot6 = cloneTplTo(slot0_1.gridTF, slot0_1.gridContainer)
		go(slot6).name = slot4_1
		slot6.localPosition = Vector2(slot0_1.startPos.x + slot0_1.width * (slot5.x - 1), slot0_1.startPos.y - slot0_1.height * (slot5.y - 1))

		onToggle(slot0_1, slot6, function (slot0)
			if slot0 and slot0_1.curtransformId ~= slot4_1 then
				slot0_1:updateInfo(slot4_1)
			end
		end, SFX_PANEL)

		slot0_1.grids[slot4_1] = slot6
	end

	slot0_1.lineTFs = {}

	for slot4, slot5 in pairs(slot0_1.transformIds) do
		slot0_1:initLines(slot4)
	end

	slot0_1.posTransId = {}

	slot0_1:updateLines()

	if slot0_1.contextData.transformId then
		assert(slot0_1.grids[slot0_1.contextData.transformId], "without this transform id:" .. slot0_1.contextData.transformId)
		triggerToggle(slot0_1.grids[slot0_1.contextData.transformId], true)
	end
end

slot0_0.initLines = function(slot0, slot1)
	local slot2, slot4, slot5, slot7, slot8, slot17, slot18, slot19, slot20, slot21, slot23, slot24, slot25, slot26
	slot2 = 270
	slot3 = 75
	slot0.lineTFs[slot1] = {}
	slot4 = slot0.transformIds[slot1].x
	slot5 = slot0.transformIds[slot1].y
	slot6 = slot0.grids[slot1]
	slot7 = slot6.sizeDelta
	slot8 = slot6.localPosition
	slot9 = slot0.lineTpl

	for slot14, slot15 in pairs(pg.transform_data_template[slot1].condition_id) do
		slot17 = slot0.transformIds[slot15].y
		slot18 = Vector2(slot0.transformIds[slot15].x - slot4, slot17 - slot5)

		if slot18 ~= Vector2.zero then
			slot19 = cloneTplTo(slot9, slot0.lineContainer, slot4 .. "-" .. slot5 .. "-v")
			slot20 = cloneTplTo(slot9, slot0.lineContainer, slot4 .. "-" .. slot5 .. "-h")
			slot21 = slot18.y < 0 and 90 or -90
			slot19.eulerAngles = Vector3(0, 0, slot21)
			slot20.eulerAngles = Vector3(0, 0, slot18.x < 0 and 180 or 0)
			slot23 = math.abs(slot18.y) > 0 and math.abs(slot18.x) > 0

			if slot23 then
				slot20.localPosition = Vector2(slot8.x, slot8.y + (slot5 - slot17) * slot2, 0)
				slot25 = slot18.y < 0 and slot8.y + slot7.y / 2
				slot19.localPosition = Vector2(slot8.x, slot25 or slot8.y - slot7.y / 2)
				slot20.sizeDelta = Vector2(math.abs(slot18.x) * slot2, slot20.sizeDelta.y)
				slot19.sizeDelta = Vector2(math.abs(slot18.y) * slot2 - slot7.y / 2, slot19.sizeDelta.y)
				slot19:Find("corner").localScale = Vector3(1, slot18.x < 0 and slot21 < 0 and -1 or 1, 1)
			else
				slot20.sizeDelta = Vector2(math.abs(slot18.x) * slot2, slot20.sizeDelta.y)
				slot19.sizeDelta = Vector2(math.abs(slot18.y) * slot3, slot19.sizeDelta.y)
				slot20.localPosition = slot8
				slot24 = slot18.y < 0 and slot8.y + slot7.y / 2
				slot19.localPosition = Vector3(slot8.x, slot24 or slot8.y - slot7.y / 2, 0)
			end

			slot26 = slot19

			setActive(slot19.Find(slot26, "arr"), slot23 or math.abs(slot18.y) > 0)
			setActive(slot19:Find("corner"), slot23)
			setActive(slot20:Find("arr"), false)
			setActive(slot20:Find("corner"), false)
			table.insert(slot0.lineTFs[slot1], {
				id = slot15,
				hrz = slot20,
				vec = slot19
			})
		end
	end
end

slot0_0.updateLines = function(slot0)
	for slot4, slot5 in pairs(slot0.transformIds) do
		slot0:updateGridTF(slot4)

		if slot0:canRemould(slot4) or slot0:isFinished(slot4) then
			slot6 = ipairs
			slot7 = slot0.lineTFs[slot4] or {}

			for slot9, slot10 in slot6(slot7) do
				slot10.hrz:GetComponent("UIGrayScale").enabled = false
				slot10.vec:GetComponent("UIGrayScale").enabled = false
			end
		end
	end
end

slot0_0.getLevelById = function(slot0, slot1)
	return pg.transform_data_template[slot1].level_limit
end

slot0_0.getTransformLevel = function(slot0, slot1)
	if not slot0.shipVO.transforms[slot1] then
		return 0
	else
		return slot0.shipVO.transforms[slot1].level
	end
end

slot0_0.STATE_FINISHED = 1
slot0_0.STATE_ACTIVE = 2
slot0_0.STATE_LOCK = 3

slot0_0.getTransformState = function(slot0, slot1)
	if slot0:getTransformLevel(slot1) == pg.transform_data_template[slot1].max_level then
		return slot0_0.STATE_FINISHED
	elseif slot0:canRemould(slot1) then
		return slot0_0.STATE_ACTIVE
	else
		return slot0_0.STATE_LOCK
	end
end

slot0_0.updateGridTF = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot13, slot4_1
	slot2 = slot0.grids[slot1]
	slot3 = pg.transform_data_template[slot1]

	setText(slot2:Find("name"), slot3.name)

	slot4_1 = slot2:Find("icon"):GetComponent(typeof(Image))

	GetSpriteFromAtlasAsync("modicon", slot3.icon, function (slot0)
		if not IsNil(slot4_1) then
			slot4_1.sprite = slot0
		end
	end)

	slot5 = slot0:getTransformState(slot1)

	setActive(slot2:Find("bgs/finished"), slot5 == slot0_0.STATE_FINISHED)
	setActive(slot2:Find("bgs/ongoing"), slot5 == slot0_0.STATE_ACTIVE)
	setActive(slot2:Find("bgs/lock"), slot5 == slot0_0.STATE_LOCK)
	setActive(slot2:Find("tags/finished"), slot5 == slot0_0.STATE_FINISHED)
	setActive(slot2:Find("tags/ongoing"), slot5 == slot0_0.STATE_ACTIVE)
	setActive(slot2:Find("tags/lock"), slot5 == slot0_0.STATE_LOCK)

	slot6 = slot0:getTransformLevel(slot1)
	slot7 = slot2:Find("icon/progress")

	if slot5 == slot0_0.STATE_FINISHED then
		setText(slot7, slot6 .. "/" .. slot3.max_level)
	elseif slot5 == slot0_0.STATE_ACTIVE then
		setText(slot7, slot6 .. "/" .. slot3.max_level)
	elseif slot5 == slot0_0.STATE_LOCK then
		slot8, slot9, slot10 = slot0:canRemould(slot1)

		setText(slot7, "")

		slot13 = slot2

		setActive(slot2.Find(slot13, "tags/lock/lock_prev"), slot10 and slot10[1] == 1)

		slot13 = slot2

		setActive(slot2.Find(slot13, "tags/lock/lock_level"), slot10 and slot10[1] == 2)

		slot13 = slot2

		setActive(slot2.Find(slot13, "tags/lock/lock_star"), slot10 and slot10[1] == 3)

		if slot10 and slot10[1] == 2 then
			setText(slot2:Find("tags/lock/lock_level/Text"), slot10[2])
		elseif slot10 and slot10[1] == 3 then
			setText(slot2:Find("tags/lock/lock_star/Text"), slot10[2])
		end
	end

	slot8 = slot0.transformIds[slot1].x .. "_" .. slot0.transformIds[slot1].y

	if not slot0.posTransId[slot8] then
		slot0.posTransId[slot8] = slot1
	elseif slot0.posTransId[slot8] == slot1 then
		-- Nothing
	elseif slot5 == slot0_0.STATE_ACTIVE or slot0:getTransformState(slot0.posTransId[slot8]) ~= slot0_0.STATE_ACTIVE and slot1 < slot0.posTransId[slot8] then
		if slot0.posTransId[slot8] == slot0.curtransformId then
			slot0.curtransformId = slot1
		end

		setActive(slot0.grids[slot0.posTransId[slot8]], false)

		slot0.posTransId[slot8] = slot1
	end

	setActive(slot2, slot1 == slot0.posTransId[slot8])

	if slot0.curtransformId == slot1 then
		slot0:updateInfo(slot1)
	end
end

slot0_0.initShipModel = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = slot0_1.shipVO:getPrefab()

	if slot0_1.shipContainer.childCount ~= 0 then
		slot0_1.shipModel:Dispose()
	end

	slot2_1 = function(slot0)
		if not IsNil(slot0_1._tf) then
			slot0_1.shipModel = slot0

			slot0:SetLayer(Layer.UI)
			slot0:SetLocalScale(Vector3(slot3_0, slot3_0, 1))
			slot0:SetParent(slot0_1.shipContainer)
			slot0:SetLocalPosition(Vector2(0, 10))
			slot0:SetAction("stand2", 0)
		end
	end

	slot3 = SpineAnimChar.New()

	slot3:SetPaint(slot1)
	slot3:Load(true, function (slot0)
		slot2_1(slot0)
	end)
end

slot0_0.updateInfo = function(slot0, slot1)
	if slot0:isFinished(slot1) then
		slot0:updateFinished(slot1)
	else
		slot0:updateProgress(slot1)
	end
end

slot0_0.updateFinished = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot8, slot9, slot10, slot18, slot20, slot4_1, slot7_1, slot6_1
	slot2 = slot0_1.shipVO.transforms[slot1_1].level
	slot0_1.curtransformId = slot1_1
	slot3 = pg.transform_data_template[slot1_1]
	slot0_1.infoName.text = slot3.name
	slot4_1 = {}

	for slot8 = 1, slot2 do
		_.each(slot3.use_item[slot8], function (slot0_2)
			local slot1
			slot1 = _.detect(slot4_1, function (slot0)
				return slot0.type == DROP_TYPE_ITEM and slot0.id == slot0_2[1]
			end)

			if not slot1 then
				table.insert(slot4_1, {
					type = DROP_TYPE_ITEM,
					id = slot0_2[1],
					count = slot0_2[2]
				})
			else
				slot1.count = slot1.count + slot0_2[2]
			end
		end)
	end

	slot9 = PlayerConst.ResGold

	table.insert(slot4_1, {
		type = DROP_TYPE_ITEM,
		id = id2ItemId(slot9),
		count = slot3.use_gold * slot2
	})

	slot5 = slot0_1.itemContainer.childCount

	for slot9 = slot5, #slot4_1 - 1 do
		cloneTplTo(slot0_1.itemTF, slot0_1.itemContainer)
	end

	slot5 = slot0_1.itemContainer.childCount

	for slot9 = 1, slot5 do
		slot10 = slot0_1.itemContainer:GetChild(slot9 - 1)

		setActive(slot10, slot9 <= #slot4_1)

		if slot9 <= #slot4_1 then
			updateDrop(slot10:Find("IconTpl"), slot4_1[slot9])
			RemoveComponent(slot10, typeof(Button))
		end
	end

	setActive(slot0_1.shipTF, slot3.use_ship > 0)

	if slot3.use_ship > 0 then
		setActive(slot0_1.shipTF:Find("addTF"), false)
		setActive(slot0_1.shipTF:Find("IconTpl"), true)

		slot7_1 = slot0_1.shipTF:Find("IconTpl")

		updateDrop(slot7_1, {
			type = DROP_TYPE_SHIP,
			id = slot0_1.shipVO.configId
		})
		removeOnButton(slot0_1.shipTF)
	end

	setActive(slot0_1.skillDesc.parent, slot3.skill_id ~= 0)

	if slot3.skill_id ~= 0 then
		setText(slot0_1.skillDesc, i18n("ship_remould_material_unlock_skill", pg.skill_data_template[slot3.skill_id].name))
	end

	removeAllChildren(slot0_1.attrContainer)

	slot6_1, slot7_1 = nil

	_.each(slot3.ship_id, function (slot0)
		if slot0[1] == slot0_1.shipVO.configId then
			slot6_1 = slot0[2]
		end

		if pg.ship_data_template[slot0[1]].group_type == slot0_1.shipVO.groupId then
			slot7_1 = pg.ship_data_statistics[slot0[2]].type
		end
	end)

	if slot7_1 then
		slot8 = cloneTplTo(slot0_1.attrTplD, slot0_1.attrContainer)

		setText(slot8:Find("name"), i18n("common_ship_type"))
		setText(slot8:Find("value"), ShipType.Type2Name(slot7_1))
		setActive(slot8:Find("quest"), true)
		onButton(slot0_1, slot8, function ()
			slot0_1:showToolTip(slot1_1)
		end)
	else
		slot8 = _.reduce(slot3.effect, {}, function (slot0, slot1)
			for slot5, slot6 in pairs(slot1) do
				slot0[slot5] = (slot0[slot5] or 0) + slot6
			end

			return slot0
		end)

		for slot13, slot14 in pairs(slot0_1.shipVO:getShipProperties()) do
			if slot8[slot13] then
				slot18 = cloneTplTo(slot0_1.attrTplD, slot0_1.attrContainer)

				slot0_1:updateAttrTF_D(slot18, {
					attrName = AttributeType.Type2Name(slot13),
					value = math.floor(slot14),
					addition = slot8[slot13]
				})
			end
		end

		slot10 = pg.ship_data_template[slot0_1.shipVO.configId]

		for slot14 = 1, 3 do
			if slot8["equipment_proficiency_" .. slot14] then
				slot20 = cloneTplTo(slot0_1.attrTplD, slot0_1.attrContainer)

				slot0_1:updateAttrTF_D(slot20, {
					attrName = EquipType.LabelToName(EquipType.Types2Title(slot14, slot0_1.shipVO.configId)) .. i18n("common_proficiency"),
					value = slot0_1.shipVO:getEquipProficiencyByPos(slot14) * 100,
					addition = slot8["equipment_proficiency_" .. slot14] * 100
				}, true)
			end
		end
	end

	setActive(slot0_1.confirmBtn, false)
	setActive(slot0_1.inactiveBtn, false)
	setActive(slot0_1.completedteBtn, slot0_1:isFinished(slot1_1))

	slot0_1.contextData.transformId = slot1_1
end

slot0_0.updateProgress = function(slot0_1, slot1_1)
	local slot2, slot3, slot6, slot7, slot8, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot20, slot22, slot4_1, slot5_1, slot9_1, slot10_1
	slot2 = slot0_1:getTransformLevel(slot1_1) + 1
	slot0_1.curtransformId = slot1_1
	slot3 = pg.transform_data_template[slot1_1]
	slot0_1.infoName.text = slot3.name
	slot4_1, slot5_1 = slot0_1:canRemould(slot1_1)
	slot6 = slot3.effect[slot2]
	slot6 = slot6 or {}

	setActive(slot0_1.shipTF, false)
	setText(slot0_1.skillDesc, "")

	slot7 = nil
	slot7 = (not slot3.use_item[slot2] or Clone(slot3.use_item[slot2])) and {}

	if slot3.use_gold > 0 then
		table.insert(slot7, {
			id2ItemId(PlayerConst.ResGold),
			slot3.use_gold
		})
	end

	setActive(slot0_1.shipTF, slot3.use_ship ~= 0)

	if slot3.use_ship ~= 0 then
		slot8 = slot0_1.contextData.materialShipIds
		slot9_1 = slot8 and table.getCount(slot8) ~= 0

		setActive(slot0_1.shipTF:Find("IconTpl"), slot9_1)
		setActive(slot0_1.shipTF:Find("addTF"), not slot9_1)

		if slot9_1 then
			slot11 = slot0_1.shipTF:Find("IconTpl")

			updateDrop(slot11, {
				id = getProxy(BayProxy):getShipById(slot8[1]).configId,
				type = DROP_TYPE_SHIP
			})
		end

		onButton(slot0_1, slot0_1.shipTF, function ()
			if slot4_1 then
				slot0_1:emit(ShipRemouldMediator.ON_SELECTE_SHIP, slot0_1.shipVO)
			else
				pg.TipsMgr.GetInstance():ShowTips(slot5_1)
			end
		end, SFX_PANEL)
	else
		slot0_1.contextData.materialShipIds = nil
	end

	setActive(slot0_1.skillDesc.parent, slot3.skill_id ~= 0)

	if slot3.skill_id ~= 0 then
		setText(slot0_1.skillDesc, i18n("ship_remould_material_unlock_skill", pg.skill_data_template[slot3.skill_id].name))
	end

	slot8 = slot0_1.itemContainer.childCount

	for slot12 = slot8, #slot7 - 1 do
		cloneTplTo(slot0_1.itemTF, slot0_1.itemContainer)
	end

	slot8 = slot0_1.itemContainer.childCount

	for slot12 = 1, slot8 do
		slot13 = slot0_1.itemContainer:GetChild(slot12 - 1)

		setActive(slot13, slot12 <= #slot7)

		if slot12 <= #slot7 then
			local slot14_1
			slot14_1 = slot7[slot12]
			slot15 = ""

			if slot14_1[1] == id2ItemId(PlayerConst.ResGold) then
				slot16 = slot14_1[2] <= slot0_1.playerVO.gold
				slot15 = setColorStr(slot14_1[2], slot16 and COLOR_WHITE or COLOR_RED)

				if slot16 then
					RemoveComponent(slot13, typeof(Button))
				else
					onButton(slot0_1, slot13, function ()
						ItemTipPanel.ShowGoldBuyTip(slot14_1[2])
					end)

					slot13:GetComponent(typeof(Button)).targetGraphic = slot13:Find("IconTpl/icon_bg/icon"):GetComponent(typeof(Image))
				end
			else
				slot16 = slot14_1[2] <= slot0_1:getItemCount(slot14_1[1])
				slot15 = setColorStr(slot0_1:getItemCount(slot14_1[1]), slot16 and COLOR_WHITE or COLOR_RED) .. "/" .. slot14_1[2]

				if slot16 or not ItemTipPanel.CanShowTip(slot14_1[1]) then
					RemoveComponent(slot13, typeof(Button))
				else
					onButton(slot0_1, slot13, function ()
						ItemTipPanel.ShowItemTipbyID(slot14_1[1])
					end)

					slot13:GetComponent(typeof(Button)).targetGraphic = slot13:Find("IconTpl/icon_bg/icon"):GetComponent(typeof(Image))
				end
			end

			slot17 = slot13:Find("IconTpl")

			updateDrop(slot17, {
				id = slot14_1[1],
				type = DROP_TYPE_ITEM,
				count = slot15
			})
		end
	end

	removeAllChildren(slot0_1.attrContainer)

	slot9_1, slot10_1 = nil

	_.each(slot3.ship_id, function (slot0)
		if slot0[1] == slot0_1.shipVO.configId then
			slot9_1 = slot0[2]
		end

		if pg.ship_data_template[slot0[1]].group_type == slot0_1.shipVO.groupId then
			slot10_1 = pg.ship_data_statistics[slot0[2]].type
		end
	end)

	if slot10_1 then
		slot11 = cloneTplTo(slot0_1.attrTpl, slot0_1.attrContainer)

		setText(slot11:Find("name"), i18n("common_ship_type"))
		setText(slot11:Find("pre_value"), ShipType.Type2Name(slot0_1.shipVO:getShipType()))
		setText(slot11:Find("value"), ShipType.Type2Name(slot10_1))
		setActive(slot11:Find("addtion"), false)

		slot12 = slot11:Find("quest")

		if slot9_1 then
			setActive(slot12, true)

			slot14 = slot0_1

			onButton(slot14, slot11, function ()
				slot0_1:showToolTip(slot1_1)
			end)
		else
			slot14 = slot12

			setActive(slot14, false)
		end
	else
		for slot15, slot16 in pairs(slot0_1.shipVO:getShipProperties()) do
			if slot6[slot15] then
				slot20 = cloneTplTo(slot0_1.attrTpl, slot0_1.attrContainer)

				slot0_1:updateAttrTF(slot20, {
					attrName = AttributeType.Type2Name(slot15),
					value = math.floor(slot16),
					addition = slot6[slot15]
				})
			end
		end

		slot12 = pg.ship_data_template[slot0_1.shipVO.configId]

		for slot16 = 1, 3 do
			if slot6["equipment_proficiency_" .. slot16] then
				slot22 = cloneTplTo(slot0_1.attrTpl, slot0_1.attrContainer)

				slot0_1:updateAttrTF(slot22, {
					attrName = EquipType.LabelToName(EquipType.Types2Title(slot16, slot0_1.shipVO.configId)) .. i18n("common_proficiency"),
					value = slot0_1.shipVO:getEquipProficiencyByPos(slot16) * 100,
					addition = slot6["equipment_proficiency_" .. slot16] * 100
				}, true)
			end
		end
	end

	slot11 = slot0_1:isEnoughResource(slot1_1)

	setActive(slot0_1.confirmBtn, slot4_1 and slot11)
	setActive(slot0_1.inactiveBtn, not slot4_1 or not slot11)
	setActive(slot0_1.completedteBtn, false)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6
		slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1.shipVO)

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot2, slot3 = slot0_1:canRemould(slot1_1)

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(slot3)

			return
		end

		slot4, slot5 = slot0_1:isEnoughResource(slot1_1)

		if not slot4 then
			pg.TipsMgr.GetInstance():ShowTips(slot5)

			return
		end

		if slot9_1 then
			slot6 = pg.MsgboxMgr.GetInstance()

			slot6:ShowMsgBox({
				modal = true,
				content = i18n("ship_remould_warning_" .. slot9_1, slot0_1.shipVO:getName()),
				onYes = function ()
					slot0_1:emit(ShipRemouldMediator.REMOULD_SHIP, slot0_1.shipVO.id, slot1_1)
				end
			})
			slot6.contentText:AddListener(function (slot0, slot1)
				if slot0 == "clickDetail" then
					slot0_1:showToolTip(slot1_1)
				end
			end)
		else
			slot0_1:emit(ShipRemouldMediator.REMOULD_SHIP, slot0_1.shipVO.id, slot1_1)
		end
	end, SFX_CONFIRM)

	slot0_1.contextData.transformId = slot1_1
end

slot0_0.isUnlock = function(slot0, slot1)
	if not slot0:isUnLockPrev(slot1) then
		return false
	end

	if slot0.shipVO.level < slot0:getLevelById(slot1) then
		return false
	end

	if not slot0:isReachStar(slot1) then
		return false
	end

	return true
end

slot0_0.isFinished = function(slot0, slot1)
	if pg.transform_data_template[slot1].max_level == slot0:getTransformLevel(slot1) then
		return true
	end

	return false
end

slot0_0.isReachStar = function(slot0, slot1)
	return pg.transform_data_template[slot1].star_limit <= slot0.shipVO:getStar()
end

slot0_0.canRemould = function(slot0, slot1)
	local slot2, slot4
	if not slot0:isUnLockPrev(slot1) then
		return false, i18n("ship_remould_prev_lock"), {
			1
		}
	end

	slot2 = pg.transform_data_template[slot1]

	if slot0.shipVO.level < slot0:getLevelById(slot1) then
		slot4 = i18n("ship_remould_need_level", slot2.level_limit)

		return false, slot4, {
			2,
			slot2.level_limit
		}
	end

	if not slot0:isReachStar(slot1) then
		slot4 = i18n("ship_remould_need_star", slot2.star_limit)

		return false, slot4, {
			3,
			slot2.star_limit
		}
	end

	if slot0:isFinished(slot1) then
		return false, i18n("ship_remould_finished"), {
			4
		}
	end

	return true
end

slot0_0.isUnLockPrev = function(slot0, slot1)
	for slot6, slot7 in pairs(pg.transform_data_template[slot1].condition_id) do
		slot8 = pg.transform_data_template[slot7]

		if not slot0.shipVO.transforms[slot7] or slot0.shipVO.transforms[slot7].level ~= slot8.max_level then
			return false
		end
	end

	return true
end

slot0_0.isEnoughResource = function(slot0, slot1)
	local slot2
	slot2 = pg.transform_data_template[slot1]
	slot4 = ipairs
	slot5 = slot2.use_item[slot0:getTransformLevel(slot1) + 1] or {}

	for slot7, slot8 in slot4(slot5) do
		if not slot0.itemsVO[slot8[1]] or slot0.itemsVO[slot8[1]].count < slot8[2] then
			return false, i18n("ship_remould_no_item")
		end
	end

	if slot0.playerVO.gold < slot2.use_gold then
		return false, i18n("ship_remould_no_gold")
	end

	if slot2.use_ship ~= 0 and (not slot0.contextData.materialShipIds or #slot0.contextData.materialShipIds ~= slot2.use_ship) then
		return false, i18n("ship_remould_no_material")
	end

	return true
end

slot0_0.updateAttrTF = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3 and "%" or ""

	setText(slot1:Find("name"), slot2.attrName)
	setText(slot1:Find("pre_value"), slot2.value .. slot4)
	setText(slot1:Find("value"), slot2.addition + slot2.value .. slot4)
	setText(slot1:Find("addtion"), (slot2.addition > 0 and "+" .. slot2.addition or slot2.addition) .. slot4)
end

slot0_0.updateAttrTF_D = function(slot0, slot1, slot2, slot3)
	setText(slot1:Find("name"), slot2.attrName)
	setText(slot1:Find("value"), (slot2.addition > 0 and "+" .. slot2.addition or slot2.addition) .. (slot3 and "%" or ""))
end

slot0_0.showToolTip = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot14
	if not slot0_1.shipVO then
		return
	end

	slot2 = pg.transform_data_template[slot1]
	slot3 = slot0_1:isFinished(slot1)

	setActive(findTF(slot0_1.tooltip, "window/scrollview/list/attrs"), not slot3)

	if not slot3 then
		local slot4_1, slot5_1
		slot4_1 = Clone(slot0_1.shipVO)

		_.each(slot2.ship_id, function (slot0)
			if slot0[1] == slot0_1.shipVO.configId then
				slot4_1.configId = slot0[2]
			end
		end)

		slot4_1.transforms[slot1] = {
			level = 1,
			id = slot1
		}
		slot5_1 = {}

		table.insert(slot5_1, {
			name = i18n("common_ship_type"),
			from = ShipType.Type2Name(slot0_1.shipVO:getShipType()),
			to = ShipType.Type2Name(slot4_1:getShipType())
		})
		table.insert(slot5_1, {
			name = i18n("attribute_armor_type"),
			from = slot0_1.shipVO:getShipArmorName(),
			to = slot4_1:getShipArmorName()
		})

		slot7 = slot0_1.shipVO:getShipProperties()
		slot8 = slot4_1:getShipProperties()

		for slot12, slot13 in ipairs({
			AttributeType.Durability,
			AttributeType.Cannon,
			AttributeType.Torpedo,
			AttributeType.AntiAircraft,
			AttributeType.Air,
			AttributeType.Reload,
			AttributeType.Hit,
			AttributeType.Expend,
			AttributeType.Dodge,
			AttributeType.AntiSub
		}) do
			slot14 = {}

			if slot13 == AttributeType.Expend then
				slot14.name = AttributeType.Type2Name(slot13)
				slot14.from = slot0_1.shipVO:getBattleTotalExpend()
				slot14.to = slot4_1:getBattleTotalExpend()
			else
				slot14.name = AttributeType.Type2Name(slot13)
				slot14.from = math.floor(slot7[slot13])
				slot14.to = math.floor(slot8[slot13])
			end

			slot14.add = slot14.to - slot14.from

			table.insert(slot5_1, slot14)
		end

		slot9 = UIItemList.New(findTF(slot0_1.tooltip, "window/scrollview/list/attrs"), findTF(slot0_1.tooltip, "window/scrollview/list/attrs/attr"))

		slot9:make(function (slot0, slot1, slot2)
			local slot3, slot4, slot5
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot5_1[slot1 + 1]

				setText(slot2:Find("name"), slot3.name)
				setText(slot2:Find("pre_value"), slot3.from)

				slot4 = slot2:Find("addtion")
				slot5 = "#92fc63"

				if slot3.add and slot3.from ~= slot3.to then
					setActive(slot4, true)

					if slot3.to < slot3.from then
						slot5 = "#FF3333"
					end

					setText(slot4, string.format("<color=%s>[%s%s]</color>", slot5, slot3.from < slot3.to and "+" or "", slot3.add))
					setText(slot2:Find("value"), string.format("<color=%s>%s</color>", slot5, slot3.to))
				else
					setActive(slot4, false)
					setText(slot2:Find("value"), string.format("<color=%s>%s</color>", slot5, slot3.to))
				end
			end
		end)
		slot9:align(#slot5_1)
	end

	setText(findTF(slot0_1.tooltip, "window/scrollview/list/content/"), slot2.descrip)
	onButton(slot0_1, findTF(slot0_1.tooltip, "window/top/btnBack"), function ()
		slot0_1:closeTip()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.tooltip, function ()
		slot0_1:closeTip()
	end, SFX_CANCEL)
	setActive(slot0_1.tooltip, true)
	slot0_1:OverlayPanel(slot0_1.tooltip)
end

slot0_0.closeTip = function(slot0)
	setActive(slot0.tooltip, false)
	slot0:UnOverlayPanel(slot0.tooltip, slot0._tf)
end

slot0_0.willExit = function(slot0)
	if slot0.helpBtn then
		setActive(slot0.helpBtn, true)
	end

	slot0:UnOverlayPanel(slot0.tooltip, slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.tooltip) then
		slot0:closeTip()

		return
	end

	slot0:emit(BaseUI.ON_BACK_PRESSED, true)
end

return slot0_0
