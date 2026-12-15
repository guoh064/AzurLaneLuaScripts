local slot7, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0
slot0_0 = class("Live2DPainting")
slot0_0.STATE_LOADING = 0
slot0_0.STATE_INITED = 1
slot0_0.STATE_DISPOSE = 2
slot1_0 = {
	"button",
	"vocal",
	"interaction",
	"bgm",
	"bgmsingle",
	"bgmvolume"
}
slot2_0 = {
	button = {
		sheet_name = "se-SkinButton"
	},
	vocal = {
		cv_voice = true,
		sheet_name = ""
	},
	interaction = {
		sheet_name = "se-SkinInteractive"
	},
	bgm = {
		loop = true,
		bgm = true,
		sheet_name = "se-skin"
	},
	bgmsingle = {
		loop = false,
		bgm = true,
		sheet_name = "se-skin"
	},
	bgmvolume = {
		change_volume = true,
		sheet_name = ""
	}
}
slot0_0.COMMON_XIAQI_RESULT = "xiaqi_result"
slot3_0 = nil
slot4_0 = 5
slot5_0 = 3
slot6_0 = 0.3
slot0_0.DRAG_TIME_ACTION = 1
slot0_0.DRAG_CLICK_ACTION = 2
slot0_0.DRAG_DOWN_ACTION = 3
slot0_0.DRAG_RELATION_XY = 4
slot0_0.DRAG_RELATION_IDLE = 5
slot0_0.DRAG_CLICK_MANY = 6
slot0_0.DRAG_LISTENER_EVENT = 7
slot0_0.DRAG_DOWN_TOUCH = 8
slot0_0.DRAG_CLICK_PARAMETER = 9
slot0_0.DRAG_ANIMATION_PLAY = 10
slot0_0.DRAG_CLICK_RANGE = 11
slot0_0.DRAG_EXTEND_ACTION_RULE = 12
slot0_0.DRAG_WITH_PARAMETER_MOVE = 13
slot0_0.DRAG_MOVE_DOWN_UP = 14
slot0_0.DRAG_GAME_XIAQI = 15
slot0_0.DRAG_GAME_XIAQI_RESULT = 16
slot0_0.ON_ACTION_PLAY = 1
slot0_0.ON_ACTION_DRAG_CLICK = 2
slot0_0.ON_ACTION_CHANGE_IDLE = 3
slot0_0.ON_ACTION_PARAMETER = 4
slot0_0.ON_ACTION_DOWN = 5
slot0_0.ON_ACTION_XY_TRIGGER = 6
slot0_0.ON_ACTION_DRAG_TRIGGER = 7
slot0_0.NOTICE_ACTION_LIST = {
	slot0_0.ON_ACTION_PLAY,
	slot0_0.ON_ACTION_DRAG_CLICK,
	slot0_0.ON_ACTION_CHANGE_IDLE,
	slot0_0.ON_ACTION_PARAMETER,
	slot0_0.ON_ACTION_DOWN,
	slot0_0.ON_ACTION_XY_TRIGGER,
	slot0_0.ON_ACTION_DRAG_TRIGGER
}
slot7 = {
	[slot0_0.ON_ACTION_PLAY] = "动作播放 1",
	[slot0_0.ON_ACTION_DRAG_CLICK] = "动作点击 2",
	[slot0_0.ON_ACTION_CHANGE_IDLE] = "改变idle 3",
	[slot0_0.ON_ACTION_PARAMETER] = "参数变化 4",
	[slot0_0.ON_ACTION_DOWN] = "按下触发 5",
	[slot0_0.ON_ACTION_XY_TRIGGER] = "xy联动触发 6",
	[slot0_0.ON_ACTION_DRAG_TRIGGER] = "拖拽到达目标值触发 7"
}
slot0_0.EVENT_ACTION_APPLY = "event action apply"
slot0_0.EVENT_ACTION_ABLE = "event action able"
slot0_0.EVENT_ADD_PARAMETER_COM = "event add parameter com "
slot0_0.EVENT_REMOVE_PARAMETER_COM = "event remove parameter com "
slot0_0.EVENT_CHANGE_IDLE_INDEX = "event change idle index"
slot0_0.EVENT_GET_PARAMETER = "event get parameter num"
slot0_0.EVENT_GET_WORLD_POSITION = "event get world position"
slot0_0.EVENT_GET_DRAG_PARAMETER = "event get drag parameter"
slot0_0.EVENT_GAME_XIAQI = "event game xiaqi"
slot0_0.relation_type_drag_x = 101
slot0_0.relation_type_drag_y = 102
slot0_0.relation_type_action_index = 103
slot0_0.relation_type_idle = 104
slot8_0 = {
	CubismParameterBlendMode.Override,
	CubismParameterBlendMode.Additive,
	CubismParameterBlendMode.Multiply
}

slot0_0.GenerateData = function(slot0)
	slot1 = {
		SetData = function (slot0, slot1)
			local slot2, slot3
			slot0.ship = slot1.ship
			slot0.parent = slot1.parent
			slot2 = slot1.offset
			slot3 = slot0:GetShipSkinConfig().live2d_offset
			slot4 = nil
			slot5 = nil
			slot5 = (not slot2 or #slot2 < 3 or (not slot2[1] or not slot2[2] or not slot2[3] or {
				slot2[1],
				slot2[2],
				slot2[3]
			}) and slot0:GetShipSkinConfig().live2d_offset) and slot0:GetShipSkinConfig().live2d_offset
			slot6 = nil
			slot6 = (not slot1.position or slot1.position) and Vector3(0, 0, 0)
			slot0.scale = (not slot2 or #slot2 < 4 or Vector3(slot2[4], slot2[4], slot2[4])) and (not slot3 or #slot3 < 4 or Vector3(slot3[4], slot3[4], slot3[4])) and Vector3(52, 52, 52)
			slot0.gyro = slot0:GetShipSkinConfig().gyro or 0
			slot0.shipL2dId = slot0:GetShipSkinConfig().ship_l2d_id
			slot0.skinId = slot0:GetShipSkinConfig().id
			slot0.shopPreView = slot1.shopPreView or false
			slot0.spineUseLive2d = false

			if slot0.skinId then
				slot0.spineUseLive2d = pg.ship_skin_template[slot0.skinId].spine_use_live2d == 1
			end

			slot0.position = slot6 + BuildVector3(slot5)
			slot0.l2dDragRate = slot0:GetShipSkinConfig().l2d_drag_rate
			slot0.loadPrefs = slot1.loadPrefs
		end,
		GetShipName = function (slot0)
			return slot0.ship:getPainting()
		end,
		GetShipSkinConfig = function (slot0)
			return slot0.ship:GetSkinConfig()
		end,
		isEmpty = function (slot0)
			return slot0.ship == nil
		end,
		Clear = function (slot0)
			slot0.ship = nil
			slot0.parent = nil
			slot0.scale = nil
			slot0.position = nil
		end
	}

	slot1:SetData(slot0)

	return slot1
end

slot9_0 = function(slot0)
	local slot2, slot3
	slot1 = slot0.live2dData:GetShipSkinConfig()
	slot2 = slot1.lip_sync_gain
	slot3 = slot1.lip_smoothing

	if slot2 and slot2 ~= 0 then
		slot0._go:GetComponent("CubismCriSrcMouthInput").Gain = slot2
	end

	if slot3 and slot3 ~= 0 then
		slot0._go:GetComponent("CubismCriSrcMouthInput").Smoothing = slot3
	end
end

slot10_0 = function(slot0)
	local slot1, slot2
	slot1 = slot0._mouthCtrl

	if not slot1 or IsNil(slot1) or not slot1.enabled then
		return
	end

	if not slot0._mouthDestinations then
		slot2 = slot0._mouthDestinationsProp:Get(slot1, null)

		if not slot2 then
			return
		end

		slot0._mouthDestinations = slot2:ToTable()
	end

	slot2 = slot0._mouthOpeningLateField:Get(slot1)

	if not slot2 or slot2 <= 0 then
		slot2 = slot0._mouthOpeningField:Get(slot1) or 0
	end

	if slot2 > 0 then
		slot0._mouthOverriding = true
	elseif slot0._mouthOverriding then
		slot0._mouthOverriding = false
	else
		return
	end

	for slot6, slot7 in ipairs(slot0._mouthDestinations) do
		slot7.Value = slot2
	end
end

slot11_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0._go:GetComponent("CubismMouthController")

	if not slot1 then
		return
	end

	slot2 = System.Reflection.BindingFlags
	slot3 = bit.bor(slot2.Instance, slot2.Public, slot2.NonPublic)
	slot4 = slot1:GetType()
	slot5 = tolua.getfield(slot4, "BlendMode", slot3)
	slot6 = slot5:Get(slot1)

	slot5:Destroy()

	if tostring(slot6) ~= tostring(CubismParameterBlendMode.Override) then
		return
	end

	slot0._mouthCtrl = slot1
	slot0._mouthOpeningField = tolua.getfield(slot4, "MouthOpening", slot3)
	slot0._mouthOpeningLateField = tolua.getfield(slot4, "MouthOpeningLate", slot3)
	slot0._mouthDestinationsProp = tolua.getproperty(slot4, "Destinations", slot3)
	slot0._mouthDestinations = nil
	slot0._mouthOverriding = false
	slot0._mouthLateHandle = LateUpdateBeat:CreateListener(slot10_0, slot0)

	LateUpdateBeat:AddListener(slot0._mouthLateHandle)
end

slot12_0 = function(slot0)
	if slot0._mouthLateHandle then
		LateUpdateBeat:RemoveListener(slot0._mouthLateHandle)

		slot0._mouthLateHandle = nil
	end

	if slot0._mouthOpeningField then
		slot0._mouthOpeningField:Destroy()

		slot0._mouthOpeningField = nil
	end

	if slot0._mouthOpeningLateField then
		slot0._mouthOpeningLateField:Destroy()

		slot0._mouthOpeningLateField = nil
	end

	if slot0._mouthDestinationsProp then
		slot0._mouthDestinationsProp:Destroy()

		slot0._mouthDestinationsProp = nil
	end

	slot0._mouthCtrl = nil
	slot0._mouthDestinations = nil
end

slot13_0 = function(slot0)
	local slot2
	slot2 = slot0.live2dData:GetShipSkinConfig().l2d_para_range

	if slot2 ~= nil and type(slot2) == "table" then
		for slot6, slot7 in pairs(slot2) do
			slot0.liveCom:SetParaRange(slot6, slot7)
		end
	end
end

slot14_0 = function(slot0)
	return not slot0._readlyToStop
end

slot15_0 = function(slot0, slot1)
	local slot7, slot8
	if not slot1 or slot1 == "" then
		return false
	end

	if slot1 == "idle" then
		return true
	end

	if (slot1 == "change_in" or slot1 == "change_out") and slot0.idleIndex ~= 0 then
		return false
	end

	if slot0.drags then
		for slot5, slot6 in ipairs(slot0.drags) do
			if slot6:getExtendAction() then
				slot7, slot8 = slot6:checkActionInExtendFlag(slot1)

				if slot7 then
					return false
				elseif slot8 then
					return true
				end
			end
		end
	end

	if slot0.enablePlayActions and #slot0.enablePlayActions > 0 and not table.contains(slot0.enablePlayActions, slot1) then
		print(tostring(slot1) .. "不在白名单中,不播放该动作")

		return false
	end

	if slot0.ignorePlayActions and #slot0.ignorePlayActions > 0 and table.contains(slot0.ignorePlayActions, slot1) then
		print(tostring(slot1) .. "在黑名单中，不播放该动作")

		return false
	end

	if not slot14_0(slot0) then
		return false
	end

	return true
end

slot16_0 = function(slot0, slot1, slot2)
	local slot3
	if not slot15_0(slot0, slot1) then
		return false
	end

	if slot0.updateAtom then
		slot0:AtomSouceFresh()
	end

	if slot0.animationClipNames then
		slot3 = slot0:checkActionExist(slot1)

		if (not slot3 or slot3 == false) and string.find(slot1, "main_") then
			slot1 = "main_3"
		end
	end

	if not slot0.isPlaying or slot2 then
		slot3 = slot3_0.action2Id[slot1]

		if slot3 then
			slot0.playActionName = slot1

			if HXSet.isHx() and slot0:checkActionExist(slot1 .. "_hx") then
				slot3 = slot3 + 1000
			elseif HXSet.isHx() and slot0._shopPreView and slot0:checkActionExist(slot1 .. "_shophx") then
				slot3 = slot3 + 2000
			end

			slot0.liveCom:SetAction(slot3)

			if slot1 == "idle" then
				slot0:live2dActionChange(false)
			else
				if slot0._animator.speed ~= 1 then
					slot0:resumeSpeed()
				end

				slot0:live2dActionChange(true)
			end

			return true
		else
			print(tostring(slot1) .. " action is not exist")
		end
	end

	return false
end

slot17_0 = function(slot0, slot1)
	slot0.liveCom:SetCenterPart("Drawables/TouchHead", Vector3.zero)

	slot0.liveCom.DampingTime = 0.3
end

slot18_0 = function(slot0, slot1, slot2)
	if table.contains(Live2DPainting.NOTICE_ACTION_LIST, slot1) then
		slot0:onListenerHandle(slot1, slot2)
	end
end

slot19_0 = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot17, slot4_1, slot6_1
	if slot1 == Live2DPainting.EVENT_ACTION_APPLY then
		slot3 = slot2.id
		slot4_1 = slot2.action
		slot5 = slot2.callback
		slot6_1 = slot2.finishCall
		slot7 = slot2.activeData
		slot8 = slot2.focus
		slot9 = slot2.react
		slot10 = slot7.idle_focus
		slot11 = slot14_0(slot0_1)
		slot12 = nil
		slot13 = false

		if not slot4_1 or slot4_1 == "" then
			slot13 = true
		end

		if slot11 then
			if slot9 ~= nil then
				slot17 = slot9

				slot0_1:setReactPos(tobool(slot17))
			end

			if slot10 and slot10 == 1 and (not slot4_1 or slot4_1 == "") then
				slot4_1 = "idle"

				slot0_1:changeIdleIndex(slot7.idle and slot7.idle or 0)
			end

			slot12 = slot16_0(slot0_1, slot4_1, slot8 or false)

			if slot12 then
				print("id = " .. slot3 .. " 触发成功")
				slot0_1:onListenerHandle(Live2DPainting.ON_ACTION_PLAY, {
					action = slot4_1
				})
				slot0_1:applyActiveData(slot2)
			elseif slot13 then
				print("id = " .. slot3 .. " 空触发成功")
				slot0_1:applyActiveData(slot2)
			end

			if slot10 and slot10 == 1 then
				slot0_1:live2dActionChange(false)
			elseif slot4_1 == "idle" then
				slot0_1:live2dActionChange(false)
			end
		end

		if slot5 then
			slot5(slot12)
		end
	elseif slot1 == Live2DPainting.EVENT_ACTION_ABLE then
		if slot0_1.ableFlag ~= slot2.ableFlag then
			slot0_1.ableFlag = slot2.ableFlag

			if slot2.ableFlag then
				slot0_1.tempEnable = slot0_1.enablePlayActions

				slot0_1:setEnableActions({
					"none action apply"
				})
			else
				slot0_1:setEnableActions(slot0_1.tempEnable or {})
			end
		end

		if slot2.callback then
			slot2.callback()
		end
	elseif slot1 == Live2DPainting.EVENT_ADD_PARAMETER_COM then
		slot0_1.liveCom:AddParameterValue(slot2.com, slot2.start, slot8_0[slot2.mode])
	elseif slot1 == Live2DPainting.EVENT_REMOVE_PARAMETER_COM then
		slot0_1.liveCom:removeParameterValue(slot2.com)
	elseif slot1 == Live2DPainting.EVENT_CHANGE_IDLE_INDEX then
		slot0_1:applyActiveData(slot2)
	elseif slot1 == Live2DPainting.EVENT_GET_PARAMETER then
		slot3 = 0
		slot4_1 = slot0_1.liveCom:GetCubismParameter(slot2.name)

		if slot4_1 then
			slot3 = slot4_1.Value
		end

		if slot2.callback then
			slot2.callback(slot3)
		end
	elseif slot1 == Live2DPainting.EVENT_GET_WORLD_POSITION then
		slot3 = slot0_1._tf:TransformPoint(Vector3(slot2.pos[1], slot2.pos[2], slot2.pos[3]))

		if slot2.callback then
			slot2.callback(slot3)
		end
	elseif slot1 == Live2DPainting.EVENT_GET_DRAG_PARAMETER then
		slot3 = 0

		for slot7, slot8 in ipairs(slot0_1.drags) do
			if slot8.parameterName == slot2.name then
				slot3 = slot8.parameterValue
			end
		end

		if slot2.callback then
			slot2.callback(slot3)
		end
	elseif slot1 == Live2DPainting.EVENT_GAME_XIAQI then
		if slot0_1.xiaqiLimitTime and Time.realtimeSinceStartup - slot0_1.xiaqiLimitTime <= 1 then
			return
		end

		slot0_1.xiaqiLimitTime = Time.realtimeSinceStartup

		if Live2DExtend.CheckXiaQiFirst(slot0_1) and slot2.parameter_value == 0 and slot2.callback then
			slot2.callback({
				target = 1
			})
		end

		slot3, slot4_1 = Live2DExtend.CheckXiaQiFinish(slot0_1)

		if slot3 then
			onDelayTick(function ()
				slot0_1:setDragCommonData(slot0_0.COMMON_XIAQI_RESULT, slot4_1)
			end, 0.5)

			return
		end

		if Live2DExtend.CheckXiaQiLast(slot0_1) then
			slot5 = Live2DExtend.GetXiaQiLastDrag(slot0_1)

			if slot5 then
				slot5:setTargetValueDelay(-1, 0.2)
			end
		end

		slot5, slot6_1 = Live2DExtend.CheckXiaQiFinish(slot0_1)

		if slot5 then
			onDelayTick(function ()
				slot0_1:setDragCommonData(slot0_0.COMMON_XIAQI_RESULT, slot6_1)
			end, 0.5)

			return
		end
	end
end

slot0_0.setDragCommonData = function(slot0, slot1, slot2)
	slot0.dragCommonData[slot1] = slot2
end

slot20_0 = function(slot0, slot1)
	local slot2, slot12, slot14
	if not slot0._l2dCharEnable then
		return
	end

	if slot0._readlyToStop and not slot1 then
		return
	end

	slot0._listenerParametersValue = {}

	if slot0._listenerStepIndex and slot0._listenerStepIndex == 0 then
		slot0._listenerStepIndex = 3

		for slot5, slot6 in ipairs(slot0._listenerParameters) do
			slot0._listenerParametersValue[slot6.name] = slot6.Value
		end
	else
		slot0._listenerStepIndex = slot0._listenerStepIndex - 1
	end

	slot2 = false
	slot4 = slot0._animator:GetCurrentAnimatorStateInfo(0)
	slot5 = {
		reactPos = slot0.liveCom.reactPos,
		normalTime = slot4.normalizedTime,
		stateInfo = slot4
	}

	for slot9 = 1, #slot0.drags do
		slot0.drags[slot9]:stepParameter(slot5)

		slot11 = slot0.drags[slot9]:getActive()

		if (slot0.drags[slot9]:getParameToTargetFlag() or slot11) and slot0.drags[slot9]:getIgnoreReact() then
			slot2 = true
		elseif slot0.drags[slot9]:getReactCondition() then
			slot2 = true
		end

		slot12 = slot0.drags[slot9]:getParameter()
		slot13 = slot0.drags[slot9]:getParameterUpdateFlag()

		if slot12 and slot13 then
			slot14 = slot0.drags[slot9]:getParameterCom()

			if slot14 then
				slot0.liveCom:ChangeParameterData(slot14, slot12)
			end
		end

		for slot18, slot19 in ipairs(slot0.drags[slot9]:getRelationParameterList()) do
			if slot19.enable then
				slot0.liveCom:ChangeParameterData(slot19.com, slot19.value)
			end
		end

		if slot0.drags[slot9].parameterName == "ParamBGM_loop" then
			pg.CriMgr.GetInstance():ChangePaintingBgmVolume(slot0.drags[slot9]:getParameterTarget())
		end
	end

	if slot2 ~= slot0.ignoreReact then
		if not slot2 then
			if not slot0.mouseInputDown then
				if slot0.isPlaying then
					-- Nothing
				end
			end
		else
			slot0:setReactPos(slot2)
		end
	end
end

slot21_0 = function(slot0)
	local slot1, slot8
	slot1 = {}

	for slot6, slot7 in ipairs(slot0.cubismModelCom.Parameters:ToTable()) do
		slot8 = slot7.name

		if slot1[slot8] == nil then
			slot1[slot8] = slot7
		end
	end

	return slot1
end

slot22_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot1[slot2]

	if slot5 then
		slot0.liveCom:AddParameterValue(slot5, slot3, slot4)
	end
end

slot23_0 = function(slot0_1)
	local slot1, slot2, slot8, slot10, slot11, slot18
	slot0_1.drags = {}
	slot0_1.dragParts = {}
	slot0_1.dragCommonData = {}

	for slot4 = 1, #slot3_0.assistantTouchParts do
		table.insert(slot0_1.dragParts, slot3_0.assistantTouchParts[slot4])
	end

	slot0_1._l2dCharEnable = true
	slot0_1._shopPreView = slot0_1.live2dData.shopPreView
	slot0_1._listenerParameters = {}
	slot0_1._listenerStepIndex = 0
	slot1 = slot21_0(slot0_1)
	slot2 = "live2D初始化id列表："

	for slot6, slot7 in ipairs(slot0_1.live2dData.shipL2dId) do
		slot8 = pg.ship_l2d[slot7]

		if slot8 and slot0_1:getDragEnable(slot8) then
			slot2 = slot2 .. slot8.id .. ","
			slot10 = Live2dDrag.New(slot8, slot0_1.live2dData, slot0_1.dragCommonData)
			slot11 = slot1[slot8.parameter]

			slot10:setParameterCom(slot11)
			slot10:setEventCallback(function (slot0, slot1)
				slot19_0(slot0_1, slot0, slot1)
				slot18_0(slot0_1, slot0, slot1)
			end)
			slot22_0(slot0_1, slot1, slot10.parameterName, slot10.startValue, slot8_0[slot10.mode])

			if slot8.relation_parameter and slot8.relation_parameter.list then
				for slot16, slot17 in ipairs(slot8.relation_parameter.list) do
					slot18 = slot1[slot17.name]

					if slot18 then
						slot10:addRelationComData(slot18, slot17)
						slot0_1.liveCom:AddParameterValue(slot18, slot17.start or slot10.startValue or 0, slot8_0[slot17.mode or slot8.mode])
					end
				end
			end

			table.insert(slot0_1.drags, slot10)

			if not table.contains(slot0_1._listenerParameters, slot11) then
				table.insert(slot0_1._listenerParameters, slot11)
			end

			if slot10.drawAbleName and slot10.drawAbleName ~= "" and not table.contains(slot0_1.dragParts, slot10.drawAbleName) then
				table.insert(slot0_1.dragParts, slot10.drawAbleName)
			end
		end
	end

	slot0_1.liveCom:SetDragParts(slot0_1.dragParts)

	slot0_1.eventTrigger = GetOrAddComponent(slot0_1.liveCom.transform.parent, typeof(EventTriggerListener))

	slot0_1.eventTrigger:AddPointDownFunc(function (slot0, slot1)
		if slot0_1.useEventTriggerFlag then
			slot0_1:onPointDown(slot1)
		end
	end)
	slot0_1.eventTrigger:AddPointUpFunc(function (slot0, slot1)
		if slot0_1.useEventTriggerFlag then
			slot0_1:onPointUp(slot1)
		end
	end)
	slot0_1.eventTrigger:AddDragFunc(function (slot0, slot1)
		if slot0_1.useEventTriggerFlag then
			slot0_1:onPointDrag(slot1)
		end
	end)
	slot0_1.liveCom:SetMouseInputActions(System.Action(function ()
		if not slot0_1.useEventTriggerFlag then
			slot0_1:onPointDown()
		end
	end), System.Action(function ()
		if not slot0_1.useEventTriggerFlag then
			slot0_1:onPointUp()
		end
	end))

	slot0_1.paraRanges = slot0_1.liveCom.paraRanges
	slot0_1.destinations = slot0_1.liveCom.Destinations:ToTable()
end

slot0_0.checkActionExist = function(slot0, slot1)
	return table.indexof(slot0.animationClipNames, slot1)
end

slot0_0.checkActionProfile = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot0.animationClipNames, slot1)

	if (not slot2 or slot2 == false) and string.find(slot1, "main_") then
		return true
	end

	return slot2
end

slot0_0.onListenerHandle = function(slot0, slot1, slot2)
	if not slot0.drags or #slot0.drags == 0 then
		return
	end

	for slot6 = 1, #slot0.drags do
		slot0.drags[slot6]:onListenerEvent(slot1, slot2)
	end
end

slot0_0.onPointDown = function(slot0, slot1)
	local slot3
	if not slot0._l2dCharEnable then
		return
	end

	slot0.mouseInputDown = true

	if #slot0.drags > 0 and slot0.liveCom:GetDragPart() > 0 then
		slot2 = slot0.liveCom:GetDragPart()
		slot3 = slot0.dragParts[slot2]

		if slot2 > 0 and slot3 then
			for slot7, slot8 in ipairs(slot0.drags) do
				if slot8.drawAbleName == slot3 then
					slot8:startDrag(slot1)
				end
			end
		end
	end
end

slot0_0.onPointUp = function(slot0, slot1)
	local slot2
	if not slot0._l2dCharEnable then
		return
	end

	slot0.mouseInputDown = false

	if slot0.drags and #slot0.drags > 0 then
		slot2 = slot0.liveCom:GetDragPart()

		if slot2 > 0 then
			slot3 = slot0.dragParts[slot2]
		end

		for slot6 = 1, #slot0.drags do
			slot0.drags[slot6]:stopDrag(slot1)
		end
	end
end

slot0_0.onPointDrag = function(slot0, slot1)
	if not slot0._l2dCharEnable then
		return
	end

	if slot0.drags and #slot0.drags > 0 then
		for slot5 = 1, #slot0.drags do
			slot0.drags[slot5]:onDrag(slot1)
		end
	end
end

slot0_0.changeTriggerFlag = function(slot0, slot1)
	slot0.useEventTriggerFlag = slot1
end

slot24_0 = function(slot0_1, slot1)
	local slot6
	slot0_1._go = slot1
	slot0_1._tf = tf(slot1)

	HotfixHelper.SetLayerRecursively(slot0_1._go, LayerMask.NameToLayer("UI"))
	slot0_1._tf:SetParent(slot0_1.live2dData.parent, true)

	slot0_1._tf.localScale = slot0_1.live2dData.scale
	slot0_1._tf.localPosition = slot0_1.live2dData.position
	slot0_1.liveCom = slot1:GetComponent(typeof(Live2dChar))
	slot0_1._animator = slot1:GetComponent(typeof(Animator))
	slot0_1.cubismModelCom = slot1:GetComponent(typeof(CubismModel))
	slot0_1.loadSheets = {}
	slot0_1.playingSheetInfo = {}
	slot0_1.animationClipNames = {}

	if slot0_1._animator and slot0_1._animator.runtimeAnimatorController then
		for slot6, slot7 in ipairs(slot0_1._animator.runtimeAnimatorController.animationClips:ToTable()) do
			table.insert(slot0_1.animationClipNames, slot7.name)
		end
	end

	slot0_1.liveCom:SetReactMotions(slot3_0.idleActions)

	slot0_1.liveCom.FinishAction = function(slot0)
		slot0_1:live2dActionChange(false)

		if slot0_1.finishActionCB then
			slot0_1.finishActionCB()

			slot0_1.finishActionCB = nil
		end

		slot0_1:changeActionIdle()

		if slot0_1.foldAble then
			pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
				flag = false,
				content = {}
			})
		end
	end

	slot0_1.liveCom.EventAction = function(slot0)
		if slot0_1.animEventCB then
			slot0_1.animEventCB(slot0)

			slot0_1.animEventCB = nil
		end
	end

	slot0_1.dftCom = GetOrAddComponent(slot0_1._tf, typeof(DftAniEvent))

	slot0_1.dftCom:SetCommonEvent(function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
		slot1 = string.split(slot0.stringParameter, "_")

		if table.contains(slot1_0, slot1[1]) then
			slot2 = slot2_0[slot1[1]]
			slot3 = slot0_1.live2dData.ship:getSkinId()
			slot4, slot5 = nil
			slot6 = false
			slot7 = 100
			slot8 = not tobool(slot2.cv_voice)
			slot9 = slot2.change_volume and slot2.change_volume or false

			if slot2.cv_voice then
				slot4 = pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(slot3))
				slot5 = "vocal_" .. slot1[2] .. "_" .. pg.ship_skin_template[slot3].group_index
			elseif slot2.bgm then
				slot4 = slot2.sheet_name
				slot5 = "skin-" .. pg.ship_skin_template[slot3].ship_group .. "_" .. slot1[2]
				slot7 = slot1[3] and tonumber(slot1[3]) / 100 or 1
			else
				slot4 = slot2.sheet_name
				slot6 = slot2.loop
				slot5 = slot3 .. "_" .. slot1[2]
			end

			if slot4 and slot4 ~= "" and slot5 and slot5 ~= "" then
				if slot2.bgm then
					slot10 = slot0_1.liveCom:GetCubismParameter("ParamBGM_loop")

					pg.CriMgr.GetInstance():PlayPaintingBgm(slot4, slot5, slot6, slot7, slot10 and slot10.Value or 1)
				else
					slot0_1:playL2dVoice(slot4, slot5, slot8)
				end
			end

			if slot9 then
				slot10 = tonumber(slot1[2]) / 100

				if slot10 and slot10 >= 0 then
					pg.CriMgr.GetInstance():changeBGMVolume(slot10 * pg.CriMgr.GetInstance():getBGMVolume())

					slot0_1.changeBgmVolume = true
				end
			end
		end
	end)
	slot0_1.liveCom:SetTouchParts(slot3_0.assistantTouchParts)

	if not slot0_1._physics then
		slot0_1._physics = GetComponent(slot0_1._tf, "CubismPhysicsController")
	end

	if slot0_1._physics then
		slot0_1._physics.enabled = false
		slot0_1._physics.enabled = true
	end

	if slot0_1.live2dData.l2dDragRate and #slot0_1.live2dData.l2dDragRate > 0 then
		slot0_1.liveCom.DragRateX = slot0_1.live2dData.l2dDragRate[1] * slot4_0
		slot0_1.liveCom.DragRateY = slot0_1.live2dData.l2dDragRate[2] * slot5_0
		slot0_1.liveCom.DampingTime = slot0_1.live2dData.l2dDragRate[3] * slot6_0
	end

	slot9_0(slot0_1)
	slot11_0(slot0_1)
	slot13_0(slot0_1)
	slot17_0(slot0_1)
	slot0_1:setEnableActions({})
	slot0_1:setIgnoreActions({})
	slot0_1:changeIdleIndex(0)

	if slot0_1.live2dData.shipL2dId and #slot0_1.live2dData.shipL2dId > 0 then
		slot23_0(slot0_1)
		slot0_1:loadLive2dData()

		slot0_1.timer = Timer.New(function ()
			slot20_0(slot0_1)
		end, 0.03333333333333333, -1)

		slot0_1.timer:Start()
		slot20_0(slot0_1)
	end

	slot0_1.state = slot0_0.STATE_INITED

	if slot0_1.live2dData and slot0_1.live2dData.ship and slot0_1.live2dData.ship.propose then
		slot0_1:changeParamaterValue("Paramring", 1)
	else
		slot0_1:changeParamaterValue("Paramring", 0)
	end

	if slot0_1._shopPreView and HXSet.isHx() then
		slot0_1:changeParamaterValue("shop_hx", 1)
	else
		slot0_1:changeParamaterValue("shop_hx", 0)
	end

	if HXSet.isHx() then
		slot0_1:changeParamaterValue("l2d_hx", 1)
	else
		slot0_1:changeParamaterValue("l2d_hx", 0)
	end

	if slot0_1.delayChangeParamater and #slot0_1.delayChangeParamater > 0 then
		for slot5 = 1, #slot0_1.delayChangeParamater do
			slot6 = slot0_1.delayChangeParamater[slot5]

			slot0_1:changeParamaterValue(slot6[1], slot6[2])
		end

		slot0_1.delayChangeParamater = nil
	end

	slot0_1:offsetL2dPositonDelay(0.5, 5)
	slot16_0(slot0_1, "idle", true)
	Live2DPainting.SetL2dSortingLayer(slot1, LayerWeightConst.L2D_DEFAULT_LAYER)
end

slot0_0.UpdateL2dBgmVolume = function(slot0)
	local slot1
	slot1 = slot0.liveCom:GetCubismParameter("ParamBGM_loop")

	pg.CriMgr.GetInstance():ChangePaintingBgmVolume(slot1 and slot1.Value or 1)
end

slot0_0.Ctor = function(slot0_1, slot1, slot2_1)
	slot0_1.state = slot0_0.STATE_LOADING
	slot0_1.live2dData = slot1
	slot3_0 = pg.AssistantInfo

	assert(not slot0_1.live2dData:isEmpty())

	slot0_1.modelName = slot0_1.live2dData:GetShipName()
	Input.gyro.enabled = slot0_1.live2dData.gyro == 1 and PlayerPrefs.GetInt(GYRO_ENABLE, 1) == 1
	slot0_1.useEventTriggerFlag = true
	slot0_1.live2dRequestId = pg.Live2DMgr.GetInstance():GetLive2DModelAsync(slot0_1.modelName, function (slot0)
		if slot0 and slot0_1.state == slot0_0.STATE_LOADING then
			if slot0_1._isDispose then
				return
			end

			slot24_0(slot0_1, slot0)

			if slot2_1 then
				slot2_1(slot0_1)

				slot2_1 = nil
			end
		end
	end)
end

slot0_0.SetVisible = function(slot0_1, slot1)
	if not slot0_1:IsLoaded() then
		return
	end

	if slot1 then
		slot0_1._readlyToStop = false

		if slot0_1._physics then
			slot0_1._physics.enabled = false
			slot0_1._physics.enabled = true
		end

		slot0_1:setReactPos(false)
		slot20_0(slot0_1, true)

		if Live2dConst.GetLive2dDirty(slot0_1.live2dData.ship:getSkinId(), slot0_1.live2dData.ship.id, true) then
			slot0_1:resetL2dData()
		end

		if slot0_1._tf and isActive(slot0_1._tf) then
			setActive(slot0_1._tf, false)
		end

		onNextTick(function ()
			local slot0
			setActive(slot0_1._tf, true)

			slot0 = slot0_1

			slot0:loadLive2dData()

			slot0 = slot0_1

			slot0:offsetL2dPositonDelay(0.5, 5, function ()
			end)
			slot16_0(slot0_1, "idle", true)
		end)
	else
		slot0_1:setReactPos(true)
		slot0_1:saveLive2dData()
		slot0_1:changeIdleIndex(0)
		slot16_0(slot0_1, "idle", true)

		slot0_1._readlyToStop = true
	end
end

slot0_0.loadLive2dData = function(slot0)
	local slot3, slot4
	if not slot0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not slot0.live2dData.spineUseLive2d then
		if slot0.drags then
			for slot4 = 1, #slot0.drags do
				slot0.drags[slot4]:clearData()
				slot0.drags[slot4]:loadL2dFinal()
			end
		end

		slot0:changeIdleIndex(0)

		slot0.saveActionAbleId = nil
	else
		slot1, slot2 = Live2dConst.GetL2dSaveData(slot0.live2dData:GetShipSkinConfig().id, slot0.live2dData.ship.id)
		slot3 = Live2dConst.GetDragActionIndex(slot2, slot0.live2dData:GetShipSkinConfig().id, slot0.live2dData.ship.id)
		slot3 = slot3 or 1

		if slot1 then
			slot0:changeIdleIndex(slot1)
		end

		slot0.saveActionAbleId = slot2

		if slot2 and slot2 > 0 then
			if pg.ship_l2d[slot2] then
				slot4 = pg.ship_l2d[slot2].action_trigger_active

				if slot1 and slot4.idle_enable and #slot4.idle_enable > 0 then
					for slot8, slot9 in ipairs(slot4.idle_enable) do
						if slot9[1] == slot1 then
							slot0:setEnableActions(slot9[2])
						end
					end
				elseif slot3 and slot3 >= 1 and slot4.active_list then
					slot0:setEnableActions(slot4.active_list[slot3].enable and slot4.active_list[slot3].enable or {})
				else
					slot0:setEnableActions(slot4.enable and slot4.enable or {})
				end

				if slot1 and slot4.idle_ignore and #slot4.idle_ignore > 0 then
					for slot8, slot9 in ipairs(slot4.idle_ignore) do
						if slot9[1] == slot1 then
							slot0:setIgnoreActions(slot9[2])
						end
					end
				elseif slot3 and slot3 >= 1 and slot4.active_list then
					slot0:setIgnoreActions(slot4.active_list[slot3].ignore and slot4.active_list[slot3].ignore or {})
				else
					slot0:setIgnoreActions(slot4.ignore and slot4.ignore or {})
				end
			end
		else
			slot0:setEnableActions({})
			slot0:setIgnoreActions({})
		end

		if slot0.drags then
			for slot7 = 1, #slot0.drags do
				slot0.drags[slot7]:loadData()
				slot0.drags[slot7]:loadL2dFinal()
			end
		end
	end
end

slot0_0.saveLive2dData = function(slot0)
	local slot1, slot2
	if slot0.STATE_INITED ~= slot0.state then
		return
	end

	if not slot0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not slot0.live2dData.spineUseLive2d then
		return
	end

	slot1 = slot0.live2dData.skinId

	if slot0.idleIndex then
		Live2dConst.SaveL2dIdle(slot1, slot0.live2dData.ship.id, slot0.idleIndex)
	end

	if slot0.saveActionAbleId then
		if slot0.idleIndex == 0 then
			Live2dConst.SaveL2dAction(slot1, slot0.live2dData.ship.id, 0)
		else
			Live2dConst.SaveL2dAction(slot1, slot0.live2dData.ship.id, slot0.saveActionAbleId)
		end
	end

	if slot0.drags then
		for slot5 = 1, #slot0.drags do
			slot0.drags[slot5]:saveData()
		end
	end

	if slot0.liveCom then
		slot2 = slot0.liveCom:GetCubismParameter("ParamBGM_loop")

		if slot2 then
			Live2dConst.SaveL2dBgmVolume(slot1, slot2.Value)
		end
	end
end

slot0_0.changeActionIdle = function(slot0)
	local slot1
	slot1 = slot3_0.idleActions[math.ceil(math.random(#slot3_0.idleActions))]

	slot16_0(slot0, "idle", true)
end

slot0_0.enablePlayAction = function(slot0, slot1)
	return slot15_0(slot0, slot1)
end

slot0_0.IgonreReactPos = function(slot0, slot1)
	slot0.lockReact = slot1

	slot0:setReactPos(slot1)
end

slot0_0.setReactPos = function(slot0, slot1)
	if slot0.liveCom then
		if slot0.lockReact then
			if slot0.ignoreReact == slot0.lockReact then
				return
			end

			slot1 = slot0.lockReact
		end

		slot0.ignoreReact = slot1

		slot0.liveCom:IgonreReactPos(slot1)

		if slot1 then
			slot0.liveCom.inDrag = false
		end

		slot0.liveCom.reactPos = Vector3(0, 0, 0)

		slot0:updateDragsSateData()
	end
end

slot0_0.l2dCharEnable = function(slot0, slot1)
	slot0._l2dCharEnable = slot1
end

slot0_0.getDragEnable = function(slot0, slot1)
	if slot0._shopPreView and slot1.shop_action == 0 then
		return false
	end

	return true
end

slot0_0.updateShip = function(slot0, slot1)
	if slot1 and slot0.live2dData and slot0.live2dData.ship then
		slot0.live2dData.ship = slot1

		if slot0.live2dData and slot0.live2dData.ship and slot0.live2dData.ship.propose then
			slot0:changeParamaterValue("Paramring", 1)
		else
			slot0:changeParamaterValue("Paramring", 0)
		end
	end
end

slot0_0.SetLive2dPlayingCallback = function(slot0, slot1)
	slot0.live2dPlayingCallback = slot1
end

slot0_0.getDragByTriggerType = function(slot0, slot1)
	local slot6
	for slot5 = 1, #slot0.drags do
		slot6 = slot0.drags[slot5]

		if slot6:getActionTriggerType() == slot1 then
			return slot6
		end
	end

	return nil
end

slot0_0.IsLoaded = function(slot0)
	return slot0.state == slot0_0.STATE_INITED
end

slot0_0.IsDispose = function(slot0)
	return slot0.state == slot0_0.STATE_DISPOSE
end

slot0_0.GetTouchPart = function(slot0)
	return slot0.liveCom:GetTouchPart()
end

slot0_0.TriggerAction = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot0:CheckStopDrag()

	slot5 = slot16_0(slot0, slot1, slot3)

	if slot5 then
		slot0.finishActionCB = slot2
		slot0.animEventCB = slot4
	end

	return slot5
end

slot0_0.ResetL2dData = function(slot0)
	slot0:live2dActionChange(false)
	slot0:setEnableActions({})
	slot0:setIgnoreActions({})

	slot0.ableFlag = nil
end

slot0_0.IsPlaying = function(slot0)
	return slot0.isPlaying
end

slot0_0.SetLive2dPlayingCallback = function(slot0, slot1)
	slot0.live2dPlayingCallback = slot1
end

slot0_0.setPurchaseOffset = function(slot0, slot1)
	local slot2
	slot2 = slot0.live2dData.ship:GetSkinConfig().purchase_offset

	if not slot2 or #slot2 < 3 then
		return
	end

	if slot1 then
		if slot2 and #slot2 >= 3 then
			slot0._tf.localPosition = Vector3(slot2[1], slot2[2], slot2[3])
		end

		if slot2 and #slot2 >= 4 then
			slot0._tf.localScale = Vector3(slot2[4], slot2[4], slot2[4])
		end
	else
		slot0._tf.localScale = slot0.live2dData.scale
		slot0._tf.localPosition = slot0.live2dData.position
	end
end

slot25_0 = 0.2
slot26_0 = 2
slot27_0 = 1.2

slot0_0.offsetL2dPositonDelay = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4_1, slot5_1, slot6_1, slot7_1
	slot0_1:stopL2dOffsetTimer()

	slot0_1._tf.localPosition = Vector3(60000, 0, 0)
	slot0_1._animator.speed = slot2
	slot4_1 = 0
	slot5_1 = 0
	slot6_1 = Time.realtimeSinceStartup
	slot7_1 = slot6_1
	slot0_1.l2dOffsetTimer = FrameTimer.New(function ()
		local slot0, slot2, slot3
		slot0 = Time.realtimeSinceStartup
		slot7_1 = slot0
		slot4_1 = slot4_1 + Time.deltaTime

		if slot0 - slot7_1 < slot25_0 then
			slot5_1 = slot5_1 + 1
		else
			slot5_1 = 0
		end

		slot2 = slot1_1 <= slot4_1 and slot26_0 <= slot5_1
		slot3 = slot0 - slot6_1 >= slot1_1 + slot27_0

		if not slot0_1._tf or slot2 or slot3 then
			slot0_1:stopL2dOffsetTimer()

			if slot0_1._tf then
				slot0_1:resetPosition()

				slot0_1._animator.speed = 1
			end

			if slot3_1 then
				slot3_1()
			end
		end
	end, 1, -1)

	slot0_1.l2dOffsetTimer:Start()
end

slot0_0.stopL2dOffsetTimer = function(slot0)
	if slot0.l2dOffsetTimer then
		slot0.l2dOffsetTimer:Stop()

		slot0.l2dOffsetTimer = nil
	end
end

slot0_0.resumeSpeed = function(slot0)
	if slot0._animator then
		slot0._animator.speed = 1
	end
end

slot0_0.resetL2dData = function(slot0)
	if not slot0._tf then
		return
	end

	if slot0.l2dOffsetTimer then
		return
	end

	slot0:offsetL2dPositonDelay(0.5, 5)
	Live2dConst.ClearLive2dSave(slot0.live2dData.ship:getSkinId(), slot0.live2dData.ship.id)

	if slot0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())

		slot0.changeBgmVolume = nil
	end

	slot0:ResetL2dData()
	slot0:changeIdleIndex(0)
	slot0:loadLive2dData()
	slot16_0(slot0, "idle", true)
end

slot0_0.applyActiveData = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11
	if not slot1 then
		return
	end

	slot2 = slot1.activeData
	slot3 = slot2.enable
	slot4 = slot2.idle_enable
	slot5 = slot2.idle_ignore
	slot6 = slot2.ignore
	slot7 = slot2.idle and slot2.idle
	slot7 = slot7 or slot1.idle
	slot8 = slot2.repeatFlag
	slot9 = nil

	if slot2.fold ~= nil then
		slot9 = slot2.fold == 1 and true or false
	end

	if slot3 and #slot3 >= 0 then
		slot0:setEnableActions(slot3)
	elseif slot4 and #slot4 > 0 then
		for slot13, slot14 in ipairs(slot4) do
			if slot14[1] == slot7 then
				slot0:setEnableActions(slot14[2])
			end
		end
	end

	if slot6 and #slot6 >= 0 then
		slot0:setIgnoreActions(slot6)
	elseif slot5 and #slot5 > 0 then
		for slot13, slot14 in ipairs(slot5) do
			if slot14[1] == slot7 then
				slot0:setIgnoreActions(slot14[2])
			end
		end
	end

	if slot7 and slot7 ~= slot0.idleIndex then
		slot0.saveActionAbleId = slot1.id
	end

	if slot7 then
		slot10 = nil

		if type(slot7) == "number" and slot7 >= 0 then
			slot10 = slot7
		elseif type(slot7) == "table" then
			slot11 = {}

			for slot15, slot16 in ipairs(slot7) do
				if slot16 == slot0.idleIndex then
					if slot8 then
						table.insert(slot11, slot16)
					end
				else
					table.insert(slot11, slot16)
				end
			end

			slot10 = slot11[math.random(1, #slot11)]
		end

		if slot10 then
			slot0:changeIdleIndex(slot10)
		end

		slot0:saveLive2dData()
	end

	if slot9 ~= nil then
		slot0.foldAble = true

		pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
			flag = slot9,
			content = {}
		})
	end
end

slot0_0.setIgnoreActions = function(slot0, slot1)
	slot0.ignorePlayActions = slot1 and slot1 or {}
end

slot0_0.setEnableActions = function(slot0, slot1)
	slot0.enablePlayActions = slot1 and slot1 or {}
end

slot0_0.changeIdleIndex = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = false

	if slot0.idleIndex ~= slot1 then
		slot4 = slot0._animator:GetInteger("idle")

		if slot4 and slot4 >= 0 then
			slot0._animator:SetInteger("idle", slot1)

			slot3 = true
		end
	end

	print("live2d 待机动作设置为 = " .. slot1)

	slot0.idleIndex = slot1

	slot0:onListenerHandle(Live2DPainting.ON_ACTION_CHANGE_IDLE, {
		idle = slot0.idleIndex,
		idle_change = slot3
	})
	slot0:updateDragsSateData()

	if slot2 then
		slot16_0(slot0, "idle", true)
	end
end

slot0_0.live2dActionChange = function(slot0, slot1)
	slot0.isPlaying = slot1

	slot0:updateDragsSateData()

	if slot0.live2dPlayingCallback then
		slot0.live2dPlayingCallback(slot1)
	end
end

slot0_0.setPosition = function(slot0, slot1)
	slot0._tf.localPosition = slot1
end

slot0_0.resetPosition = function(slot0)
	slot0._tf.localPosition = slot0.live2dData.position
end

slot0_0.updateDragsSateData = function(slot0)
	slot1 = {
		idleIndex = slot0.idleIndex,
		isPlaying = slot0.isPlaying,
		ignoreReact = slot0.ignoreReact,
		actionName = slot0.playActionName
	}

	if slot0.drags then
		for slot5 = 1, #slot0.drags do
			slot0.drags[slot5]:updateStateData(slot1)
		end
	end
end

slot0_0.GetLive2DStateData = function(slot0)
	return {
		idleIndex = slot0.idleIndex,
		isPlaying = slot0.isPlaying,
		ignoreReact = slot0.ignoreReact,
		actionName = slot0.playActionName
	}
end

slot0_0.CheckStopDrag = function(slot0)
	local slot1
	slot1 = slot0.live2dData:GetShipSkinConfig()

	if slot1.l2d_ignore_drag and slot1.l2d_ignore_drag == 1 then
		slot0.liveCom.ResponseClick = false
		slot0.liveCom.inDrag = false
	end
end

slot0_0.changeParamaterValue = function(slot0, slot1, slot2)
	local slot3
	if slot0:IsLoaded() then
		if not slot1 or string.len(slot1) == 0 then
			return
		end

		slot3 = slot0.liveCom:GetCubismParameter(slot1)

		if not slot3 then
			return
		end

		slot0.liveCom:AddParameterValue(slot3, slot2, slot8_0[1])
	else
		if not slot0.delayChangeParamater then
			slot0.delayChangeParamater = {}
		end

		table.insert(slot0.delayChangeParamater, {
			slot1,
			slot2
		})
	end
end

slot0_0.changeDragParameter = function(slot0, slot1, slot2)
	if slot0:IsLoaded() and slot0.drags then
		for slot6 = 1, #slot0.drags do
			if slot0.drags[slot6].parameterName and slot0.drags[slot6].parameterName == slot1 then
				slot0.drags[slot6]:setTargetValue(slot2)
			end
		end
	end
end

slot0_0.GetDragBounds = function(slot0)
	local slot5, slot6
	if not slot0.dragRenders or #slot0.dragRenders == 0 then
		slot0.dragRenders = {}
		slot0.dragableNames = {}

		if slot0.drags then
			for slot4 = 1, #slot0.drags do
				slot5 = slot0.drags[slot4].drawAbleName

				if slot5 and slot5 ~= "" and not table.contains(slot0.dragableNames, slot5) then
					slot6 = slot0.liveCom:GetDrawablePart(slot5)

					if slot6 then
						slot0.drags[slot4]:IsTouchAble()
						table.insert(slot0.dragRenders, GetComponent(slot6, typeof(MeshRenderer)))
						table.insert(slot0.dragableNames, slot5)
					end
				end
			end
		end
	end

	return slot0.dragRenders
end

slot0_0.GetLive2dTransform = function(slot0)
	return slot0._tf
end

slot0_0.setSortingLayer = function(slot0, slot1)
	if slot0.state == slot0_0.STATE_DISPOSE then
		return
	end

	slot1 = slot1 or LayerWeightConst.L2D_DEFAULT_LAYER

	slot0:updateL2dSortMode()

	slot0._go:GetComponent(typeof(CubismRenderController)).SortingOrder = LayerWeightConst.L2D_DEFAULT_LAYER
end

slot0_0.updateL2dSortMode = function(slot0)
	slot0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

slot0_0.setSortingModeFrontZ = function(slot0)
	slot0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

slot0_0.Dispose = function(slot0)
	local slot1
	if slot0.state == slot0_0.STATE_DISPOSE then
		return
	end

	print("live2D Dispose name = " .. slot0.live2dData:GetShipName())

	slot0._isDispose = true

	if table.contains(ChangeSkinLink.L2D_SAVE_TEMPLATE_DISPOSE, slot0.live2dData.skinId) then
		slot1 = slot0:getParameterDic()

		if slot0.live2dData.ship and slot0.live2dData.ship.id and slot0.live2dData.ship.id > 0 then
			ChangeSkinLink.L2D_PARAMETER_DIC[slot0.live2dData.ship.id] = slot1
		end
	end

	if slot0.state == slot0_0.STATE_INITED then
		slot0.liveCom.FinishAction = nil
		slot0.liveCom.EventAction = nil

		slot0.liveCom:SetMouseInputActions(nil, nil)
	end

	if slot0.dftCom then
		slot0.dftCom:SetCommonEvent(nil)
	end

	pg.CriMgr.GetInstance():DisposePaintingBgm()
	slot0:unloadCueSheet()
	slot0:stopL2dOffsetTimer()
	slot12_0(slot0)

	if slot0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())
	end

	slot0:saveLive2dData()

	slot0._readlyToStop = false

	if slot0._go and slot0.state == slot0_0.STATE_INITED then
		slot0:clearMaskTexture(slot0._go)

		slot0.modelName = nil
		slot0._go = nil
	end

	if slot0.live2dRequestId then
		pg.Live2DMgr.GetInstance():StopLoadingLive2d(slot0.live2dRequestId)

		slot0.live2dRequestId = nil
	end

	if slot0.drags then
		for slot4 = 1, #slot0.drags do
			slot0.drags[slot4]:dispose()
		end

		slot0.drags = {}
	end

	if slot0.live2dData and slot0.live2dData.gyro == 1 then
		Input.gyro.enabled = false
	end

	if slot0.live2dData then
		slot0.live2dData:Clear()

		slot0.live2dData = nil
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.live2dPlayingCallback = nil
	slot0.state = slot0_0.STATE_DISPOSE
end

slot0_0.clearMaskTexture = function(slot0, slot1)
	local slot2, slot3, slot4
	if not slot1 then
		return
	end

	slot2 = GetComponent(slot1, "CubismMaskController")

	if slot2 then
		slot3 = slot2.MaskTexture

		if slot3 then
			slot4 = slot3.RenderTextures

			for slot8 = 0, slot4.Length - 1 do
				slot4[slot8]:Release()
			end
		end
	end
end

slot0_0.settempOffsetPosTime = function(slot0, slot1)
	slot0.tempOffsetPosTime = slot1
end

slot0_0.getParameterDic = function(slot0)
	local slot1, slot7, slot8
	slot1 = {}

	if slot0.drags and #slot0.drags > 0 then
		for slot5, slot6 in ipairs(slot0.drags) do
			slot7 = slot6:getParameterName()
			slot8 = slot6:getParameter()

			if slot7 and #slot7 > 0 and slot8 then
				slot1[slot7] = slot8
			end
		end
	end

	return slot1
end

slot0_0.unloadCueSheet = function(slot0)
	if not slot0.loadSheets then
		return
	end

	for slot4, slot5 in ipairs(slot0.loadSheets) do
		pg.CriMgr.GetInstance():UnloadCueSheet(slot5)
	end

	slot0.loadSheets = {}
end

slot0_0.playL2dVoice = function(slot0_1, slot1, slot2, slot3)
	local slot4
	if not table.contains(slot0_1.loadSheets, slot1) then
		table.insert(slot0_1.loadSheets, slot1)
	end

	slot4 = pg.CriMgr.GetInstance()

	slot4:playCueSheetVoice(slot1, slot2, slot3, function (slot0)
		if slot0 then
			print("播放的语音长度为 = " .. slot0:GetLength())
			table.insert(slot0_1.playingSheetInfo, slot0)
		end
	end)
end

slot0_0.UpdateAtomSource = function(slot0)
	slot0.updateAtom = true
end

slot0_0.AtomSouceFresh = function(slot0)
	pg.CriMgr.GetInstance():getAtomSource(pg.CriMgr.C_VOICE):AttachToAnalyzer(slot0._go:GetComponent("CubismCriSrcMouthInput").Analyzer)

	if slot0.updateAtom then
		slot0.updateAtom = false
	end
end

slot0_0.SetL2dSortingLayer = function(slot0, slot1)
	slot0_0.UpdateL2dSortMode(slot0)

	slot0:GetComponent(typeof(CubismRenderController)).SortingOrder = slot1
end

slot0_0.UpdateL2dSortMode = function(slot0)
	slot0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

slot0_0.SetSortingModeFrontZ = function(slot0)
	slot0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

return slot0_0
