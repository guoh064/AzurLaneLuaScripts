local slot0_0
slot0_0 = class("AnniversaryNineMainPage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.AD = slot0._tf:Find("AD")
	slot0.btnGo = slot0.AD:Find("title/btn_act")
	slot0.btnManual = slot0.AD:Find("TopPage/top/manual")
	slot0.Txtmanual = slot0.btnManual:Find("Text")
	slot0.redPoint = slot0.btnGo:Find("red_point")
	slot0.redMalPoint = slot0.btnManual:Find("tip")
end

slot0_0.OnFirstFlush = function(slot0_1)
	if slot0_1:GetMallActOpen() then
		onButton(slot0_1, slot0_1.btnGo, function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MALL_MAP)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot0_1.btnGo, function ()
			slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
				mediator = MallAwardMediator,
				viewComponent = MallAwardLayer,
				data = {
					awardHandledByParent = true,
					onExit = function ()
						slot0_1:refreshRed()
					end
				}
			}))
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.btnManual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = FujinBayMedalAlbumView
		}))
	end, SFX_PANEL)
	setText(slot0_1.Txtmanual, i18n("anniversary_nine_main_page"))
	slot0_1:refreshRed()
end

slot0_0.GetMallActOpen = function(slot0)
	local slot1, slot2
	slot1 = slot0.coreActivityUI
	slot2 = slot1
	slot1 = slot1.GetActivityIdByPageClass(slot2, "AnniversaryNineGamePage")
	slot2 = slot1 and getProxy(ActivityProxy):getActivityById(slot1)

	return slot2 ~= nil and not slot2:isEnd()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:refreshRed()
end

slot0_0.refreshRed = function(slot0)
	local slot1, slot2
	setActive(slot0.redPoint, slot0_0.IsMallAwardTip())

	slot1, slot2 = slot0_0.GetFujinBayMedalTaskCount()

	setActive(slot0.redMalPoint, slot2 > 0)
end

slot0_0.IsShowReminder = function(slot0)
	return slot0_0.IsTip()
end

slot0_0.IsMallAwardTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)

	if not slot0 or slot0:isEnd() then
		return false
	end

	return MallAwardLayer.IsAwardTip() or MallAwardLayer.IsInputTip() or MallAwardLayer.IsTaskTip()
end

slot0_0.IsTip = function()
	return slot0_0.IsMallAwardTip() or slot0_0.IsFujinBayMedalTaskTip()
end

slot0_0.IsFujinBayMedalTaskTip = function()
	local slot0, slot1
	slot0, slot1 = slot0_0.GetFujinBayMedalTaskCount()

	return slot1 > 0
end

slot0_0.GetFujinBayMedalTaskCount = function()
	local slot1, slot4, slot5, slot6, slot10, slot13, slot14
	slot1 = pg.activity_medal_group[FujinBayMedalAlbumView.GROUP_ID]
	slot2 = slot1 and slot1.activity_link or {}
	slot3 = nil

	for slot7, slot8 in ipairs(slot2) do
		slot10 = getProxy(ActivityProxy):getActivityById(slot8[2])

		if slot10 and not slot10:isEnd() then
			slot3 = slot8[3]

			break
		end
	end

	if not slot3 then
		return 0, 0, 0
	end

	slot4 = getProxy(TaskProxy)
	slot5 = 0
	slot6 = 0
	slot7 = #slot3

	for slot11, slot12 in ipairs(slot3) do
		slot13 = slot4:getTaskById(slot12)
		slot13 = slot13 or slot4:getFinishTaskById(slot12)

		if slot13 then
			slot14 = slot13:getTaskStatus()

			if slot14 == 1 then
				slot6 = slot6 + 1
				slot5 = slot5 + 1
			elseif slot14 == 2 then
				slot5 = slot5 + 1
			end
		end
	end

	return slot5, slot6, slot7
end

return slot0_0
