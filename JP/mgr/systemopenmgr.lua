local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
pg = pg or {}
pg.SystemOpenMgr = singletonClass("SystemOpenMgr")
slot0 = pg.SystemOpenMgr
slot1_0 = true
slot2_0 = pg.open_systems_limited

slot0.Init = function(slot0, slot1)
	print("initializing SystemOpenMgr manager...")
	slot1()
end

slot3_0 = pm.Facade.sendNotification

pm.Facade.sendNotification = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	if slot1_0 and slot1 == GAME.LOAD_SCENE and slot2.context.mediator then
		slot4 = getProxy(PlayerProxy)
		slot5 = slot2.context.mediator.__cname

		if slot4 then
			slot6 = slot4:getRawData()

			if slot6 then
				slot7, slot8 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot6.level, slot5)

				if not slot7 then
					pg.TipsMgr.GetInstance():ShowTips(slot8)

					return
				end
			end
		end

		if HXSet.isHxSkin() and slot5 == "NewSkinShopMediator" then
			return
		end

		slot3_0(slot0, GAME.CHECK_HOTFIX_VER, {
			mediatorName = slot5
		})
	end

	if slot1 == GAME.BEGIN_STAGE then
		pg.GuildMsgBoxMgr.GetInstance():OnBeginBattle()
	end

	if slot1 == GAME.FINISH_STAGE_DONE then
		pg.GuildMsgBoxMgr.GetInstance():OnFinishBattle(slot2)
	end

	slot3_0(slot0, slot1, slot2, slot3)
end

slot4_0 = function(slot0)
	local slot1, slot2
	slot1 = slot2_0[14].level
	slot2 = slot2_0[14].name

	if slot1 == slot0 then
		if pg.NewStoryMgr.GetInstance():IsPlayed("ZHIHUIMIAO1") or IsUnityEditor then
			return true
		else
			return false, i18n("no_open_system_tip", slot2, slot1)
		end
	elseif slot1 < slot0 then
		return true
	else
		return false, i18n("no_open_system_tip", slot2, slot1)
	end
end

slot0.isOpenSystem = function(slot0, slot1, slot2)
	if slot2 == "EquipmentTransformTreeMediator" and LOCK_EQUIPMENT_TRANSFORM then
		return false
	end

	if slot2 == "CommanderCatMediator" then
		return slot4_0(slot1)
	else
		for slot6, slot7 in pairs(slot2_0.all) do
			if slot2_0[slot7].mediator == slot2 and slot1 < slot2_0[slot7].level then
				return false, i18n("no_open_system_tip", slot2_0[slot7].name, slot2_0[slot7].level)
			end
		end

		return true
	end
end

slot5_0 = function(slot0)
	local slot7
	for slot5, slot6 in pairs(_.sort(slot2_0.all, function (slot0, slot1)
		return slot2_0[slot1].level < slot2_0[slot0].level
	end)) do
		slot7 = slot2_0[slot6]

		if slot7.level <= slot0 then
			return slot7
		end
	end
end

slot0.notification = function(slot0_1, slot1)
	local slot3, slot2_1
	if not slot1_0 then
		return
	end

	slot2_1 = slot5_0(slot1)

	if slot2_1 and not pg.MsgboxMgr.GetInstance()._go.activeSelf and slot2_1.story_id and slot2_1.story_id ~= "" and not slot0_1.active and not pg.NewStoryMgr.GetInstance():IsPlayed(slot2_1.story_id) and not pg.SeriesGuideMgr.GetInstance():isNotFinish() then
		slot0_1.active = true
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			modal = true,
			hideNo = true,
			hideClose = true,
			content = i18n("open_system_tip", slot2_1.name),
			onYes = function ()
				slot0_1:doSystemGuide(slot2_1.id)
			end
		})
	end
end

slot0.doSystemGuide = function(slot0_1, slot1)
	local slot2, slot3
	if IsUnityEditor and not ENABLE_GUIDE then
		return
	end

	slot2 = pg.open_systems_limited[slot1]
	slot3 = slot2.story_id

	if slot3 and slot3 ~= "" then
		if getProxy(ContextProxy):getCurrentContext().scene ~= SCENE[slot2.scene] then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot2.scene])
		end

		pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot3, {}, function ()
			slot0_1.active = nil
		end)
	end
end
