local slot0_0
slot0_0 = class("HolidayVillaIslandMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.initBtn = function(slot0_1)
	local slot1
	slot0_0.super.initBtn(slot0_1)

	slot1 = slot0_1.bg
	slot0_1.Manual = slot1:Find("Manual")

	slot0_1.btnFuncList.shop = function(slot0)
		onButton(slot0_1, slot0, function ()
			local slot0, slot1
			slot1 = getProxy(ActivityProxy)
			slot0 = underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
				return slot0:getConfig("config_id") == 3
			end)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

				return
			end

			slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
				mediator = HolidayVillaShopMediator,
				viewComponent = HolidayVillaShopLayer
			}))
		end, SFX_PANEL)
	end

	slot0_1.btnFuncList.activity = function(slot0)
		onButton(slot0_1, slot0, function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.HOLIDAY_ACT_PRE_ID)

			if slot0.data3 >= 5 then
				if getProxy(TaskProxy):getTaskVO(underscore.flatten(slot0:getConfig("config_data"))[slot0.data3]):getTaskStatus() == 2 then
					slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.HOLIDAY_VILLA_MAP)
				else
					slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, ActivityConst.HOLIDAY_ACT_PRE_ID)
				end
			else
				slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, ActivityConst.HOLIDAY_ACT_PRE_ID)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = HolidayVillaMedalAlbumView
		}))
	end, SFX_PANEL)
end

return slot0_0
