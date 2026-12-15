local slot0_0
slot0_0 = class("IslandAddShipStatusHelper")

slot0_0.CheckAddStatus = function(slot0_1, slot1_1, slot2, slot3)
	local slot4_1
	slot4_1 = pg.island_buff_template[slot2]

	assert(slot4_1, slot2)

	slot0_0.tipList = {}

	seriesAsync({
		function (slot0)
			slot0_0.CheckType(slot0_1, slot1_1, slot4_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_0.CheckSpecific(slot0_1, slot1_1, slot4_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_0.CheckLevelInSameGroup(slot0_1, slot1_1, slot4_1, slot0)
		end,
		function (slot0)
			slot0_0.tipList = {}

			slot0()
		end
	}, slot3)
end

slot0_0.IsTip = function(slot0)
	return table.contains(slot0_0.tipList, slot0)
end

slot0_0.CheckType = function(slot0, slot1, slot2, slot3)
	local slot6, slot4_1
	slot4_1 = slot2.type_duel
	slot6 = _.detect(slot1:GetVaildStatus(), function (slot0)
		return table.contains(slot4_1, slot0:GetGroup())
	end)

	if slot6 and not slot0_0.IsTip(slot6.id) then
		slot0:ShowMsgBox({
			content = i18n("island_ship_buff_cover"),
			type = IslandMsgBox.TYPE_SHIP_STATUS_MSG,
			buff = slot6,
			onYes = slot3
		})
		table.insert(slot0_0.tipList, slot6.id)
	else
		slot3()
	end
end

slot0_0.CheckSpecific = function(slot0, slot1, slot2, slot3)
	local slot6, slot4_1
	slot4_1 = slot2.buff_duel
	slot6 = _.detect(slot1:GetVaildStatus(), function (slot0)
		return table.contains(slot4_1, slot0.id)
	end)

	if slot6 and not slot0_0.IsTip(slot6.id) then
		slot0:ShowMsgBox({
			content = i18n("island_ship_buff_cover_1"),
			type = IslandMsgBox.TYPE_SHIP_STATUS_MSG,
			buff = slot6,
			onYes = slot3
		})
		table.insert(slot0_0.tipList, slot6.id)
	else
		slot3()
	end
end

slot0_0.CheckLevelInSameGroup = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot5
	slot4 = slot1:GetVaildStatusByGroup(slot2_1.buff_group)
	slot5 = _.detect(slot4, function (slot0)
		return slot2_1.buff_level < slot0:GetLevel()
	end)

	if slot5 and not slot0_0.IsTip(slot5.id) then
		slot0:ShowMsgBox({
			content = i18n("island_ship_buff_cover_2"),
			type = IslandMsgBox.TYPE_SHIP_STATUS_MSG,
			buff = slot5,
			onYes = slot3
		})
	elseif #slot4 > 0 and _.all(slot4, function (slot0)
		return slot0:GetLevel() < slot2_1.buff_level
	end) and not slot0_0.IsTip(slot4[1].id) then
		slot0:ShowMsgBox({
			content = i18n("island_ship_buff_cover_3"),
			type = IslandMsgBox.TYPE_SHIP_STATUS_MSG,
			buff = slot4[1],
			onYes = slot3
		})
	else
		slot3()
	end
end

return slot0_0
