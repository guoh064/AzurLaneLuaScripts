local slot0_0
slot0_0 = class("IslandMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.initBtn = function(slot0_1)
	slot0_0.super.initBtn(slot0_1)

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

			slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND)

			if slot1 and not slot1:isEnd() then
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SEA, {
					wraps = SixthAnniversaryIslandScene.SHOP
				})
			else
				slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
					mediator = SixthAnniversaryIslandShopMediator,
					viewComponent = SixthAnniversaryIslandShopLayer
				}))
			end
		end, SFX_PANEL)
	end

	slot0_1.btnFuncList.activity = function(slot0)
		onButton(slot0_1, slot0, function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

				return
			end

			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SEA)
		end, SFX_PANEL)
	end

	slot0_1.btnFuncList.mountain = function(slot0)
		onButton(slot0_1, slot0, function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

				return
			end

			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.ANNIVERSARY_ISLAND_BACKHILL_2023)
		end, SFX_PANEL)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot7, slot11
	for slot5, slot6 in pairs({
		shop = function ()
			slot1 = getProxy(ActivityProxy)

			return underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
				return slot0:getConfig("config_id") == 3
			end)
		end,
		activity = function ()
			return getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND)
		end,
		mountain = function ()
			return getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)
		end
	}) do
		slot7 = slot6()
		slot11 = slot5

		setButtonEnabled(slot0.btnList:Find(slot11), tobool(slot7 and not slot7:isEnd()))
	end
end

return slot0_0
