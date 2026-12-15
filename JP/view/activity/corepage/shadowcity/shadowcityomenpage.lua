local slot0_0
slot0_0 = class("ShadowCityOmenPage", import("view.activity.CorePage.OutPost.OutPostOmenPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.dayTF = slot0.bg:Find("total_progress/day")
	slot0.maxDayTF = slot0.bg:Find("total_progress/max_day")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.btnDetail = slot0.bg:Find("btn_detail")
	slot0.txtDetail = slot0.btnDetail:Find("detail")
	slot0.btnStory = slot0.bg:Find("btn_story")
	slot0.taskWindow = ShadowCityOmenTaskWindow.New(slot0._tf, slot0.event)

	setActive(slot0.item, false)

	slot0.progressLabel = slot0.bg:Find("total_progress/label")

	setText(slot0.progressLabel, i18n("Outpost_20250904_Progress"))
	setText(slot0.txtDetail, i18n("Outpost_20260514_Detail"))
end

slot0_0.GetProgressColor = function(slot0)
	return "#25A1FF", "#393A3C"
end

slot0_0.UpdateTask = function(slot0, slot1, slot2)
	local slot4, slot5
	slot0_0.super.UpdateTask(slot0, slot1, slot2)

	slot4 = slot0.taskGroup[slot0.nday][slot1 + 1]
	slot5 = slot0.taskProxy:getTaskById(slot4)
	slot5 = slot5 or slot0.taskProxy:getFinishTaskById(slot4)

	changeToScrollText(slot2:Find("description"), slot5:getConfig("desc"))
end

slot0_0.PlayStory = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.activity
	slot1_1 = slot1_1:getConfig("config_client").story
	slot2_1 = 1
	slot3 = pg.NewStoryMgr.GetInstance()

	slot3:Play(slot1_1[slot0_1.nday][slot2_1], function ()
		slot2_1 = slot2_1 + 1

		if slot1_1[slot0_1.nday][slot2_1] then
			pg.NewStoryMgr.GetInstance():Play(slot1_1[slot0_1.nday][slot2_1])
		end
	end)
end

return slot0_0
