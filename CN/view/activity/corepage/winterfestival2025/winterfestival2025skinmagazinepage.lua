local slot0_0
slot0_0 = class("WinterFestival2025SkinMagazinePage", import("view.activity.CorePage.CorSkinMagazineTemplatePage"))
slot0_0.EXPAND_WIDTH = 761
slot0_0.CLOSE_WIDTH = 164
slot0_0.DURATION_PARAMETER = 2500

slot0_0.OnFirstFlush = function(slot0)
	local slot1, slot7, slot8, slot9, slot10
	slot0_0.super.OnFirstFlush(slot0)

	for slot4, slot5 in ipairs(slot0.taskList) do
		slot7 = slot0.items:GetChild(slot4 - 1):Find("got_short")

		setActive(slot0.items:GetChild(slot4 - 1):Find("got"), false)
		setActive(slot7, false)
	end

	slot1 = slot0.activity:getConfig("config_client").story

	for slot5, slot6 in ipairs(slot0.taskList) do
		slot7 = slot0.taskProxy:getFinishTaskById(slot6)

		if slot7 and slot7:getTaskStatus() == 2 and checkExist(slot1, {
			slot5
		}, {
			1
		}) then
			slot8 = slot1[slot5][1]
			slot9, slot10 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot8)

			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot8
			})
		end
	end
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot8, slot9, slot11, slot12
	slot1 = 0
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_1.taskList) do
		slot2[slot7] = tobool(slot0_1.taskProxy:getFinishTaskById(slot7))

		if slot2[slot7] then
			slot1 = slot1 + 1
		end

		slot8 = slot0_1.items:GetChild(slot6 - 1):Find("got")
		slot9 = slot0_1.items:GetChild(slot6 - 1):Find("got_short")
		slot11 = slot9:GetComponent(typeof(DftAniEvent))

		slot12 = function()
			local slot0
			slot0 = slot0_1.activity:getConfig("config_client").story

			for slot4, slot5 in ipairs(slot0_1.taskList) do
				if slot0_1.taskProxy:getFinishTaskById(slot5) and checkExist(slot0, {
					slot4
				}, {
					1
				}) then
					playStory(slot0[slot4][1])
				end
			end
		end

		slot8:GetComponent(typeof(DftAniEvent)):SetEndEvent(slot12)
		slot11:SetEndEvent(slot12)

		if slot0_1.index == slot6 then
			setActive(slot8, slot2[slot7])
			setActive(slot9, false)
		else
			setActive(slot8, false)
			setActive(slot9, slot2[slot7])
		end
	end

	if slot0_1.usedCnt ~= slot1 then
		slot0_1.usedCnt = slot1
		slot3 = slot0_1.activity
		slot3.data1 = slot0_1.usedCnt

		getProxy(ActivityProxy):updateActivity(slot3)
	end

	slot0_1:RefreshData()
	setText(slot0_1.countTf, slot0_1.remainCnt)

	slot3 = slot2[slot0_1.taskList[slot0_1.index]]

	setActive(slot0_1.awardTf:Find("got"), slot3)
	setActive(slot0_1.awardTf:Find("get"), slot0_1.remainCnt > 0 and not slot3)
end

return slot0_0
