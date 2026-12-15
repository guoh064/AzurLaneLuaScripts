local slot0_0
slot0_0 = class("AprilFool2022Page", import("view.base.BaseActivityPage"))
slot0_0.Order = {
	1,
	3,
	2
}

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.selectIndex = 0
	slot0.stars = {}

	for slot4 = 1, 3 do
		slot0.stars[slot4] = slot0.bg:Find("Star" .. slot4)
	end

	slot0.clickIndex = 0
	slot0.btnBattle = slot0.bg:Find("Battle_btn")
end

slot0_0.OnDataSetting = function(slot0)
	local slot1
	slot1 = slot0.activity:getConfig("config_client")

	if type(slot1) == "table" and slot1[2] and type(slot1[2]) == "string" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1[2]) then
		pg.NewStoryMgr.GetInstance():Play(slot1[2], nil, true, true)
	end

	if slot0.activity.data2 == 0 and slot0.activity.data3 == 1 then
		slot0.activity.data3 = 0

		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 2,
			activity_id = slot0.activity.id
		})

		return true
	end

	if slot0.activity.data1 == 0 and slot0.activity:getConfig("config_client").autounlock <= pg.TimeMgr.GetInstance():GetServerTime() - slot0.activity:getStartTime() then
		slot0:emit(ActivityMediator.EVENT_OPERATION, {
			arg1 = 1,
			cmd = 1,
			activity_id = slot0.activity.id
		})

		return true
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1_1
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.btnBattle, function ()
		local slot1, slot0_2
		slot0_2 = slot0_1.activity
		slot0_2 = slot0_2:getConfig("config_client").stageid
		slot1 = slot0_1

		slot1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
			warnMsg = "bulin_tip_other3",
			stageId = slot0_2
		}, function ()
			local slot0, slot1
			if not pg.NewStoryMgr.GetInstance():IsPlayed(tostring(slot0_2), true) then
				pg.m02:sendNotification(GAME.STORY_UPDATE, {
					storyId = tostring(slot0_2)
				})
			end

			slot0 = getProxy(ActivityProxy)
			slot1 = slot0:getActivityById(slot0_1.activity.id)

			if slot1.data2 > 0 then
				return
			end

			slot1.data3 = 1

			slot0:updateActivity(slot1)
		end)
	end, SFX_PANEL)

	slot1_1 = function(slot0, slot1, slot2_2)
		local slot4
		slot4 = GetOrAddComponent(slot1, "ButtonEventExtend").onPointerDown

		pg.DelegateInfo.Add(slot0, slot4)
		slot4:RemoveAllListeners()
		slot4:AddListener(function ()
			local slot0
			if slot0_1.activity.data1 ~= 0 then
				return
			end

			slot0 = nil

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_2 ~= slot0_1.Order[slot0_1.clickIndex + 1] and "event:/ui/shibai" or "event:/ui/deng" .. slot0_1.clickIndex + 1)
		end)
	end

	table.Foreach(slot0_1.stars, function (slot0_2, slot1)
		onButton(slot0_1, slot1, function ()
			if slot0_1.activity.data1 ~= 0 then
				return
			end

			if slot0_2 ~= slot0_1.Order[slot0_1.clickIndex + 1] then
				slot0_1.clickIndex = 0

				slot0_1:OnUpdateFlush()

				return
			end

			slot0_1.clickIndex = slot0_1.clickIndex + 1

			slot0_1:OnUpdateFlush()

			if slot0_1.clickIndex < #slot0_1.Order then
				return
			end

			slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
				arg1 = 1,
				cmd = 1,
				activity_id = slot0_1.activity.id
			})
		end)
		slot1_1(slot0_1, slot1, slot0_2)
	end)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	slot0_0.super.OnUpdateFlush(slot0_1)
	setActive(slot0_1.btnBattle, slot0_1.activity.data1 ~= 0)
	SetCompomentEnabled(slot0_1.btnBattle, "Animator", slot0_1.activity.data2 == 0)
	table.Foreach(slot0_1.Order, function (slot0, slot1)
		setActive(slot0_1.stars[slot1]:Find("Effect"), slot0 <= slot0_1.clickIndex or slot0_1.activity.data1 ~= 0)
	end)
end

return slot0_0
