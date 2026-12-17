local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = class("Live2dConst")
slot0_0.l2d_bound_open = false
slot0_0.l2d_arm_32 = false
slot0_0.PAINTING_BGM_VOLUME = "painting_bgm_volume"
slot1_0 = {}

slot2_0 = function(slot0)
	if slot0 == 0 or slot0 ~= slot0 or slot0 == math.huge or slot0 == -math.huge then
		return slot0
	end

	slot1, slot2 = math.frexp(slot0)

	return math.ldexp(math.floor(slot1 * 16777216 + 0.5) / 16777216, slot2)
end

slot3_0 = function(slot0)
	return slot0 >= 0 and math.floor(slot0) or math.ceil(slot0)
end

slot4_0 = function(slot0)
	local slot1
	slot1 = slot1_0[slot0]

	if slot1 == nil then
		slot1 = PlayerPrefs.GetFloat(slot0)
		slot1_0[slot0] = slot1
	end

	return slot1
end

slot5_0 = function(slot0)
	local slot1
	slot1 = slot1_0[slot0]

	if slot1 == nil then
		slot1 = PlayerPrefs.GetInt(slot0)
		slot1_0[slot0] = slot1
	end

	return slot1
end

slot6_0 = function(slot0, slot1)
	PlayerPrefs.SetFloat(slot0, slot1)

	slot1_0[slot0] = slot2_0(slot1)
end

slot7_0 = function(slot0, slot1)
	PlayerPrefs.SetInt(slot0, slot1)

	slot1_0[slot0] = slot3_0(slot1)
end

slot0_0.ClearPrefsCache = function()
	slot1_0 = {}
end

slot0_0.SaveL2dIdle = function(slot0, slot1, slot2)
	slot7_0(slot0_0.GetL2dIdleSaveName(slot0, slot1), slot2)
end

slot0_0.SaveL2dAction = function(slot0, slot1, slot2)
	slot7_0(slot0_0.GetL2dActionSaveName(slot0, slot1), slot2)
end

slot0_0.GetL2dIdleSaveName = function(slot0, slot1)
	return "l2d_" .. tostring(slot0) .. "_" .. tostring(slot1) .. "_idle_index"
end

slot0_0.GetL2dActionSaveName = function(slot0, slot1)
	return "l2d_" .. tostring(slot0) .. "_" .. tostring(slot1) .. "_action_id"
end

slot0_0.GetL2dSaveData = function(slot0, slot1)
	return slot5_0(slot0_0.GetL2dIdleSaveName(slot0, slot1)), slot5_0(slot0_0.GetL2dActionSaveName(slot0, slot1))
end

slot0_0.SaveDragData = function(slot0, slot1, slot2, slot3)
	slot6_0(slot0_0.GetDragSaveName(slot0, slot1, slot2), slot3)
end

slot0_0.GetDragData = function(slot0, slot1, slot2)
	return slot4_0(slot0_0.GetDragSaveName(slot0, slot1, slot2))
end

slot0_0.GetDragSaveName = function(slot0, slot1, slot2)
	return "l2d_drag_" .. tostring(slot0) .. "_" .. tostring(slot1) .. "_" .. tostring(slot2) .. "_target"
end

slot0_0.SetDragActionIndex = function(slot0, slot1, slot2, slot3)
	slot7_0(slot0_0.GetDragActionIndexName(slot0, slot1, slot2), slot3)
end

slot0_0.GetDragActionIndex = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot5_0(slot0_0.GetDragActionIndexName(slot0, slot1, slot2))

	if not slot4 or slot4 <= 0 then
		slot4 = 1
	end

	return slot4
end

slot0_0.GetDragActionIndexName = function(slot0, slot1, slot2)
	return "l2d_drag_" .. tostring(slot0) .. "_" .. tostring(slot1) .. "_" .. tostring(slot2) .. "_action_index"
end

slot0_0.RELATION_DRAG_X = "drag_x"
slot0_0.RELATION_DRAG_Y = "drag_y"
slot0_0.RELATION_DRAG_NAME_LIST = {
	slot0_0.RELATION_DRAG_X,
	slot0_0.RELATION_DRAG_Y
}

slot0_0.SetRelationData = function(slot0, slot1, slot2, slot3)
	local slot4, slot8, slot9
	slot8 = slot2
	slot4 = string.gsub(string.gsub(string.gsub(slot0_0.GetRelationName(), "%$1", slot0), "%$2", slot1), "%$3", slot8)

	for slot8 = 1, #slot0_0.RELATION_DRAG_NAME_LIST do
		slot9 = slot0_0.RELATION_DRAG_NAME_LIST[slot8]

		slot6_0(slot4 .. slot9, slot3[slot9])
	end
end

slot0_0.GetRelationData = function(slot0, slot1, slot2)
	local slot3, slot4, slot9
	slot3 = string.gsub(string.gsub(string.gsub(slot0_0.GetRelationName(), "%$1", slot0), "%$2", slot1), "%$3", slot2)
	slot4 = {}

	for slot8 = 1, #slot0_0.RELATION_DRAG_NAME_LIST do
		slot9 = slot0_0.RELATION_DRAG_NAME_LIST[slot8]
		slot4[slot9] = slot4_0(slot3 .. slot9)
	end

	return slot4
end

slot0_0.GetRelationName = function(slot0, slot1, slot2)
	return "l2d_relation_$1_$2_$3_"
end

slot0_0.ClearLive2dSave = function(slot0, slot1)
	local slot2, slot6, slot8, slot10, slot14
	if not slot0 or not slot1 then
		warning("skinId 或 shipId 不能为空")

		return
	end

	if not pg.ship_skin_template[slot0] then
		warning("找不到skinId" .. tostring(slot0) .. " 清理失败")

		return
	end

	if ChangeSkinLink.L2D_PARAMETER_DIC[slot1] then
		ChangeSkinLink.L2D_PARAMETER_DIC[slot1] = {}
	end

	slot2 = pg.ship_skin_template[slot0].ship_l2d_id

	if slot2 and #slot2 > 0 then
		Live2dConst.SaveL2dIdle(slot0, slot1, 0)

		slot6 = 0

		Live2dConst.SaveL2dAction(slot0, slot1, slot6)

		for slot6, slot7 in ipairs(slot2) do
			slot8 = pg.ship_l2d[slot7]

			if slot8 then
				Live2dConst.SaveDragData(slot7, slot0, slot1, slot8.start_value or 0)
				Live2dConst.SetDragActionIndex(slot7, slot0, slot1, 1)

				if slot8.relation_parameter and slot8.relation_parameter.list then
					slot14 = slot1
					slot10 = string.gsub(string.gsub(string.gsub(slot0_0.GetRelationName(), "%$1", slot7), "%$2", slot0), "%$3", slot14)

					for slot14 = 1, #slot0_0.RELATION_DRAG_NAME_LIST do
						slot6_0(slot10 .. slot0_0.RELATION_DRAG_NAME_LIST[slot14], 0)
					end
				end
			else
				warning(tostring(slot7) .. "不存在，不清理该dragid")
			end
		end
	end

	pg.TipsMgr.GetInstance():ShowTips(i18n("live2d_reset_desc"))
end

slot0_0.GetLive2DArm32MatchAble = function()
	if slot0_0.l2d_arm_32 then
		return true
	end

	if PermissionHelper.IsAndroid() then
		if System.IO.Directory.Exists(Application.dataPath:gsub("/base%.apk/assets$", ""):gsub("/assets$", ""):gsub("/[^/]+$", "/lib/") .. "arm") then
			return true
		else
			return false
		end
	else
		return false
	end
end

slot0_0.ShowLive2DArm32Tips = function()
	pg.TipsMgr.GetInstance():ShowTips(i18n("l2d_32xbanned_warning"))
end

slot0_0.l2d_dirty_data = {}

slot0_0.SetLive2dDirty = function(slot0, slot1)
	slot0_0.l2d_dirty_data[slot0 .. "_" .. slot1] = true
end

slot0_0.GetLive2dDirty = function(slot0, slot1, slot2)
	if slot0_0.l2d_dirty_data[slot0 .. "_" .. slot1] then
		if slot2 then
			slot0_0.l2d_dirty_data[slot0 .. "_" .. slot1] = false
		end

		return true
	end

	return false
end

slot0_0.SaveL2dBgmVolume = function(slot0, slot1)
	local slot3
	if slot0 and slot1 then
		if slot1 > 1 then
			slot1 = 1
		elseif slot1 < 0 then
			slot1 = 0
		end

		slot3 = ShipSkin.IsChangeSkin(slot0) and ShipSkin.GetChangeSkinNextId(slot0)
		slot3 = slot3 or nil

		if slot3 then
			slot6_0(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. slot3, slot1)
		end

		slot6_0(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. slot0, slot1)
	end
end

slot0_0.GetPaintingBgmVolume = function(slot0)
	local slot1, slot2
	slot1 = 1
	slot2 = slot4_0(Live2dConst.PAINTING_BGM_VOLUME .. "_" .. slot0)

	if slot2 ~= nil then
		slot1 = slot2
	end

	if slot1 > 1 then
		slot1 = 1
	elseif slot1 < 0 then
		slot1 = 0
	end

	return slot1
end

return slot0_0
