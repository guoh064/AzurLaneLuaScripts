slot0 = class("WindFogCorridorMainPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.AD = slot0._tf:Find("AD")
	slot0.btnManual = slot0.AD:Find("TopPage/top/manual")
	slot0.Txtmanual = slot0.btnManual:Find("Text")
	slot0.redMalPoint = slot0.btnManual:Find("tip")
	slot0.btnGroup = slot0.AD:Find("btn_list")
	slot0.btnBuild = slot0.btnGroup:Find("build")
	slot0.btnFight = slot0.btnGroup:Find("fight_bg/fight")
	slot0.btnShop = slot0.btnGroup:Find("shop")
	slot0.resTimeBuild = slot0.btnBuild:Find("resTime/Text")
	slot0.resTimeShop = slot0.btnShop:Find("resTime/Text")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1.activity:getConfig("config_client")
	slot2_1 = nil

	if slot1_1.is_showMedal then
		slot2_1 = slot1_1.medal_group_id
	end

	slot1_1 = type(slot1_1) == "table" and slot1_1 or {}

	slot3_1 = function(slot0)
		local slot1
		if not slot0 then
			return false
		end

		slot1 = getProxy(ActivityProxy):getActivityById(slot0)

		return not slot1 or slot1:isEnd()
	end

	onButton(slot0_1, slot0_1.btnBuild, function ()
		if slot3_1(slot1_1.buildLinkActID) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnFight, function ()
		local slot0
		slot0 = slot1_1.fightLinkActID

		if slot0 and slot3_1(slot0) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		if slot0 then
			slot0_1:emit(ActivityMediator.SKIP_ACTIVITY_MAP, slot0)
		else
			slot0_1:emit(ActivityMediator.BATTLE_OPERA)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnShop, function ()
		slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnManual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = slot0_1:GetMedalGropClassById(slot2_1)
		}))
	end, SFX_PANEL)
	setText(slot0_1.Txtmanual, i18n("anniversary_nine_main_page"))
	slot0_1:refreshBtnResTime()
	slot0_1:refreshRed()
end

slot0.refreshBtnResTime = function(slot0)
	local slot1, slot4, slot3_1
	slot1 = slot0.activity:getConfig("config_client")
	slot1 = type(slot1) == "table" and slot1 or {}
	slot3_1 = pg.TimeMgr.GetInstance():GetServerTime()

	slot4 = function(slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6
		if not slot0 or not slot1 then
			return
		end

		slot3 = 0
		slot4 = 0
		slot5 = false

		if slot2 == 1 then
			slot6 = slot1 and getProxy(ActivityProxy):getActivityById(slot1)
			slot6 = slot6 or nil
			slot5 = slot6 and not slot6:isEnd() and slot6.stopTime and slot3_1 < slot6.stopTime
			slot4 = math.floor((slot6.stopTime - slot3_1) / 3600)
		else
			slot3 = pg.TimeMgr.GetInstance():parseTimeFromConfig(pg.shop_template[slot1].time[2]) - slot3_1
			slot4 = math.floor(slot3 / 3600)
			slot5 = slot3 > 0
		end

		if slot5 and slot4 <= 24 then
			setActive(slot0.parent, true)

			if slot2 == 1 then
				setText(slot0, i18n("StarsCityMainPage_no_time"))
			else
				setText(slot0, i18n("StarsCityMainPage_res_day_time", slot4))
			end
		else
			setActive(slot0.parent, false)
			setText(slot0, "")
		end
	end

	slot4(slot0.resTimeBuild, slot1.buildLinkActID, 1)
	slot4(slot0.resTimeShop, slot1.shopItemID, 2)
end

slot0.OnUpdateFlush = function(slot0)
	slot0:refreshRed()
	slot0:refreshBtnResTime()
end

slot0.refreshRed = function(slot0)
	local slot1
	slot1 = slot0.activity:getConfig("config_client")

	if slot1.is_showMedal then
		setActive(slot0.redMalPoint, ActivityMedalGroup.showTip(slot1.medal_group_id))
	end
end

slot0.GetMedalGropClassById = function(slot0, slot1)
	if slot1 == nil then
		return nil
	end

	return _G[pg.activity_medal_group[slot1].ui_prefab.scene]
end

return slot0
