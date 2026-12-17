local slot0, slot1_0
slot0 = class("HolidayVillaWharfLayer", import("view.base.BaseUI"))
slot1_0 = pg.activity_holiday_trans

slot0.getUIName = function(slot0)
	return "HolidayVillaWharfUI"
end

slot0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.closeBtn = slot0._tf:Find("closeBtn")
	slot0.res = slot0._tf:Find("res")
	slot0.wharfResCount = slot0._tf:Find("frame/resNum")
	slot0.transportList = slot0._tf:Find("frame/transportList")
	slot0.transportCompletePage = slot0._tf:Find("transportCompletePage")

	setText(slot0._tf:Find("frame/nameBg/name"), i18n("holiday_tip_trans_tip"))
	setText(slot0._tf:Find("frame/resDesc"), i18n("holiday_tip_trans_get"))
end

slot0.didEnter = function(slot0_1)
	slot0_1:InitData()
	slot0_1:RefreshData()
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:Show()
	setActive(slot0_1.transportCompletePage, false)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.InitData = function(slot0)
	slot0.activityId = ActivityConst.HOLIDAY_ACT_ID
	slot0.taskActivityId = ActivityConst.HOLIDAY_TASK_ID
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.activity = slot0.activityProxy:getActivityById(slot0.activityId)
	slot0.transTaskIds = slot0.activity:getConfig("config_client").task_trans
end

slot0.RefreshData = function(slot0)
	slot0.activity = slot0.activityProxy:getActivityById(slot0.activityId)
end

slot0.Show = function(slot0)
	slot0:SetRes(slot0.res, {
		{
			66001,
			slot0.activity:getVitemNumber(66001)
		},
		{
			66002,
			slot0.activity:getVitemNumber(66002)
		},
		{
			66003,
			slot0.activity:getVitemNumber(66003)
		},
		{
			66004,
			slot0.activity:getVitemNumber(66004)
		}
	})

	slot6 = 66006

	setText(slot0.wharfResCount, slot0.activity:getVitemNumber(slot6))

	slot2 = true

	for slot6, slot7 in ipairs(slot0.transTaskIds) do
		if not slot0.taskProxy:getFinishTaskById(slot7) then
			slot2 = false

			break
		end
	end

	if not slot2 then
		setText(slot0._tf:Find("frame/desc"), i18n("holiday_tip_trans_desc1"))
		slot0:SetTransList(1)
	else
		setText(slot0._tf:Find("frame/desc"), i18n("holiday_tip_trans_desc2"))
		slot0:SetTransList(2)
	end
end

slot0.SetTransList = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0.transportList:Find("smallTransport")
	slot3 = slot0.transportList:Find("middleTransport")
	slot4 = slot0.transportList:Find("bigTransport")
	slot5 = slot0.transportList:Find("touristTransport")

	setActive(slot2, slot1 == 1)
	setActive(slot3, slot1 == 1)
	setActive(slot4, slot1 == 1)
	setActive(slot5, slot1 == 2)

	if slot1 == 1 then
		slot0:SetTransport(slot2, slot1_0[1])
		slot0:SetTransport(slot3, slot1_0[2])
		slot0:SetTransport(slot4, slot1_0[3])
	elseif slot1 == 2 then
		slot0:SetTransport(slot5, slot1_0[4])
	end
end

slot0.SetTransport = function(slot0_1, slot1, slot2_1)
	local slot5, slot4_1
	setText(slot1:Find("name"), slot2_1.name)
	LoadImageSpriteAsync(slot2_1.icon, "", slot1:Find("picture"))

	slot4_1 = slot0_1.taskProxy:getTaskById(slot2_1.cost_task_id):getConfig("target_id_2")[1][2]

	setText(slot1:Find("resConsume"), slot4_1)

	slot5 = Clone(slot2_1.award)

	for slot9, slot10 in ipairs(slot5) do
		table.remove(slot10, 1)
	end

	slot0_1:SetRes(slot1:Find("awards"), slot5)
	onButton(slot0_1, slot1, function ()
		if slot0_1.activity:getVitemNumber(66006) < slot4_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("holiday_tip_trans_not"))

			return
		end

		slot0_1.doingTransCfg = slot2_1

		slot0_1:emit(HolidayVillaWharfMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
			slot2_1.cost_task_id
		})
	end, SFX_PANEL)
end

slot0.SetRes = function(slot0, slot1, slot2)
	local slot14
	for slot6 = 0, slot1.childCount - 1 do
		setActive(slot1:GetChild(slot6), false)
	end

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot7[1]
		slot9 = slot7[2]

		for slot13 = 0, slot1.childCount - 1 do
			slot14 = slot1:GetChild(slot13)

			if slot14.name == tostring(slot8) then
				setActive(slot14, true)
				setText(slot14:Find("Text"), slot9)
			end
		end
	end
end

slot0.ShowCompletePage = function(slot0_1)
	local slot1, slot2, slot4
	setActive(slot0_1.transportCompletePage, true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1.transportCompletePage)

	slot2 = slot0_1.transportCompletePage

	SetAction(slot2:Find("ani"), "normal" .. slot0_1.doingTransCfg.id, false)

	slot2 = slot0_1.transportCompletePage

	setText(slot2:Find("desc/Text"), slot0_1.doingTransCfg.result_desc)

	slot2 = slot0_1.transportCompletePage

	setActive(slot2:Find("desc/triangle"), false)

	slot2 = slot0_1.transportCompletePage
	slot1 = GetOrAddComponent(slot2:Find("desc/Text"), typeof(Typewriter))

	slot1:setSpeed(0.05)

	slot1.endFunc = function()
		setActive(slot0_1.transportCompletePage:Find("desc/triangle"), true)
	end

	slot1:Play()

	slot4 = slot0_1.transportCompletePage

	onButton(slot0_1, slot4:Find("bg"), function ()
		setActive(slot0_1.transportCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.transportCompletePage, slot0_1._tf)

		if not slot0_1.hasShowedAwards and #slot0_1.awards > 0 then
			slot0_1.hasShowedAwards = true

			slot0_1:emit(BaseUI.ON_ACHIEVE, slot0_1.awards)
		end
	end, SFX_CANCEL)

	slot4 = slot0_1.transportCompletePage

	onButton(slot0_1, slot4:Find("desc"), function ()
		setActive(slot0_1.transportCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.transportCompletePage, slot0_1._tf)

		if not slot0_1.hasShowedAwards and #slot0_1.awards > 0 then
			slot0_1.hasShowedAwards = true

			slot0_1:emit(BaseUI.ON_ACHIEVE, slot0_1.awards)
		end
	end, SFX_CANCEL)
end

slot0.SetAwardsShow = function(slot0, slot1)
	slot0.awards = slot1
	slot0.hasShowedAwards = false
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.onBackPressed = function(slot0)
	if isActive(slot0.transportCompletePage) then
		setActive(slot0.transportCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.transportCompletePage, slot0._tf)

		if not slot0.hasShowedAwards and #slot0.awards > 0 then
			slot0.hasShowedAwards = true

			slot0:emit(BaseUI.ON_ACHIEVE, slot0.awards)
		end

		return
	end

	slot0:closeView()
end

return slot0
