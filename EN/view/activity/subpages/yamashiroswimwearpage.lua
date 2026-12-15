slot0 = class("YamaShiroSwimwearPage", import(".TemplatePage.SkinTemplatePage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.goBtn = slot0._tf:Find("GoBtn")
	slot0.gotBtn = slot0._tf:Find("GotBtn")
	slot0.stepText = slot0._tf:Find("Step")
end

slot0.OnDataSetting = function(slot0)
	slot0.taskIDList = _.flatten(slot0.activity:getConfig("config_data"))

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot4
	slot1, slot2 = getActivityTask(slot0.activity)

	setText(slot0.stepText, table.indexof(slot0.taskIDList, slot1, 1))

	slot4 = slot2:getTaskStatus()

	setActive(slot0.goBtn, slot4 == 0 or slot4 == 1)
	setActive(slot0.gotBtn, slot4 == 2)
end

slot0.OnDestroy = function(slot0)
end

return slot0
