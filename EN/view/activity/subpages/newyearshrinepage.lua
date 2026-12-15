local slot0_0
slot0_0 = class("NewYearShrinePage", import("...base.BaseActivityPage"))
slot0_0.MAX_COUNT = 7
slot0_0.GO_MINI_GAME_ID = 34
slot0_0.GO_BACKHILL_SCENE = SCENE.NEWYEAR_BACKHILL_2022

slot0_0.OnInit = function(slot0)
	slot0.progressTpl = slot0._tf:Find("ProgressTpl")
	slot0.progressTplContainer = slot0._tf:Find("ProgressList")
	slot0.progressUIItemList = UIItemList.New(slot0.progressTplContainer, slot0.progressTpl)
	slot0.countText = slot0._tf:Find("CountText")
	slot1 = slot0._tf:Find("Award")
	slot0.lockTF = slot1:Find("Unlock")
	slot0.getBtn = slot1:Find("Achieve")
	slot0.gotTag = slot1:Find("Got")
	slot0.goBtn = slot0._tf:Find("GoBtn")
end

slot0_0.OnDataSetting = function(slot0)
	local slot1, slot7
	slot0.isAchieved = slot0.activity.data1
	slot0.playCount = slot0.activity.data2
	slot0.startTimestamp = slot0.activity.data3
	slot0.dayFromStart = pg.TimeMgr.GetInstance():DiffDay(slot0.startTimestamp, pg.TimeMgr.GetInstance():GetServerTime()) + 1
	slot0.curDay = math.clamp(slot0.dayFromStart, 1, slot0_0.MAX_COUNT)
	slot0.storyIDTable = {}
	slot1 = slot0.activity:getConfig("config_client").story

	if slot1 then
		for slot5, slot6 in ipairs(slot1) do
			slot7 = slot6[1]

			if slot7 then
				slot0.storyIDTable[slot5] = slot7
			end
		end
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = math.clamp(slot0_1.playCount, 0, slot0_0.MAX_COUNT)

	setText(slot0_1.countText, slot1_1)

	slot2_1 = slot0_1.progressUIItemList

	slot2_1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot3 = slot2:Find("Achieve")
			slot4 = slot2:Find("Unlock")

			setActive(slot2:Find("Lock"), slot1 > slot0_1.curDay)

			if slot1 <= slot0_1.curDay then
				setActive(slot3, slot1 <= slot1_1)
				setActive(slot4, slot1_1 < slot1)
			else
				setActive(slot3, false)
				setActive(slot4, true)
			end
		end
	end)

	slot2_1 = slot0_1.progressUIItemList

	slot2_1:align(slot0_0.MAX_COUNT)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot0_0.MAX_COUNT <= slot0_1.curDay and slot0_0.MAX_COUNT <= slot0_1.playCount and slot0_1.isAchieved <= 0 then
			slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.activity.id
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot0_0.GO_MINI_GAME_ID, {
			callback = function ()
				local slot0
				slot0 = Context.New()

				SCENE.SetSceneInfo(slot0, slot0_0.GO_BACKHILL_SCENE)
				getProxy(ContextProxy):PushContext2Prev(slot0)
			end
		})
	end, SFX_PANEL)

	slot2_1 = {}
	slot3_1 = pg.NewStoryMgr.GetInstance()
	slot4 = math.clamp(slot0_1.playCount, 0, slot0_0.MAX_COUNT)

	for slot8 = 1, slot0_0.MAX_COUNT do
		local slot9_1
		slot9_1 = slot0_1.storyIDTable[slot8]

		if slot9_1 and slot8 <= slot0_1.curDay and slot8 <= slot4 then
			table.insert(slot2_1, function (slot0)
				slot3_1:Play(slot9_1, slot0)
			end)
		end
	end

	seriesAsync(slot2_1, function ()
		print("play story done,count:", #slot2_1)
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	setActive(slot0.gotTag, slot0.isAchieved > 0)

	if slot0_0.MAX_COUNT <= slot0.curDay and slot0_0.MAX_COUNT <= slot0.playCount and slot0.isAchieved <= 0 then
		setActive(slot0.lockTF, false)
		setActive(slot0.getBtn, true)
		triggerButton(slot0.getBtn)
	elseif slot0.isAchieved > 0 then
		setActive(slot0.lockTF, false)
		setActive(slot0.getBtn, true)
	else
		setActive(slot0.lockTF, true)
		setActive(slot0.getBtn, false)
	end
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.IsTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(pg.activity_const.NEWYEAR_SHRINE_PAGE_ID.act_id)

	if slot0 and not slot0:isEnd() then
		return math.clamp(slot0.data2, 0, slot0_0.MAX_COUNT) < math.clamp(pg.TimeMgr.GetInstance():DiffDay(slot0.data3, pg.TimeMgr.GetInstance():GetServerTime()) + 1, 1, slot0_0.MAX_COUNT)
	end
end

return slot0_0
