local slot0_0, slot1_0, slot2_0
slot0_0 = class("MapBuilderSSSS", import(".MapBuilderNormal"))
slot1_0 = "ssss_buttons"

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESSSS
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = PoolMgr.GetInstance()

	slot1:GetUI(slot1_0, false, function (slot0)
		slot0_1.buttons = slot0
	end)

	slot1 = slot0_1._parentTf
	slot0_1.mainLayer = slot1:Find("main")
	slot1 = slot0_1._parentTf
	slot0_1.rightChapter = slot1:Find("main/right_chapter/event_btns/BottomList")
	slot1 = slot0_1._parentTf
	slot0_1.leftChapter = slot1:Find("main/left_chapter/buttons")
	slot1 = tf(slot0_1.buttons)
	slot0_1.challengeBtn = slot1:Find("btn_challenge")
	slot1 = tf(slot0_1.buttons)
	slot0_1.missionBtn = slot1:Find("btn_mission")

	onButton(slot0_1, slot0_1.challengeBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelUIConst.SWITCH_ACT_MAP, Map.ACTIVITY_HARD)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.missionBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_GO_TO_TASK_SCENE, {
			page = TaskScene.PAGE_TYPE_ACT
		})
	end, SFX_PANEL)
	setParent(slot0_1.buttons, slot0_1.mainLayer)
end

slot0_0.OnHide = function(slot0)
	setParent(slot0.challengeBtn, slot0.buttons)
	setParent(slot0.missionBtn, slot0.buttons)
	setActive(slot0.buttons, false)
	slot0_0.super.OnHide(slot0)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.buttons, true)
	setParent(slot0.challengeBtn, slot0.leftChapter)
	slot0.challengeBtn:SetSiblingIndex(5)
	setParent(slot0.missionBtn, slot0.rightChapter)
	slot0.missionBtn:SetSiblingIndex(0)
end

slot2_0 = {
	18993,
	18994,
	18995,
	18996,
	18997
}

slot0_0.UpdateButtons = function(slot0)
	local slot1, slot2, slot4
	slot0_0.super.UpdateButtons(slot0)

	slot1 = slot0.data:getConfig("type")

	setActive(slot0.sceneParent.actEliteBtn, false)
	setActive(slot0.challengeBtn, slot1 ~= Map.ACTIVITY_HARD)
	setActive(slot0.missionBtn, slot1 == Map.ACTIVITY_HARD)

	if slot1 == Map.ACTIVITY_HARD then
		slot2 = _.any(slot2_0, function (slot0)
			return tobool(getProxy(TaskProxy):getTaskById(slot0))
		end)

		setActive(slot0.missionBtn, slot2)

		if slot2 then
			slot4 = slot0.missionBtn

			setActive(slot4:Find("Tip"), _.any(slot2_0, function (slot0)
				local slot1, slot2
				slot1 = getProxy(TaskProxy)
				slot2 = slot1
				slot1 = slot1.getTaskById(slot2, slot0)

				return slot1 and slot1:isFinish()
			end))
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	PoolMgr.GetInstance():ReturnUI(slot1_0, slot0.buttons)
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
