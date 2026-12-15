local slot2, slot0_0, slot1_0, slot3_0
slot0_0 = class("HeLanMainRePage", import("...base.BaseActivityPage"))
slot1_0 = 71132
slot2 = 5901
slot3_0 = 5901

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.bg = slot0._tf:Find("AD")
	slot0.btnList = slot0.bg:Find("btn_list")
	slot0.build_bgtime = slot0.bg:Find("btn_list/build/build_bgtime")
	slot0.build_time = slot0.bg:Find("btn_list/build/build_bgtime/time")
	slot0.shop_bgtime = slot0.bg:Find("btn_list/shop/shop_bgtime")
	slot0.shop_time = slot0.bg:Find("btn_list/shop/shop_bgtime/time")
	slot0.Manual = slot0.bg:Find("Manual")

	SetActive(slot0.build_bgtime, false)
	SetActive(slot0.shop_bgtime, false)
end

slot0_0.OnDataSetting = function(slot0)
	slot0.timeMgr = pg.TimeMgr.GetInstance()
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_ALBUM
		})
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
	local slot1, slot2, slot3, slot5, slot6, slot8, slot4_1, slot7_1
	slot1 = false
	slot2, slot3 = slot0_1.timeMgr:inTime(ShopConst.GetShopConfig(slot1_0).time)
	slot4_1 = nil

	if slot3 then
		slot4_1 = slot0_0:skinCommdityTimeStamps(slot0_1.timeMgr:Table2ServerTime(slot3))
	end

	slot5, slot6 = slot0_1.timeMgr:inTime(pg.activity_template[slot3_0].time)
	slot7_1 = 0

	if slot6 then
		slot7_1 = slot0_0:skinCommdityTimeStamps(slot0_1.timeMgr:Table2ServerTime(slot6))
	end

	if slot4_1 and slot4_1 ~= 0 then
		setActive(slot0_1.shop_bgtime, true)
		setText(slot0_1.shop_time, slot4_1)
	else
		setActive(slot0_1.shop_bgtime, false)
	end

	if slot7_1 and slot7_1 ~= 0 then
		setActive(slot0_1.build_bgtime, true)
		setText(slot0_1.build_time, i18n("tolovemainpage_build_countdown"))
	else
		setActive(slot0_1.build_bgtime, false)
	end

	slot8 = slot0_1.activity
	slot8 = slot8:getConfig("config_client")
	slot0_1.btnFuncList = {
		shop = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot4_1 == nil then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
			end)
		end,
		build = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot7_1 == nil then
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
				local slot1
				slot1 = pg.activity_template[slot0_1.activity.id].config_client.fightLinkActID

				if slot1 then
					slot0_1:emit(ActivityMediator.SKIP_ACTIVITY_MAP, slot1)
				else
					slot0_1:emit(ActivityMediator.BATTLE_OPERA)
				end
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
			return i18n("time_remaining_tip") .. slot5 .. i18n("word_hour")
		else
			slot6 = math.floor(slot3 / 60)

			if slot6 > 0 then
				return i18n("time_remaining_tip") .. slot6 .. i18n("word_minute")
			else
				return i18n("time_remaining_tip") .. slot3 .. i18n("word_second")
			end
		end
	end
end

return slot0_0
