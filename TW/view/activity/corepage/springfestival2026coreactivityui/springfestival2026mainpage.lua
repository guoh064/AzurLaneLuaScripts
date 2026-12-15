local slot0_0
slot0_0 = class("SpringFestival2026MainPage", import("view.activity.CorePage.Helena.HelenaMainPage"))

slot0_0.OnInit = function(slot0)
	slot0.AD = slot0._tf:Find("bg")
	slot0.list = slot0.AD:Find("list")
	slot0.build = slot0.list:Find("buildbtn")
	slot0.build_bgtime = slot0.build:Find("time_bg")
	slot0.build_time = slot0.build_bgtime:Find("time")
	slot0.fight = slot0.list:Find("fightbtn")
	slot0.shop = slot0.list:Find("shopbtn")
	slot0.shop_bgtime = slot0.shop:Find("time_bg")
	slot0.shop_time = slot0.shop_bgtime:Find("time")
	slot0.Manual = slot0.AD:Find("Manualbtn")
	slot0.plot = slot0.AD:Find("plot")

	SetActive(slot0.build_bgtime, false)
	SetActive(slot0.shop_bgtime, false)
	setText(slot0.Manual:Find("Text"), i18n("fengfanV3_20251023_jinianshouce"))
	setText(slot0.plot:Find("Text"), i18n("drawdiary_ui_2026"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = DonghuangMedalAlbumView
		}))
	end)
	onButton(slot0_1, slot0_1.plot, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = SpringFestival2026ColoringAnshanMediator,
			viewComponent = SpringFestival2026ColoringAnshanscene
		}))
	end)
end

slot0_0.updateUI = function(slot0_1)
	local slot1, slot2, slot5, slot6, slot3_1_1
	if slot0_1.shop_id then
		local slot3_1
		slot1, slot2 = slot0_1.timeMgr:inTime(ShopConst.GetShopConfig(slot0_1.shop_id).time)
		slot3_1 = nil

		if slot2 then
			slot5 = slot0_0
			slot6 = slot5
			slot3_1 = slot5.skinCommdityTimeStamps(slot6, slot0_1.timeMgr:Table2ServerTime(slot2))
		end

		setActive(slot0_1.shop_bgtime, slot3_1 and slot3_1 ~= 0)
		setText(slot0_1.shop_time, slot3_1)
		onButton(slot0_1, slot0_1.shop, function ()
			if slot3_1 == nil then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
		end)
	end

	slot1, slot2 = slot0_1.timeMgr:inTime(pg.activity_template[slot0_1.activity.id].time)
	slot3_1_1 = nil

	if slot2 then
		slot5 = slot0_0
		slot6 = slot5
		slot3_1_1 = slot5.skinCommdityTimeStamps(slot6, slot0_1.timeMgr:Table2ServerTime(slot2))
	end

	setActive(slot0_1.build_bgtime, slot3_1_1 and slot3_1_1 ~= 0)
	setText(slot0_1.build_time, i18n("tolovemainpage_build_countdown"))
	onButton(slot0_1, slot0_1.build, function ()
		if slot3_1_1 == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end)
	onButton(slot0_1, slot0_1.fight, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = ActivityBossMediatorTemplate,
			viewComponent = ActivityBossZhangwuScene
		}))
	end)
end

return slot0_0
