local slot2, slot3, slot0_0, slot1_0
slot0_0 = class("SecretsAbyssMainPage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 71165
slot2 = 50081
slot3 = 50081

slot0_0.OnInit = function(slot0)
	slot0.AD = slot0:findTF("bg")
	slot0.list = slot0:findTF("list", slot0.AD)
	slot0.build = slot0:findTF("build", slot0.list)
	slot0.build_bgtime = slot0:findTF("time_bg", slot0.build)
	slot0.build_time = slot0:findTF("time", slot0.build_bgtime)
	slot0.fight = slot0:findTF("fight", slot0.list)
	slot0.shop = slot0:findTF("shop", slot0.list)
	slot0.shop_bgtime = slot0:findTF("time_bg", slot0.shop)
	slot0.shop_time = slot0:findTF("time", slot0.shop_bgtime)
	slot0.Manual = slot0:findTF("Manual", slot0.AD)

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
			viewComponent = MassenaMedalAlbumView
		}))
	end)
	slot0_1:updateUI()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:updateUI()
end

slot0_0.updateUI = function(slot0_1)
	local slot1, slot2, slot5, slot6, slot3_1
	slot1, slot2 = slot0_1.timeMgr:inTime(ShopConst.GetShopConfig(slot1_0).time)
	slot3_1 = nil

	if slot2 then
		slot5 = slot0_0
		slot6 = slot5
		slot3_1 = slot5.skinCommdityTimeStamps(slot6, slot0_1.timeMgr:Table2ServerTime(slot2))
	end

	setActive(slot0_1.shop_bgtime, slot3_1 and slot3_1 ~= 0)
	setText(slot0_1.shop_time, slot3_1)

	buildLastTime = slot0_0:skinCommdityTimeStamps(slot0_1.activity.stopTime)

	setActive(slot0_1.build_bgtime, buildLastTime and buildLastTime ~= 0)
	setText(slot0_1.build_time, i18n("tolovemainpage_build_countdown"))
	onButton(slot0_1, slot0_1.shop, function ()
		if slot3_1 == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
	end)
	onButton(slot0_1, slot0_1.build, function ()
		if buildLastTime == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end)
	onButton(slot0_1, slot0_1.fight, function ()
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

slot0_0.OnDestroy = function(slot0)
	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
