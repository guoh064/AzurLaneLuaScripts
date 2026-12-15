local slot0_0
slot0_0 = class("DormSignPage", import("view.base.BaseActivityPage"))

slot0_0.getResource = function(slot0)
	return {
		"ui/activityuipage/dormsignpage_atlas"
	}
end

slot0_0.getUIName = function(slot0)
	return "DormSignPage"
end

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.items:Find("tpl"))
	slot0.goBtn = slot0.bg:Find("btn_go")
	slot0.lockTF = slot0.bg:Find("lock")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.actTaskProxy = getProxy(ActivityTaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskConfig = pg.task_data_template
end

slot0_0.UpdateTaskData = function(slot0_1)
	local slot1
	slot1 = slot0_1.actTaskProxy
	slot0_1.taskVOs = slot1:getTaskById(slot0_1.activity.id)
	slot1 = slot0_1.actTaskProxy
	slot0_1.finishTaksVOs = slot1:getFinishTaskById(slot0_1.activity.id)
	slot0_1.taskDic = {}

	_.each(slot0_1.taskVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
	_.each(slot0_1.finishTaksVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot8
		if slot0 == UIItemList.EventInit then
			local slot4_2, slot6_2
			slot3 = slot1 + 1
			slot4_2 = slot0_1.taskGroup[slot3]
			slot5 = slot2:Find("item")
			slot6_2 = Drop.Create(slot0_1.taskConfig[slot4_2].award_display[1])

			if slot3 > 1 then
				updateDrop(slot5, slot6_2)
			end

			onButton(slot0_1, slot2, function ()
				if slot0_1.taskDic[slot4_2] and slot0_1.taskDic[slot4_2]:getTaskStatus() == 1 and not slot0_1.taskDic[slot4_2]:isOver() then
					slot0_1:emit(ActivityMediator.ON_ACTIVITY_TASK_SUBMIT, {
						activityId = slot0_1.activity.id,
						id = slot4_2
					})
				else
					slot0_1:emit(BaseUI.ON_DROP, slot6_2)
				end
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot5 = slot0_1.taskDic[slot0_1.taskGroup[slot1 + 1]]
			slot8 = slot2

			setActive(slot2.Find(slot8, "got"), slot5 and slot5:isOver())

			slot8 = slot2

			setActive(slot2.Find(slot8, "tip"), slot5 and slot5:getTaskStatus() == 1 and not slot5:isOver())
		end
	end)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.DORM3DSELECT)
	end, SFX_PANEL)

	slot1 = pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "SelectDorm3DMediator")

	setActive(slot0_1.goBtn, slot1)
	setActive(slot0_1.lockTF, not slot1)
	setActive(slot0_1.goBtn:Find("tip"), slot0_0.IsShowGoRed())
	PlayerPrefs.SetString("DormSignPage", slot0_0.GetDate())
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateTaskData()
	slot0.uilist:align(#slot0.taskGroup)
end

slot0_0.GetDate = function()
	return pg.TimeMgr.GetInstance():STimeDescC(pg.TimeMgr.GetInstance():GetServerTime(), "%Y/%m/%d")
end

slot0_0.IsShowRed = function()
	return slot0_0.IsShowGoRed() or slot0_0.IsShowAwardRed()
end

slot0_0.IsShowGoRed = function()
	return PlayerPrefs.GetString("DormSignPage", "") ~= slot0_0.GetDate()
end

slot0_0.IsShowAwardRed = function()
	slot0 = getProxy(ActivityTaskProxy)

	return _.any(slot0:getTaskById(ActivityConst.DORM_SIGN_ID), function (slot0)
		return slot0:getTaskStatus() == 1
	end)
end

slot0_0.GetBgParams = function(slot0)
	return slot0.bg:Find("bg"), "ui/activityuipage/dormsignpage_atlas", "bg"
end

return slot0_0
