local slot17, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0
slot0_0 = class("IslandInteractionUntil")
slot0_0.TYPE_STORY = 1
slot0_0.TYPE_BUBBLE = 2
slot0_0.TYPE_ACTION = 3
slot0_0.TYPE_AGORA = 4
slot0_0.TYPE_AGORA_CANCEL = 5
slot0_0.TYPE_OPEN_PAGE = 6
slot0_0.TYPE_TRANSFER = 7
slot0_0.TYPE_BT_VALUE = 8
slot0_0.TYPE_ITEM_INTERACT = 9
slot0_0.TYPE_ITEM_INTERACT_CANCEL = 10
slot0_0.TYPE_ACCEPT_TASK = 11
slot0_0.TYPE_SUBMIT_TASK = 12
slot0_0.TYPE_SIGNIN = 13
slot0_0.TYPE_SELECT_GIFT = 14
slot0_0.TYPE_NOTHING = 15
slot0_0.TYPE_DECORATION = 18
slot0_0.TYPE_EXTEND_AGORA = 19
slot0_0.TYPE_ECHANGE_AGORA_BASE = 20
slot0_0.TYPE_PERFORMANCE = 21
slot0_0.TYPE_NEXT_INTERACTION = 22
slot0_0.TYPE_FOLLOW_PLAYER = 23
slot0_0.TYPE_SP_TRANSFER = 24
slot0_0.TYPE_AGORA_FOLLOW_SHIP = 25
slot0_0.SIGNIN_TIME_ID = 4002

slot0_0.GetInteractionOptions = function(slot0_1, slot1, slot2_1)
	return _(pg.island_interaction.get_id_list_by_groupId[slot1] or {}):chain():map(function (slot0)
		return pg.island_interaction[slot0]
	end):select(function (slot0)
		if slot0.only_self == 0 and slot0_1.id ~= getProxy(IslandProxy):GetIsland().id then
			return false
		end

		return _.all(slot0.show_condition, function (slot0)
			return IslandInteractionConditionUntil.Check(slot0_1, slot0, slot2_1)
		end)
	end):value()
end

slot1_0 = function(slot0, slot1_1, slot2_1)
	local slot4
	slot4 = require("nodecanvas.Task.NcPlayStory").New(nil, {})

	slot4:DoAction(slot0, true, function ()
		slot0_0.AddInteractionTaskProgress(slot1_1, slot2_1)
	end)
end

slot2_0 = function(slot0, slot1_1, slot2_1)
	local slot4
	slot4 = require("nodecanvas.Task.NcPlayChatBubble").New(nil, {})

	slot4:DoAction(slot0, function ()
		slot0_0.AddInteractionTaskProgress(slot1_1, slot2_1)
	end)
end

slot3_0 = function(slot0, slot1, slot2)
	local slot3, slot4
	if not slot0 or slot0 == 0 then
		slot3 = slot2.view.player

		if not slot3 then
			slot3 = slot2.view:GetUnitModule(slot0)
		end
	end

	if not slot3 then
		return
	end

	if slot3._tf.childCount <= 0 then
		return
	end

	slot4 = slot3._tf:GetChild(0):GetComponent(typeof(Animator))

	if not slot4 then
		return
	end

	slot5 = Animator.StringToHash(slot1)

	for slot9 = 1, slot4.layerCount do
		slot4:CrossFadeInFixedTime(slot5, 0.2, slot9 - 1)
	end
end

slot4_0 = function(slot0, slot1, slot2)
	slot1:Op("AgoraVirtualInterAction", slot0, slot1.view.player.id, tonumber(slot2))
end

slot5_0 = function(slot0, slot1)
	slot1:Op("AgoraVirtualShipInterAction", slot0, slot1.view.player.id)
end

slot6_0 = function(slot0, slot1)
	slot1:Op("AgoraVirtualInterActionEnd", slot0, slot1.view.player.id)
end

slot7_0 = function(slot0, slot1)
	if not getProxy(SettingsProxy):ShouldTipIslandRestEvet() then
		return false
	end

	return slot0:GetManageAgency():GetRestaurant(slot1):GetEventInfo() ~= 0
end

slot8_0 = function(slot0, slot1_1, slot2)
	local slot5, slot6, slot8, slot3_1, slot4_1
	slot3_1 = Clone(slot0)
	slot4_1 = slot3_1[1]

	table.remove(slot3_1, 1)
	table.insert(slot3_1, slot2)

	slot5 = slot1_1:GetView()
	slot6 = slot5:GetIsland()

	if slot4_1 == "IslandRestaurantPage" and slot7_0(slot6, unpack(slot3_1)) then
		slot8 = slot6:GetManageAgency():GetRestaurant(unpack(slot3_1))

		slot5:ShowMsgbox({
			blur = true,
			isNew = true,
			type = IslandMsgBox.TYPE_ISLAND_POST_EVENT,
			rest = slot8,
			onHide = function ()
				slot1_1:NotifiyIsland(ISLAND_EX_EVT.OPEN_PAGE, _G[slot4_1], unpack(slot3_1))
			end
		})
	else
		slot1_1:NotifiyIsland(ISLAND_EX_EVT.OPEN_PAGE, _G[slot4_1], unpack(slot3_1))
	end
end

slot9_0 = function(slot0, slot1)
	slot1:NotifiyIsland(ISLAND_EX_EVT.SWITCH_MAP, tonumber(slot0))
end

slot10_0 = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2:GetView():GetUnitModule(slot1)

	if slot3.behaviourTreeOwner then
		if tonumber(slot0[2]) then
			LuaHelper.NodeCanvasSetIntVariableValue(slot3.behaviourTreeOwner, slot0[1], slot0[2])
		else
			slot3.behaviourTreeOwner.graph.blackboard:SetVariableValue(slot0[1], slot0[2])
		end
	end
end

slot11_0 = function(slot0, slot1, slot2)
	slot1:Op("WorldObjectInterAction", slot0, slot1.view.player.id, tonumber(slot2))
end

slot12_0 = function(slot0, slot1)
	slot1:Op("WorldObjectInterActionEnd", slot0, slot1.view.player.id)
end

slot13_0 = function(slot0, slot1)
	slot1:NotifiyIsland(ISLAND_EX_EVT.TRIGGER_TASK, tonumber(slot0))
end

slot14_0 = function(slot0, slot1)
	slot1:NotifiyIsland(ISLAND_EX_EVT.SUBMIT_TASK, tonumber(slot0))
end

slot15_0 = function(slot0)
	slot0:NotifiyIsland(ISLAND_EX_EVT.EMIT, IslandMediator.SIGNIN)
end

slot16_0 = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetView()
	slot2 = slot1:GetUnitModule(slot1.selectedUnitId)

	if not slot2 then
		return
	end

	slot0:NotifiyIsland(ISLAND_EX_EVT.EMIT, IslandMediator.SELECT_GIFT, slot1:GetIsland().id, slot2.data.index)
end

slot17 = function(slot0)
	slot0:NotifiyIsland(ISLAND_EX_EVT.OPEN_PAGE)
end

slot0_0.AddInteractionTaskProgress = function(slot0, slot1)
	slot0:Op("NotifiyIsland", ISLAND_EX_EVT.ADD_TASK_PROGRESS, IslandTaskTargetType.INTERACTION, slot1)
end

slot18_0 = function(slot0_1)
	slot0_1:NotifiyIsland(ISLAND_EX_EVT.EMIT, IslandMediator.GET_THEMES, function ()
		slot0_1:Op("EnterEditMode")
	end)
end

slot19_0 = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1:GetView()
	slot2 = slot1:GetIsland()

	if not slot2:GetAgoraAgency():CanUpgrade() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_agora_max_level"))

		return
	end

	slot1:ShowMsgbox({
		type = IslandMsgBox.TYPE_AGORA_UPGRADE,
		island = slot2,
		onYes = function ()
			slot0_1:Op("Upgrade")
		end
	})
end

slot20_0 = function(slot0, slot1)
	slot0:NotifiyIsland(ISLAND_EX_EVT.PLAY_PERFORMANCE, {
		name = slot1
	})
end

slot21_0 = function(slot0, slot1)
	slot0:GetView():GetSubView(IslandInteractionView):ShowNextInteractionBtns(slot1)
end

slot22_0 = function(slot0, slot1)
	local slot3
	slot2 = pg.island_strollnpc[slot1]
	slot3 = nil

	for slot7, slot8 in ipairs(pg.island_chara_template.all) do
		if pg.island_chara_template[slot8].unit_id == slot2.unit_id then
			slot3 = slot8

			break
		end
	end

	if slot3 then
		slot0:NotifiyMeditor(IslandMediator.ADD_FOLLOWER, slot3)
	end
end

slot0_0.Response = function(slot0, slot1, slot2)
	local slot3
	slot3 = pg.island_interaction[slot2]

	if slot3.type == slot0_0.TYPE_STORY then
		slot1_0(slot3.param, slot0, slot2)
	elseif slot3.type == slot0_0.TYPE_BUBBLE then
		slot2_0(slot3.param, slot0, slot2)
	elseif slot3.type == slot0_0.TYPE_ACTION then
		slot3_0(slot3.param[1], slot3.param[2], slot0)
	elseif slot3.type == slot0_0.TYPE_AGORA then
		slot4_0(slot1, slot0, slot3.param)
	elseif slot3.type == slot0_0.TYPE_AGORA_FOLLOW_SHIP then
		slot5_0(slot1, slot0)
	elseif slot3.type == slot0_0.TYPE_AGORA_CANCEL then
		slot6_0(slot1, slot0)
	elseif slot3.type == slot0_0.TYPE_OPEN_PAGE then
		slot8_0(slot3.param, slot0, slot1)
	elseif slot3.type == slot0_0.TYPE_TRANSFER or slot3.type == slot0_0.TYPE_SP_TRANSFER then
		slot9_0(slot3.param, slot0)
	elseif slot3.type == slot0_0.TYPE_BT_VALUE then
		slot10_0(slot3.param, slot1, slot0)
	elseif slot3.type == slot0_0.TYPE_ITEM_INTERACT then
		slot11_0(slot1, slot0, slot3.param)
	elseif slot3.type == slot0_0.TYPE_ITEM_INTERACT_CANCEL then
		slot12_0(slot1, slot0)
	elseif slot3.type == slot0_0.TYPE_ACCEPT_TASK then
		slot13_0(slot3.param, slot0)
	elseif slot3.type == slot0_0.TYPE_SUBMIT_TASK then
		slot14_0(slot3.param, slot0)
	elseif slot3.type == slot0_0.TYPE_SIGNIN then
		slot15_0(slot0)
	elseif slot3.type == slot0_0.TYPE_SELECT_GIFT then
		slot16_0(slot0)
	elseif slot3.type == slot0_0.TYPE_NOTHING then
		-- Nothing
	elseif slot3.type == slot0_0.TYPE_DECORATION then
		slot18_0(slot0)
	elseif slot3.type == slot0_0.TYPE_EXTEND_AGORA then
		slot19_0(slot0)
	elseif slot3.type == slot0_0.TYPE_ECHANGE_AGORA_BASE then
		-- Nothing
	elseif slot3.type == slot0_0.TYPE_PERFORMANCE then
		slot20_0(slot0, slot3.param)
	elseif slot3.type == slot0_0.TYPE_NEXT_INTERACTION then
		slot21_0(slot0, slot3.param)
	elseif slot3.type == slot0_0.TYPE_FOLLOW_PLAYER then
		slot22_0(slot0, slot1)
	else
		assert(false, "未处理类型:" .. slot3.type)
	end

	if slot3.type ~= slot0_0.TYPE_STORY and slot3.type ~= slot0_0.TYPE_BUBBLE then
		slot0_0.AddInteractionTaskProgress(slot0, slot2)
	end

	if slot3.type == slot0_0.TYPE_STORY or slot3.type == slot0_0.TYPE_BUBBLE then
		IslandBookHelper.OnNpcInteract(pg.island_world_objects[slot1].unitId)
	end
end

return slot0_0
