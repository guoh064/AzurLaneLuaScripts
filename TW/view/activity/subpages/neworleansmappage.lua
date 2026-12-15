slot0 = class("NewOrleansMapPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("item")
	slot0.itemMask = slot0.item:Find("icon_mask")
	slot0.gotaskBtn = slot0.bg:Find("gotask")
	slot0.gobattleBtn = slot0.bg:Find("gobattle")
end

slot0.OnDataSetting = function(slot0)
	slot0.taskIDList = _.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskProxy = getProxy(TaskProxy)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.gobattleBtn, function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityById(pg.activity_const.NEW_ORLEANS_Map_BATTLE.act_id)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gotaskBtn, function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityById(pg.activity_const.NEW_ORLEANS_Map_BATTLE.act_id)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5_1
	slot1 = slot0_1:findCurTaskIndex()
	slot2 = slot0_1.taskIDList[#slot0_1.taskIDList]
	slot3 = slot0_1.taskProxy:getTaskVO(slot2)
	slot3 = slot3 or Task.New({
		id = slot2
	})
	slot0_1.curTaskVO = slot3
	slot4 = slot3:getConfig("award_display")[1]
	slot5_1 = {
		type = slot4[1],
		id = slot4[2],
		count = slot4[3]
	}

	updateDrop(slot0_1.item, slot5_1)
	onButton(slot0_1, slot0_1.item, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)
	setActive(slot0_1.itemMask, slot3:getTaskStatus() == 2)
end

slot0.OnDestroy = function(slot0)
end

slot0.findCurTaskIndex = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0.taskIDList) do
		if slot0.taskProxy:getTaskVO(slot6):getTaskStatus() <= 1 then
			slot1 = slot5

			break
		elseif slot5 == #slot0.taskIDList then
			slot1 = slot5
		end
	end

	return slot1
end

return slot0
