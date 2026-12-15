local slot0_0
slot0_0 = class("WorldBossMediator", import("...base.ContextMediator"))
slot0_0.ON_BATTLE = "WorldBossMediator:ON_BATTLE"
slot0_0.ON_RANK_LIST = "WorldBossMediator:ON_RANK_LIST"
slot0_0.ON_FETCH_BOSS = "WorldBossMediator:ON_FETCH_BOSS"
slot0_0.ON_SURPPORT = "WorldBossMediator:ON_SURPPORT"
slot0_0.ON_SUBMIT_AWARD = "WorldBossMediator:ON_SUBMIT_AWARD"
slot0_0.ON_SELF_BOSS_OVERTIME = "WorldBossMediator:ON_SELF_BOSS_OVERTIME"
slot0_0.ON_ACTIVE_BOSS = "WorldBossMediator:ON_ACTIVE_BOSS"
slot0_0.GET_RANK_CNT = "WorldBossMediator:GET_RANK_CNT"
slot0_0.UPDATE_CACHE_BOSS_HP = "WorldBossMediator:UPDATE_CACHE_BOSS_HP"
slot0_0.GO_META = "WorldBossMediator:GO_META"
slot0_0.FETCH_RANK_FORMATION = "WorldBossMediator:FETCH_RANK_FORMATION"
slot0_0.ON_SWITCH_ARCHIVES = "WorldBossMediator:ON_SWITCH_ARCHIVES"
slot0_0.ON_ACTIVE_ARCHIVES_BOSS = "WorldBossMediator:ON_ACTIVE_ARCHIVES_BOSS"
slot0_0.ON_ARCHIVES_BOSS_AUTO_BATTLE = "WorldBossMediator:ON_ARCHIVES_BOSS_AUTO_BATTLE"
slot0_0.ON_ARCHIVES_BOSS_STOP_AUTO_BATTLE = "WorldBossMediator:ON_ARCHIVES_BOSS_STOP_AUTO_BATTLE"
slot0_0.ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER = "WorldBossMediator:ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER"
slot0_0.ON_UPDATE_BOSS_INFO = "WorldBossMediator:UPDATE_BOSS_INFO"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_ARCHIVES_BOSS_STOP_AUTO_BATTLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ARCHIVES_BOSS_STOP_AUTO_BATTLE, {
			id = slot1,
			type = WorldBossConst.STOP_AUTO_BATTLE_MANUAL
		})
	end)
	slot0_1:bind(slot0_0.ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ARCHIVES_BOSS_STOP_AUTO_BATTLE, {
			id = slot1,
			type = WorldBossConst.STOP_AUTO_BATTLE_TIMEOVER
		})
	end)
	slot0_1:bind(slot0_0.ON_ARCHIVES_BOSS_AUTO_BATTLE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ARCHIVES_BOSS_AUTO_BATTLE, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_ARCHIVES_BOSS, function (slot0)
		slot0_1:sendNotification(GAME.WORLD_ACTIVE_WORLD_BOSS, {
			id = nowWorld():GetBossProxy():GetArchivesId(),
			type = WorldBossConst.BOSS_TYPE_ARCHIVES
		})
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_BOSS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ACTIVE_WORLD_BOSS, {
			id = slot1,
			type = WorldBossConst.BOSS_TYPE_CURR
		})
	end)
	slot0_1:bind(slot0_0.ON_SWITCH_ARCHIVES, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SWITCH_WORLD_BOSS_ARCHIVES, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.FETCH_RANK_FORMATION, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.WORLD_BOSS_GET_FORMATION, {
			bossId = slot2,
			userId = slot1
		})
	end)
	slot0_1:bind(slot0_0.GO_META, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
			autoOpenSyn = true,
			autoOpenShipConfigID = slot1 * 10 + 1
		})
	end)
	slot0_1:bind(slot0_0.ON_SELF_BOSS_OVERTIME, function (slot0)
		slot0_1:sendNotification(GAME.WORLD_SELF_BOSS_OVERTIME)
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_AWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_BOSS_SUBMIT_AWARD, {
			bossId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SURPPORT, function (slot0, slot1)
		if slot1[3] == true then
			slot0_1:sendNotification(GAME.WORLD_BOSS_SUPPORT, {
				type = WorldBoss.SUPPORT_TYPE_WORLD
			})
		end

		if slot1[1] == true then
			slot0_1:sendNotification(GAME.WORLD_BOSS_SUPPORT, {
				type = WorldBoss.SUPPORT_TYPE_FRIEND
			})
		end

		if slot1[2] == true then
			slot0_1:sendNotification(GAME.WORLD_BOSS_SUPPORT, {
				type = WorldBoss.SUPPORT_TYPE_GUILD
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_FETCH_BOSS, function (slot0)
		slot0_1:updateBossProxy()
	end)
	slot0_1:bind(slot0_0.ON_BATTLE, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.WORLD_BOSS_START_BATTLE, {
			bossId = slot1,
			isOther = slot2,
			hpRate = slot3 or 1,
			isSimulate = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_RANK_LIST, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_GET_BOSS_RANK, {
			bossId = slot1
		})
	end)
	slot0_1:bind(slot0_0.GET_RANK_CNT, function (slot0, slot1, slot2)
		local slot3
		slot3 = slot0_1.viewComponent.bossProxy:GetRank(slot1)

		if not slot3 then
			slot0_1:sendNotification(GAME.WORLD_GET_BOSS_RANK, {
				bossId = slot1,
				callback = slot2
			})
		else
			slot2(#slot3)
		end
	end)
	slot0_1:bind(slot0_0.UPDATE_CACHE_BOSS_HP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_CACHE_BOSS_HP, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_BOSS_INFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_GET_BOSS, {
			callback = slot1
		})
	end)
end

slot0_0.updateBossProxy = function(slot0)
	local slot2, slot4
	slot2 = nowWorld():GetBossProxy()

	slot0.viewComponent:SetBossProxy(slot2, getProxy(MetaCharacterProxy))

	if not WorldBossScene.inOtherBossBattle and not slot0.contextData.worldBossId and not slot2:ExistSelfBossAward() then
		slot4 = slot2:GetCanGetAwardBoss()

		if slot4 then
			slot0.contextData.worldBossId = slot4.id
		end
	end

	if WorldBossScene.inOtherBossBattle or slot0.contextData.worldBossId then
		slot4 = slot2:GetCacheBoss(slot0.contextData.worldBossId)

		if slot4 and not WorldBossConst._IsCurrBoss(slot4) then
			slot0.viewComponent:SwitchPage(WorldBossScene.PAGE_ARCHIVES_CHALLENGE)
		else
			slot0.viewComponent:SwitchPage(WorldBossScene.PAGE_CHALLENGE)
		end
	else
		slot0.viewComponent:SwitchPage(WorldBossScene.PAGE_ENTRANCE)
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.WORLD_GET_BOSS_DONE,
		GAME.WORLD_BOSS_SUPPORT_DONE,
		GAME.WORLD_BOSS_SUBMIT_AWARD_DONE,
		GAME.REMOVE_LAYERS,
		GAME.WORLD_BOSS_GET_FORMATION_DONE,
		GAME.SWITCH_WORLD_BOSS_ARCHIVES_DONE,
		GAME.WORLD_ARCHIVES_BOSS_STOP_AUTO_BATTLE_DONE,
		GAME.WORLD_ARCHIVES_BOSS_AUTO_BATTLE_DONE,
		GAME.GET_META_PT_AWARD_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.WORLD_GET_BOSS_DONE then
		slot0:updateBossProxy()
	elseif slot2 == GAME.WORLD_BOSS_SUPPORT_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_call_support_success"))
	elseif slot2 == GAME.WORLD_BOSS_SUBMIT_AWARD_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.items)
		slot0.viewComponent:getAwardDone()
	elseif slot2 == GAME.REMOVE_LAYERS then
		if not slot3.onHome and slot3.context.mediator == WorldBossFormationMediator then
			slot0.viewComponent:OnRemoveLayers()
		end
	elseif slot2 == GAME.WORLD_BOSS_GET_FORMATION_DONE then
		slot0.viewComponent:OnShowFormationPreview(slot3.ships)
	elseif slot2 == GAME.SWITCH_WORLD_BOSS_ARCHIVES_DONE then
		slot0.viewComponent:OnSwitchArchives()
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_switch_archives_success"))
	elseif slot2 == GAME.WORLD_ARCHIVES_BOSS_STOP_AUTO_BATTLE_DONE then
		slot0.viewComponent:OnAutoBattleResult(slot3)
	elseif slot2 == GAME.WORLD_ARCHIVES_BOSS_AUTO_BATTLE_DONE then
		slot0.viewComponent:OnAutoBattleStart(slot3)
	elseif slot2 == GAME.GET_META_PT_AWARD_DONE then
		slot0.viewComponent:OnGetMetaAwards()
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
	end
end

return slot0_0
