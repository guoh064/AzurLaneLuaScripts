local slot2, slot3, slot0_0, slot1_0
slot0_0 = class("TrinidadMainPage", import("...base.BaseActivityPage"))
slot1_0 = 71136
slot2 = 5941
slot3 = 5941

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0:findTF("AD")
	slot0.btn_list = slot0.bg:Find("btn_list")
	slot0.buildbtn = slot0:findTF("build", slot0.btn_list)
	slot0.build_bgtime = slot0:findTF("build_bgtime", slot0.buildbtn)
	slot0.build_time = slot0:findTF("time", slot0.build_bgtime)
	slot0.fightbtn = slot0:findTF("fight", slot0.btn_list)
	slot0.shopbtn = slot0:findTF("shop", slot0.btn_list)
	slot0.shop_bgtime = slot0:findTF("shop_bgtime", slot0.shopbtn)
	slot0.shop_time = slot0:findTF("time", slot0.shop_bgtime)
	slot0.Manual = slot0:findTF("Manual", slot0.bg)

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
			viewComponent = TowerRoseMedalAlbumView
		}))
	end)
	slot0_1:updateUI()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:updateUI()
end

slot0_0.updateUI = function(slot0_1)
	local slot1, slot2, slot3_1
	slot1, slot2 = slot0_1.timeMgr:inTime(ShopConst.GetShopConfig(slot1_0).time)
	slot3_1 = nil

	if slot2 then
		slot3_1 = slot0_0:TimeStamps(slot0_1.timeMgr:Table2ServerTime(slot2))
	end

	if slot3_1 and slot3_1 ~= 0 then
		setActive(slot0_1.shop_bgtime, true)
		setText(slot0_1.shop_time, slot3_1)
	else
		setActive(slot0_1.shop_bgtime, false)
	end

	onButton(slot0_1, slot0_1.shopbtn, function ()
		if slot3_1 == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
	end)

	buildLastTime = slot0_0:skinCommdityTimeStamps(slot0_1.activity.stopTime)

	setActive(slot0_1.build_bgtime, buildLastTime and buildLastTime ~= 0)
	setText(slot0_1.build_time, i18n("tolovemainpage_build_countdown"))
	onButton(slot0_1, slot0_1.buildbtn, function ()
		if buildLastTime == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end)
	onButton(slot0_1, slot0_1.fightbtn, function ()
		slot0_1:emit(ActivityMediator.BATTLE_OPERA)
	end)
end

slot0_0.skinCommdityTimeStamps = function(slot0, slot1)
	local slot3, slot5, slot6
	slot3 = math.max(slot1 - pg.TimeMgr.GetInstance():GetServerTime(), 0)

	if math.floor(slot3 / 86400) > 0 then
		return 0
	else
		slot5 = math.floor(slot3 / 3600)

		if slot5 > 0 then
			return i18n("shop_new_during_hour", slot5)
		else
			slot6 = math.floor(slot3 / 60)

			if slot6 > 0 then
				return i18n("shop_new_during_minite", slot6)
			end
		end
	end
end

slot0_0.TimeStamps = function(slot0, slot1)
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
