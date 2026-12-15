slot0 = class("FlandreTecCatchupPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.itemTF = slot0.bg:Find("Award")
	slot0.sliderTF = slot0.bg:Find("Slider")
	slot0.progressText = slot0.bg:Find("Progress")
	slot0.goBtn = slot0.bg:Find("GoBtn")
	slot0.finishBtn = slot0.bg:Find("FinishBtn")
end

slot0.OnDataSetting = function(slot0)
	slot0.curCount = slot0.activity.data1
	slot0.maxCount = pg.activity_event_blueprint_catchup[slot0.activity:getConfig("config_id")].obtain_max
	slot0.itemID = slot0.activity:getConfig("config_client").itemid
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1_1
	slot1_1 = {
		type = DROP_TYPE_ITEM,
		id = slot0_1.itemID
	}

	updateDrop(slot0_1.itemTF, slot1_1)
	onButton(slot0_1, slot0_1.itemTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot1_1)
	end, SFX_PANEL)
	setSlider(slot0_1.sliderTF, 0, slot0_1.maxCount, slot0_1.curCount)
	setText(slot0_1.progressText, slot0_1.curCount .. "/" .. slot0_1.maxCount)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TECHNOLOGY)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1
	slot1 = slot0.maxCount <= slot0.curCount

	setActive(slot0.goBtn, not slot1)

	if slot0.finishBtn then
		setActive(slot0.finishBtn, slot1)
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
