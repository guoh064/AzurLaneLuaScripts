return {
	{
		banner = "summary",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.SUMMARY
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityByType(slot1, ActivityConst.ACTIVITY_TYPE_SUMMARY)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "build_pray",
		event = ActivityMediator.GO_PRAY_POOL,
		data = {},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.ACTIVITY_PRAY_POOL)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "build_bisimai",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.GETBOAT,
			{
				projectName = BuildShipScene.PROJECTS.ACTIVITY
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.BUILD_BISMARCK_ID)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "activity_boss",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.ACT_BOSS_BATTLE,
			{
				showAni = true
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityByType(slot1, ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			local slot0, slot4
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

			if not slot0 then
				return
			end

			slot1 = false

			if slot0.checkBattleTimeInBossAct(slot0) then
				slot1 = slot0.data2 ~= 1
			else
				slot4 = getProxy(ActivityProxy):getActivityById(slot0:GetBindPtActID())

				if slot4 then
					slot1 = ActivityBossPtData.New(slot4):CanGetAward()
				end
			end

			return slot1
		end
	},
	{
		banner = "ming_paint",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.COLORING
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityByType(slot1, ActivityConst.ACTIVITY_TYPE_COLORING_ALPHA)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return getProxy(ColoringProxy):CheckTodayTip()
		end
	},
	{
		banner = "limit_skin",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.SKINSHOP,
			{
				mode = NewSkinShopScene.MODE_EXPERIENCE
			}
		},
		isShow = function ()
			local slot0, slot1
			if LOCK_SKIN_US and getProxy(PlayerProxy):getRawData().level <= pg.gameset.levellimit_skinentrance.key_value then
				return false
			end

			slot1 = GAMEUI_BANNER_12
			slot0 = pg.activity_banner.get_id_list_by_type[slot1]

			return slot0 and #slot0 > 0 and _.any(slot0, function (slot0)
				return pg.TimeMgr.GetInstance():inTime(pg.activity_banner[slot0].time)
			end)
		end,
		isTip = function ()
			local slot2, slot3_1
			slot2 = getProxy(PlayerProxy):getRawData():getResource(pg.gameset.skin_ticket.key_value)

			if not slot2 or slot2 <= 0 then
				return false
			end

			slot3_1 = getProxy(ShipSkinProxy)

			return _.any(slot3_1:GetAllSkins(), function (slot0)
				return slot0:getConfig("genre") == ShopArgs.SkinShopTimeLimit and not slot3_1:hasSkin(slot0:getSkinId())
			end) and getProxy(SettingsProxy):ShouldTipTimeLimitSkinShop()
		end
	},
	{
		banner = "banai_shop",
		event = ActivityMediator.GO_SHOPS_LAYER,
		data = {
			{
				warp = NewShopsScene.TYPE_ACTIVITY,
				actId = ActivityConst.BISMARCK_PT_SHOP_ID
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.BISMARCK_PT_SHOP_ID)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "bili_shop",
		event = ActivityMediator.GO_SHOPS_LAYER,
		data = {
			{
				warp = NewShopsScene.TYPE_ACTIVITY,
				actId = ActivityConst.BILIBILI_PT_SHOP_ID
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.BILIBILI_PT_SHOP_ID)

			return slot0 and not slot0:isEnd()
		end
	},
	{},
	{
		banner = "commom_build",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.GETBOAT,
			{
				projectName = BuildShipScene.PROJECTS.ACTIVITY
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.FRANCE_RE_BUILD)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "commom_pt_shop",
		event = ActivityMediator.GO_SHOPS_LAYER,
		data = {
			{
				warp = NewShopsScene.TYPE_ACTIVITY,
				actId = ActivityConst.FRANCE_RE_PT_SHOP
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.FRANCE_RE_PT_SHOP)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "commom_skin_shop",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.SKINSHOP
		},
		isShow = function ()
			local slot0
			slot0 = pg.TimeMgr.GetInstance()

			return slot0:inTime({
				{
					{
						2019,
						6,
						27
					},
					{
						0,
						0,
						0
					}
				},
				{
					{
						2019,
						7,
						10
					},
					{
						23,
						59,
						59
					}
				}
			})
		end
	},
	{
		banner = "summer_feast",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.SUMMER_FEAST
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.SUMMER_FEAST_ID)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "event_square",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.NEWYEAR_BACKHILL
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.NEWYEAR_ACTIVITY)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return BackHillTemplate.IsMiniActNeedTip(ActivityConst.NEWYEAR_SNOWBALL_FIGHT) or NewYearSnackPage.IsTip() or NewYearShrineView.IsNeedShowTipWithoutActivityFinalReward()
		end
	},
	{
		banner = "LanternFestival",
		event = ActivityMediator.GO_MINI_GAME,
		data = setmetatable({}, {
			__index = function (slot0, slot1)
				local slot2
				if slot1 == 1 then
					slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.LANTERNFESTIVAL)

					if slot2 and not slot2.isEnd(slot2) then
						slot0[slot1] = slot2.getConfig(slot2, "config_client").miniGame

						return slot0[slot1]
					end
				end

				return nil
			end
		}),
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.LANTERNFESTIVAL)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			local slot0, slot2
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.LANTERNFESTIVAL)

			if slot0 and not slot0.isEnd(slot0) then
				slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot0:getConfig("config_id"))

				return slot2.count > 0 and slot2.usedtime < 7
			end
		end
	},
	{
		banner = "encode_game",
		event = ActivityMediator.GO_DECODE_MINI_GAME,
		data = {
			11
		},
		isShow = function ()
			local slot1, slot2
			slot2 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)
			slot1 = _.detect(slot2, function (slot0)
				return slot0:getConfig("config_id") == 7
			end)

			return slot1 and not slot1:isEnd()
		end,
		isTip = function ()
			local slot1, slot3, slot4
			slot0 = getProxy(ActivityProxy)
			slot1 = _.detect(slot0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_MINIGAME), function (slot0)
				return slot0:getConfig("config_id") == 7
			end)

			if slot1 and not slot1.isEnd(slot1) then
				slot2 = getProxy(MiniGameProxy)
				slot4 = slot2
				slot3 = slot2.GetHubByHubId(slot4, slot1:getConfig("config_id"))

				return slot3 and slot3.id == 7 and slot3.count > 0
			end
		end
	},
	{
		banner = "anniversary",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.ANNIVERSARY
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, pg.activity_const.ANNIVERSARY_TASK_LIST_ID.act_id)

			return slot0 and not slot0:isEnd()
		end
	},
	{
		banner = "air_fight",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.AIRFORCE_DRAGONEMPERY
		},
		isShow = function ()
			local slot0, slot1
			do return false end

			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityByType(slot1, ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE)

			if slot0 and not slot0.isEnd(slot0) then
				return slot0.readyToAchieve(slot0)
			end
		end
	},
	{
		banner = "doa_medal",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.DOA2_MEDAL_COLLECTION_SCENE
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.DOA_MEDAL_ACT_ID)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.DOA_MEDAL_ACT_ID))
		end
	},
	{
		banner = "meta_entrance_970708",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.METACHARACTER,
			{
				autoOpenShipConfigID = 970708
			}
		},
		isShow = function ()
			local slot1, slot2
			slot1 = getProxy(MetaCharacterProxy)
			slot2 = slot1
			slot1 = slot1.getMetaProgressVOByID(slot2, 970708)

			return slot1 and slot1:isInAct()
		end,
		isTip = function ()
			local slot0, slot1
			slot0 = 970708
			slot1 = getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot0)

			if slot1:isPassType() then
				return false
			end

			if not slot1.isShow(slot1) then
				return false
			end

			slot2 = false

			if slot1.metaPtData then
				slot2 = slot1.metaPtData:CanGetAward()
			end

			if slot2 == false then
				slot2 = getProxy(MetaCharacterProxy):getRedTag(slot0)
			end

			return slot2
		end
	},
	{
		banner = "activity_permanent",
		event = ActivityMediator.ACTIVITY_PERMANENT,
		data = {},
		isShow = function ()
			return not LOCK_PERMANENT_ENTER
		end,
		isTip = function ()
			return PlayerPrefs.GetInt("permanent_times", 0) ~= #ActivityConst.GetLatestPermanentActivityIds()
		end
	},
	{
		banner = "activity_miniprogram",
		event = ActivityMediator.OPEN_MINI_PROGRAM,
		data = {},
		isShow = function ()
			return PLATFORM_CODE == PLATFORM_CH and (PermissionHelper.IsAndroid and LuaHelper.GetCHPackageType() == 1 or PermissionHelper.IsIOS()) and getProxy(ActivityProxy):IsActivityNotEnd(getGameset("WeChat_Mini_Program")[1])
		end,
		isTip = function ()
			return false
		end
	},
	{
		banner = "doa_medal",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.OTHERWORLD_BACKHILL
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID))
		end
	},
	{
		banner = "cultivating_plant",
		event = ActivityMediator.OPEN_CULTIVATING_PLANT,
		data = {},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.CULTIVATING_PLANT_ID)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return CultivatingPlantTools.NeedShowRedPoint()
		end
	},
	{
		banner = "activity_escapemanor",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.ACTIVITY,
			{
				id = 51073
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, 51073)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(51073))
		end
	},
	{
		banner = "activity_auction",
		event = ActivityMediator.EVENT_GO_SCENE,
		data = {
			SCENE.ACTIVITY,
			{
				id = 970002
			}
		},
		isShow = function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, 970002)

			return slot0 and not slot0:isEnd()
		end,
		isTip = function ()
			local slot1
			slot1 = getProxy(ActivityProxy):getActivityById(970003)

			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(970002)) or Activity.IsActivityReady(slot1)
		end
	}
}
