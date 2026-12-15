local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0
slot0 = class("MonopolyGame")
slot1_0 = pg.activity_event_monopoly_map
slot2_0 = pg.activity_event_monopoly_event
slot3_0 = 501041
slot4_0 = 501041
slot5_0 = 6
slot6_0 = 5
slot7_0 = {
	stateGold = "dafuweng_gold",
	stateOil = "dafuweng_oil",
	stateEvent = "dafuweng_event",
	stateWalk = "dafuweng_walk",
	stateStand = "dafuweng_stand",
	stateJump = "dafuweng_jump",
	stateRun = "dafuweng_run",
	stateTouch = "dafuweng_touch"
}
slot8_0 = nil

slot8_0 = function()
	return {
		onActionUpdated = function (slot0, slot1)
		end,
		currState = nil,
		ChangeState = function (slot0, slot1, slot2)
			slot2 = slot2 or function ()
			end

			if slot0.currState == slot1 then
				slot2()
			end

			slot0.currState = slot1

			slot0.onActionUpdated(slot1, slot2)
		end,
		IsStandState = function (slot0)
			return slot0.currState == slot7_0.stateStand
		end
	}
end

slot9_0 = function(slot0)
	return {
		onMove = function (slot0, slot1)
		end,
		onJump = function (slot0, slot1)
		end,
		onUpdatePos = function (slot0)
		end,
		ship = Ship.New({
			configId = slot0,
			skin_id = slot4_0
		}),
		state = slot8_0(),
		Move = function (slot0_2, slot1_2, slot2_2, slot3)
			local slot4
			slot2_2 = slot2_2 or function ()
			end

			if #slot1_2 == 0 then
				slot2_2()

				return
			end

			slot4 = function(slot0)
				if slot0 then
					slot0_2.state:ChangeState(slot7_0.stateWalk)
				else
					slot0_2.state:ChangeState(slot7_0.stateRun)
				end

				slot0_2.onMove(slot1_2, function ()
					local slot0, slot1
					slot0 = slot0_2:GetAction(slot1_2[#slot1_2])

					if slot0 then
						slot1 = slot0_2.state

						slot1:ChangeState(slot0, function ()
							slot0_2.state:ChangeState(slot7_0.stateStand)
							slot2_2()
						end)
					else
						slot0_2.state:ChangeState(slot7_0.stateStand)
						slot2_2()
					end
				end)
			end

			if #slot1_2 <= 3 and not slot3 then
				slot0_2:Jump(slot1_2, slot2_2)
			else
				slot4(slot3)
			end
		end,
		Jump = function (slot0_2, slot1_2, slot2_2)
			local slot3
			slot2_2 = slot2_2 or function ()
			end

			if #slot1_2 == 0 then
				slot2_2()

				return
			end

			slot3 = {}

			for slot7, slot8_2 in pairs(slot1_2) do
				table.insert(slot3, function (slot0_3)
					local slot1
					slot1 = slot0_2.state

					slot1:ChangeState(slot7_0.stateJump)
					slot0_2.onJump(slot8_2, function ()
						slot0_2.state:ChangeState(slot7_0.stateStand)
						slot0_3()
					end)
				end)
			end

			seriesAsync(slot3, function ()
				local slot0, slot1
				slot0 = slot0_2:GetAction(slot1_2[#slot1_2])

				if slot0 then
					slot1 = slot0_2.state

					slot1:ChangeState(slot0, function ()
						slot0_2.state:ChangeState(slot7_0.stateStand)
						slot2_2()
					end)
				else
					slot0_2.state:ChangeState(slot7_0.stateStand)
					slot2_2()
				end
			end)
		end,
		Touch = function (slot0_2)
			local slot1
			if slot0_2.state:IsStandState() then
				slot1 = slot0_2.state

				slot1:ChangeState(slot7_0.stateTouch, function ()
					slot0_2.state:ChangeState(slot7_0.stateStand)
				end)
			end
		end,
		GetAction = function (slot0, slot1)
			local slot2
			slot2 = slot1.config.icon

			if slot2 == "icon_1" then
				return slot7_0.stateEvent
			elseif slot2 == "icon_2" then
				return slot7_0.stateGold
			elseif slot2 == "icon_3" then
				-- Nothing
			elseif slot2 == "icon_4" then
				return slot7_0.stateEvent
			elseif slot2 == "icon_5" then
				return slot7_0.stateOil
			elseif slot2 == "icon_6" then
				return slot7_0.stateEvent
			end
		end,
		InitPos = function (slot0, slot1)
			slot0:ChangePos(slot1)
			slot0.state:ChangeState(slot7_0.stateStand)
		end,
		ChangePos = function (slot0, slot1)
			assert(slot1)
			slot0.onUpdatePos(slot1)
		end,
		Dispose = function (slot0)
			slot0.onMove = nil
			slot0.onUpdatePos = nil
		end
	}
end

slot10_0 = function(slot0)
	return {
		id = slot0,
		config = slot2_0[slot0],
		ExistStory = function (slot0)
			return slot0.config.story and slot0.config.story ~= "0"
		end,
		isEmpty = function (slot0)
			return slot0.config.story == "0" and slot0.config.drop == 0 and #slot0.config.effect == 0
		end,
		Dispose = function (slot0)
			slot0.config = nil
		end
	}
end

slot11_0 = function(slot0)
	local slot1
	slot1 = {
		column = slot0.pos[2],
		row = slot0.pos[1],
		index = slot0.index,
		id = slot0.id,
		flag = slot0.flag
	}

	assert(slot1.id)

	slot1.config = slot1_0[slot1.id]
	slot1.events = {}

	for slot5, slot6 in ipairs(slot2_0.all) do
		if not table.contains(slot1.events, slot6) then
			table.insert(slot1.events, slot10_0(slot6))
		end
	end

	slot1.GetEvent = function(slot0, slot1)
		for slot5, slot6 in ipairs(slot0.events) do
			if slot6.id == slot1 then
				return slot6
			end
		end
	end

	slot1.SetNext = function(slot0, slot1)
		slot0.next = slot1
	end

	slot1.Dispose = function(slot0)
		for slot4, slot5 in ipairs(slot0.events) do
			slot5:Dispose()
		end
	end

	return slot1
end

slot12_0 = function(slot0, slot1)
	local slot2_1
	slot2_1 = {
		ROW = slot5_0,
		COLUMN = slot6_0 - 2,
		cellIds = slot0,
		path = {},
		char = nil,
		index = slot1,
		onCreateCell = function (slot0)
		end,
		onCreateChar = function (slot0)
		end
	}

	slot2_1.Init = function(slot0)
		local slot1, slot2
		slot1 = 0

		for slot5 = 0, slot2_1.ROW - 1 do
			slot2_1:CeateCell({
				slot1,
				slot5
			}, 0)
		end

		slot1 = slot2_1.ROW - 1

		for slot5 = 1, slot2_1.COLUMN do
			slot2_1:CeateCell({
				slot5,
				slot1
			}, #slot0.path)
		end

		slot1 = slot2_1.COLUMN + 1

		for slot5 = slot2_1.ROW - 1, 0, -1 do
			slot2_1:CeateCell({
				slot1,
				slot5
			}, #slot0.path)
		end

		slot1 = 0
		slot2 = #slot0.path - 1

		for slot6 = slot2_1.COLUMN, 1, -1 do
			slot2_1:CeateCell({
				slot6,
				slot1
			}, slot2)
		end

		slot0:CreateChar(slot3_0)
	end

	slot2_1.CreateChar = function(slot0, slot1)
		slot0.char = slot9_0(slot1)

		slot0.onCreateChar(slot0.char)
		slot0.char:InitPos(slot0:GetCell(slot0.index))
	end

	slot2_1.CeateCell = function(slot0, slot1, slot2)
		local slot3, slot4
		slot3 = #slot0.path
		slot4 = slot11_0({
			pos = slot1,
			index = slot3 + 1,
			id = slot0.cellIds[slot3 + 1],
			flag = slot2
		})

		if slot3 == 0 then
			slot4:SetNext(slot4)
		else
			slot0.path[slot3]:SetNext(slot4)
			slot4:SetNext(slot0.path[1])
		end

		table.insert(slot0.path, slot4)
		slot0.onCreateCell(slot4)
	end

	slot2_1.GetPath = function(slot0)
		return slot0.path
	end

	slot2_1.GetChar = function(slot0)
		return slot0.char
	end

	slot2_1.GetPathCell = function(slot0_2, slot1)
		return _.map(slot1, function (slot0)
			return slot0_2.path[slot0]
		end)
	end

	slot2_1.UpdateCharPos = function(slot0, slot1, slot2, slot3)
		slot0.char:Move(slot0:GetPathCell(slot1), slot2, slot3)

		slot0.index = slot1[#slot1]
	end

	slot2_1.GetCell = function(slot0, slot1)
		return slot0.path[slot1]
	end

	slot2_1.GetPos = function(slot0)
		return slot0.index
	end

	slot2_1.Dispose = function(slot0)
		for slot4, slot5 in ipairs(slot0.path) do
			slot5:Dispose()
		end

		slot0.char:Dispose()

		slot0.onCreateCell = nil
		slot0.onCreateChar = nil
	end

	return slot2_1
end

slot13_0 = function(slot0, slot1)
	slot2 = {
		_tf = slot0,
		_img = slot0:GetComponent(typeof(Image)),
		cell = slot1,
		interval = Vector2(0, 0),
		startPos = Vector2(0, 0),
		offset = Vector2(slot0.rect.width * 0.5 + 2.5, slot0.rect.height * 0.5 - 2),
		GetGenPos = function (slot0)
			slot1 = slot0.cell.column
			slot2 = slot0.cell.row

			return Vector3(slot0.startPos.x + slot1 * slot0.offset.x + slot2 * slot0.offset.x, slot0.startPos.y + slot1 * slot0.offset.y + slot2 * -slot0.offset.y, 0)
		end,
		UpdateStyle = function (slot0)
			slot0._img.sprite = LoadSprite("ui/activityuipage/monopolycar_atlas", slot0.cell.config.icon)

			slot0._img:SetNativeSize()
		end,
		Dispose = function (slot0)
		end
	}

	setAnchoredPosition(slot0, slot2:GetGenPos())
	slot2._tf:SetSiblingIndex(slot1.flag)

	return slot2
end

slot14_0 = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot2_1
	slot2_1 = {
		_tf = slot0,
		WalkSpeed = 1,
		RunSpeed = 0.5,
		jumpSpeed = 0.5,
		char = slot1
	}
	slot3 = slot0:GetChild(0)
	tf(slot3).localScale = Vector3(0.5, 0.5, 0.5)
	slot2_1.SpineAnimUI = slot3:GetComponent("SpineAnimUI")
	slot4 = GameObject("mouseChild")
	slot5 = tf(slot4)

	slot5:SetParent(tf(slot3))

	tf(slot4).localPosition = Vector3.zero

	setParent(slot4, slot3)

	GetOrAddComponent(slot4, "Image").color = Color.New(0, 0, 0, 0)
	slot6 = slot4:GetComponent(typeof(RectTransform))
	slot6.sizeDelta = Vector2(3, 3)
	slot6.pivot = Vector2(0.5, 0)
	slot6.anchoredPosition = Vector2(0, 0)

	onButton(nil, slot4, function ()
		slot2_1.char:Touch()
	end)

	slot2_1.Action = function(slot0_2, slot1, slot2_2, slot3_2)
		local slot4_2
		slot4_2 = {}

		_.each(slot1, function (slot0_3)
			table.insert(slot4_2, function (slot0_4)
				local slot1, slot2
				slot0_2:UpdateScale(slot0_3)

				slot1 = slot0_3:GetGenPos()

				if slot0_2._tf.localPosition == slot1 then
					slot0_4()
				else
					slot2 = LeanTween.moveLocal(go(slot0_2._tf), slot1, slot3_2)

					slot2:setOnComplete(System.Action(function ()
						slot0_2.preCellTF = slot0_3

						slot0_4()
					end))
				end
			end)
		end)
		seriesAsync(slot4_2, function ()
			if slot2_2 then
				slot2_2()
			end
		end)
	end

	slot2_1.Move = function(slot0, slot1, slot2)
		if #slot1 > 3 then
			slot0:Action(slot1, slot2, slot0.RunSpeed)
		else
			slot0:Action(slot1, slot2, slot0.WalkSpeed)
		end
	end

	slot2_1.Jump = function(slot0, slot1, slot2_2)
		slot0:Action({
			slot1
		}, function ()
			slot2_2()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_MONOPOLY)
		end, slot0.jumpSpeed)
	end

	slot2_1.UpdatePos = function(slot0, slot1)
		slot0.preCellTF = slot1
		slot0._tf.localPosition = slot1:GetGenPos()
	end

	slot2_1.UpdateScale = function(slot0, slot1)
		slot2 = 1
		slot0.preCellTF = slot0.preCellTF or slot1

		if slot0.preCellTF.cell.row < slot1.cell.row or slot0.preCellTF.cell.column < slot1.cell.column then
			slot2 = 1
		elseif slot1.cell.row < slot0.preCellTF.cell.row or slot1.cell.column < slot0.preCellTF.cell.column then
			slot2 = -1
		end

		slot0._tf.localScale = Vector3(slot2, 1, 1)
	end

	slot2_1.ChangeAction = function(slot0_2, slot1, slot2_2)
		local slot3
		slot3 = slot0_2.SpineAnimUI

		slot3:SetActionCallBack(nil)

		slot3 = slot0_2.SpineAnimUI

		slot3:SetAction(slot1, 0)

		slot3 = slot0_2.SpineAnimUI

		slot3:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot0_2.SpineAnimUI:SetActionCallBack(nil)
				slot2_2()
			end
		end)
	end

	slot2_1.Dispose = function(slot0)
		slot0.SpineAnimUI:SetActionCallBack(nil)

		slot0.char.onMove = nil

		if slot0.timer then
			slot0.timer:Stop()

			slot0.timer = nil
		end
	end

	return slot2_1
end

slot0.SetUp = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5
	slot0_1.viewComponent = slot1
	slot3 = slot0_1.viewComponent._tf

	pg.DelegateInfo.New(slot0_1)

	slot0_1._tf = slot3
	slot0_1._go = go(slot3)
	slot0_1.models = {}
	slot4 = ipairs
	slot5 = slot0_1.requestList or {}

	for slot7, slot8 in slot4(slot5) do
		slot0_1._loader:CancelRequest(slot8)
	end

	slot0_1.requestList = {}

	parallelAsync({
		function (slot0_2)
			local slot5, slot1_2
			slot1_2 = Ship.New({
				configId = slot3_0,
				skin_id = slot4_0
			})
			slot5 = slot0_1._loader

			table.insert(slot0_1.requestList, slot5:GetSpineChar(slot1_2:getPrefab(), true, function (slot0)
				slot0_1.models[slot1_2.configId] = slot0

				slot0_2()
			end))
		end,
		function (slot0)
			onNextTick(slot0)
		end
	}, function ()
		slot0_1:setActivity(slot2_1)
		slot0_1:init()
		slot0_1:didEnter()
	end)
end

slot0.setActivity = function(slot0, slot1)
	local slot6, slot7
	slot0.activity = slot1
	slot0.useCount = slot0.activity.data1_list[2]
	slot5 = slot0.activity.data2_list[1]
	slot6 = slot0.activity.data2_list[2]
	slot7 = pg.TimeMgr.GetInstance()
	slot0.pos = slot0.activity.data2
	slot0.step = slot0.activity.data3
	slot0.effectId = slot0.activity.data4
	slot0.totalCnt = math.ceil((slot7:GetServerTime() - slot0.activity.data1) / 86400) * slot0.activity:getDataConfig("daily_time") + slot0.activity.data1_list[1]
	slot0.leftCount = slot0.totalCnt - slot0.useCount
	slot9 = slot1:getDataConfig("reward_time")
	slot0.nextredPacketStep = slot9 - slot0.useCount % slot9
	slot0.advanceTotalCnt = #slot1:getDataConfig("reward")
	slot0.isAdvanceRp = slot0.advanceTotalCnt - slot6 > 0
	slot0.leftAwardCnt = slot5 - slot6
	slot0.advanceRpCount = math.max(0, math.min(slot5, slot0.advanceTotalCnt) - slot6)
	slot0.commonRpCount = math.max(0, slot5 - slot0.advanceTotalCnt) - math.max(0, slot6 - slot0.advanceTotalCnt)
	slot0.leftDropShipCnt = 10 - (slot0.activity.data1_list[3] - 1)
end

slot0.NetActivity = function(slot0, slot1)
	slot0:setActivity(slot1)
	slot0:updateLeftCount()
	slot0:updateNextRedPacketStep()
end

slot0.init = function(slot0)
	slot0:blockAllEvent(false)

	slot0.bg = slot0._tf:Find("AD")
	slot0.mapCellTpl = slot0:getTpl("mapCell", slot0.bg)
	slot0.mapContainer = slot0.bg:Find("mapContainer")
	slot0.charTpl = slot0:getTpl("char", slot0.bg)
	slot0.startBtn = slot0.bg:Find("start")
	slot0.valueImg = slot0.bg:Find("value"):GetComponent(typeof(Image))
	slot0.leftcountLabel = slot0.bg:Find("leftcount"):GetComponent(typeof(Text))
	slot0.leftCountTF = slot0.bg:Find("leftcount/Text"):GetComponent(typeof(Text))
	slot0.nextRedPacketStepTF = slot0.bg:Find("nextRpStep/Text"):GetComponent(typeof(Text))
	slot0.commonRp = slot0.bg:Find("rp")
	slot0.commonAnim = slot0.commonRp:GetComponent(typeof(Animator))
	slot0.commonRpCnt = slot0.bg:Find("rp_text/Text"):GetComponent(typeof(Text))
	slot0.dropShipTxt = slot0._tf:Find("AD/drop_ship_text"):GetComponent(typeof(Text))
	slot0.helpBtn = slot0._tf:Find("AD/help")
	slot0.anim = slot0._tf:Find("AD/anim")

	setActive(slot0.anim, false)

	slot0.leftcountLabel.text = i18n("monopoly_left_count")
	slot0.advanceTag = slot0._tf:Find("AD/rp/sp")
	slot0.advanceLabel = slot0._tf:Find("AD/rp_text/sp")
	slot0.advancecLabel = slot0._tf:Find("AD/rp_text/label")
	slot0.advanceImage = slot0._tf:Find("AD/rp_text/sp_img")
	slot0.advanceTxt = slot0._tf:Find("AD/rp_text/sp_img/Text"):GetComponent(typeof(Text))
	slot0._loader = pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.updateNextRedPacketStep = function(slot0)
	slot0.nextRedPacketStepTF.text = slot0.nextredPacketStep
end

slot0.updateLeftCount = function(slot0)
	slot0.leftCountTF.text = slot0.leftCount

	slot0.commonAnim:SetInteger("count", slot0.leftAwardCnt)

	slot0.commonRpCnt.text = slot0.commonRpCount
end

slot0.updateValue = function(slot0, slot1)
	if slot1 ~= 0 then
		slot0.valueImg.sprite = LoadSprite("ui/activityuipage/monopoly_atlas", slot1)

		slot0.valueImg:SetNativeSize()
	end

	setActive(go(slot0.valueImg), slot1 ~= 0)
end

slot0.didEnter = function(slot0_1)
	setActive(slot0_1.startBtn, slot0_1.leftCount > 0)
	slot0_1:updateLeftCount()
	slot0_1:updateValue(0)
	slot0_1:updateNextRedPacketStep()

	slot0_1.mapVO = slot12_0(slot0_1.activity:getDataConfig("map"), slot0_1.pos)

	slot0_1:createMap(slot0_1.mapVO)
	slot0_1.mapVO:Init()
	slot0_1:checkState()
	onButton(slot0_1, slot0_1.startBtn, function ()
		if slot0_1.block then
			return
		end

		if slot0_1.leftCount <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

			return
		end

		slot0_1:startAction()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.commonRp, function ()
		if slot0_1.leftAwardCnt > 0 then
			slot0_1:emit(MonopolyPage.ON_AWARD)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_chunjie_monopoly.tip
		})
	end, SFX_PANEL)
end

slot0.blockAllEvent = function(slot0, slot1)
	slot0:emit(ActivityMainScene.LOCK_ACT_MAIN, slot1)

	slot0.block = slot1
end

slot0.triggerEvent = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5_1, slot6_1
	slot4 = slot0_1.mapVO
	slot4 = slot4:GetCell(slot1)
	slot5_1 = slot4:GetEvent(slot2)

	slot6_1 = function(slot0, slot1)
		if slot0 and slot0:ExistStory() then
			pg.NewStoryMgr.GetInstance():Play(slot0.config.story, slot1, true, true)
		else
			slot1()
		end
	end

	seriesAsync({
		function (slot0)
			slot6_1(slot5_1, slot0)
		end,
		function (slot0_2)
			local slot1_2
			slot1_2 = nil

			slot1_2 = function()
				local slot0
				if not slot5_1 or slot5_1:isEmpty() then
					slot0_2()

					return
				end

				slot0 = slot0_1

				slot0:emit(MonopolyPage.ON_TRIGGER, slot0_1.activity.id, function (slot0_4, slot1_4)
					local slot2
					if not slot0_4 or #slot0_4 == 0 then
						slot0_2()

						return
					end

					slot2 = slot0_1.mapVO

					slot2:UpdateCharPos(slot0_4, function ()
						slot5_1 = slot0_1.mapVO:GetCell(slot0_4[#slot0_4]):GetEvent(slot1_4)

						slot6_1(slot5_1, slot1_2)
					end, true)
				end)
			end

			slot1_2()
		end
	}, slot3)
end

slot0.checkState = function(slot0_1)
	local slot1, slot2_1
	slot1 = {}

	slot0_1:blockAllEvent(true)

	slot2_1 = slot0_1:getStrory()

	if slot2_1 then
		table.insert(slot1, function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot2_1, slot0)
		end)
	end

	if slot0_1.effectId ~= 0 then
		table.insert(slot1, function (slot0)
			slot0_1:triggerEvent(slot0_1.mapVO:GetPos(), slot0_1.effectId, slot0)
		end)
	end

	if slot0_1.step ~= 0 then
		table.insert(slot1, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(MonopolyPage.ON_MOVE, slot0_1.activity.id, function (slot0, slot1_3, slot2_3)
				local slot3
				if not slot1_3 or #slot1_3 == 0 then
					slot0_2()

					return
				end

				slot3 = slot0_1.mapVO

				slot3:UpdateCharPos(slot1_3, function ()
					slot0_1:triggerEvent(slot1_3[#slot1_3], slot2_3, slot0_2)
				end)
			end)
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:blockAllEvent(false)
	end)
end

slot0.startAction = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1.activity.id
	slot2_1 = 0

	slot3_1 = function(slot0_2)
		local slot1
		if slot2_1 == 0 then
			slot0_2()

			return
		end

		slot1 = slot0_1

		slot1:emit(MonopolyPage.ON_MOVE, slot1_1, function (slot0, slot1_3, slot2_3)
			local slot3
			if not slot1_3 or #slot1_3 == 0 then
				slot0_2()

				return
			end

			slot2_1 = slot0
			slot3 = slot0_1.mapVO

			slot3:UpdateCharPos(slot1_3, function ()
				slot0_1:triggerEvent(slot1_3[#slot1_3], slot2_3, slot0_2)
			end)
		end)
	end

	seriesAsync({
		function (slot0)
			setActive(slot0_1.startBtn, false)
			slot0_1:blockAllEvent(true)
			slot0_1:playerAnim(slot0)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(MonopolyPage.ON_START, slot1_1, function (slot0)
				slot2_1 = slot0

				slot0_1:updateValue(slot0)
				slot0_2()
			end)
		end,
		function (slot0)
			slot3_1(slot0)
		end,
		function (slot0)
			slot3_1(slot0)
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1:getStrory()

			if not slot1 then
				slot0()

				return
			end

			pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
		end
	}, function ()
		slot0_1:updateValue(0)
		slot0_1:blockAllEvent(false)
		setActive(slot0_1.startBtn, slot0_1.leftCount > 0)
	end)
end

slot0.getStrory = function(slot0)
	local slot4, slot1_1
	slot1_1 = slot0.useCount
	slot4 = _.detect(slot0.activity:getDataConfig("story") or {}, function (slot0)
		return slot0[1] == slot1_1
	end)

	if slot4 then
		return slot4[2]
	end

	return nil
end

slot0.createMap = function(slot0_1, slot1)
	slot0_1.charCard = nil
	slot0_1.cellTFs = {}

	slot1.onCreateCell = function(slot0)
		local slot2
		slot2 = slot13_0(cloneTplTo(slot0_1.mapCellTpl, slot0_1.mapContainer), slot0)

		slot2:UpdateStyle()

		slot0_1.cellTFs[slot0.index] = slot2
	end

	slot1.onCreateChar = function(slot0)
		local slot1
		slot1 = cloneTplTo(slot0_1.charTpl, slot0_1.mapContainer)

		setParent(slot0_1.models[slot0.ship.configId], slot1)

		slot0_1.charCard = slot14_0(slot1, slot0)

		slot0.onMove = function(slot0, slot1)
			local slot3
			slot3 = slot0_1.charCard

			slot3:Move(_.map(slot0, function (slot0)
				return slot0_1.cellTFs[slot0.index]
			end), slot1)
		end

		slot0.onUpdatePos = function(slot0)
			slot0_1.charCard:UpdatePos(slot0_1.cellTFs[slot0.index])
		end

		slot0.state.onActionUpdated = function(slot0, slot1)
			slot0_1.charCard:ChangeAction(slot0, slot1)
		end

		slot0.onJump = function(slot0, slot1)
			slot0_1.charCard:Jump(slot0_1.cellTFs[slot0.index], slot1)
		end
	end
end

slot0.playerAnim = function(slot0_1, slot1_1)
	setActive(slot0_1.anim, true)

	if slot0_1.timer then
		slot0_1.timer:Stop()
	end

	slot0_1.timer = Timer.New(function ()
		slot1_1()
		setActive(slot0_1.anim, false)
	end, 1.5, 1)

	slot0_1.timer:Start()
end

slot0.getTpl = function(slot0, slot1, slot2)
	slot3 = slot2:Find(slot1)

	slot3:SetParent(slot0._tf, false)
	SetActive(slot3, false)

	return slot3
end

slot0.Destroy = function(slot0)
	if slot0.requestList then
		slot1 = ipairs
		slot2 = slot0.requestList or {}

		for slot4, slot5 in slot1(slot2) do
			slot0._loader:CancelRequest(slot5)
		end

		slot0.requestList = nil
	end

	for slot4, slot5 in pairs(slot0.cellTFs) do
		slot5:Dispose()
	end

	slot0.charCard:Dispose()
	slot0.mapVO:Dispose()

	slot0.cellTFs = nil
	slot0.charCard = nil
	slot0.mapVO = nil

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	pg.DelegateInfo.Dispose(slot0)
end

slot0.emit = function(slot0, slot1, slot2, slot3)
	slot0.viewComponent:emit(slot1, slot2, slot3)
end

return slot0
