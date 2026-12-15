local slot2, slot0_0, slot1_0, slot3_0
slot0_0 = class("ZengKeMainPage", import("...base.BaseActivityPage"))
slot1_0 = 71151
slot2 = 50013
slot3_0 = 50013

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.bg = slot0:findTF("AD")
	slot0.btnList = slot0:findTF("btn_list", slot0.bg)
	slot0.build_bgtime = slot0.bg:Find("btn_list/build/build_bgtime")
	slot0.build_time = slot0.bg:Find("btn_list/build/build_bgtime/time")
	slot0.shop_bgtime = slot0.bg:Find("btn_list/shop/shop_bgtime")
	slot0.shop_time = slot0.bg:Find("btn_list/shop/shop_bgtime/time")
	slot0.Manual = slot0.bg:Find("Manual")

	SetActive(slot0.build_bgtime, false)
	SetActive(slot0.shop_bgtime, false)
end

slot0_0.findTF = function(slot0, slot1, slot2)
	return findTF(slot2 or slot0._tf, slot1)
end

slot0_0.OnDataSetting = function(slot0)
	slot0.timeMgr = pg.TimeMgr.GetInstance()
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = CamouflageCityMedalAlbumView
		}))
	end)
	slot0_1:updateUI()
	eachChild(slot0_1.btnList, function (slot0)
		slot0_1.btnFuncList[slot0.name](slot0)
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:updateUI()
end

slot0_0.updateUI = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot7, slot8, slot9, slot3_1, slot6_1
	slot1, slot2 = slot0_1.timeMgr:inTime(ShopConst.GetShopConfig(slot1_0).time)
	slot3_1 = nil

	if slot2 then
		slot5 = slot0_0
		slot6_1 = slot5
		slot3_1 = slot5.skinCommdityTimeStamps(slot6_1, slot0_1.timeMgr:Table2ServerTime(slot2))
	end

	setActive(slot0_1.shop_bgtime, slot3_1 and slot3_1 ~= 0)
	setText(slot0_1.shop_time, slot3_1)

	slot4, slot5 = slot0_1.timeMgr:inTime(pg.activity_template[slot3_0].time)
	slot6_1 = nil

	if slot5 then
		slot8 = slot0_0
		slot9 = slot8
		slot6_1 = slot8.skinCommdityTimeStamps(slot9, slot0_1.timeMgr:Table2ServerTime(slot5))
	end

	setActive(slot0_1.build_bgtime, slot6_1 and slot6_1 ~= 0)
	setText(slot0_1.build_time, i18n("tolovemainpage_build_countdown"))

	slot7 = slot0_1.activity:getConfig("config_client")
	slot0_1.btnFuncList = {
		shop = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot3_1 == nil then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
			end)
		end,
		build = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot6_1 == nil then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
					page = BuildShipScene.PAGE_BUILD,
					projectName = BuildShipScene.PROJECTS.ACTIVITY
				})
			end)
		end,
		fight = function (slot0)
			onButton(slot0_1, slot0, function ()
				slot0_1:emit(ActivityMediator.ON_BOSSRUSH_MAP)
			end)
		end
	}
end

slot0_0.skinCommdityTimeStamps = function(slot0, slot1)
	local slot3, slot5, slot6
	slot3 = math.max(slot1 - pg.TimeMgr.GetInstance():GetServerTime(), 0)

	if math.floor(slot3 / 86400) > 0 then
		return 0
	else
		slot5 = math.floor(slot3 / 3600)

		if slot5 > 0 then
			return slot5 .. i18n("word_hour")
		else
			slot6 = math.floor(slot3 / 60)

			if slot6 > 0 then
				return slot6 .. i18n("word_minute")
			else
				return slot3 .. i18n("word_second")
			end
		end
	end
end

return slot0_0
