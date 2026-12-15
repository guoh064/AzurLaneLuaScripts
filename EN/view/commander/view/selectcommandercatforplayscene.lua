local slot0_0
slot0_0 = class("SelectCommanderCatForPlayScene", import(".CommanderCatScene"))

slot0_0.emit = function(slot0, ...)
	if unpack({
		...
	}) == slot0_0.ON_BACK then
		slot0_0.super.emit(slot0, slot0_0.ON_CLOSE)
	else
		slot0_0.super.emit(slot0, ...)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.activeCommander
	slot0_1.contextData.mode = slot0_0.MODE_SELECT
	slot0_1.contextData.maxCount = 10
	slot0_1.contextData.fleetType = CommanderCatScene.FLEET_TYPE_COMMON
	slot0_1.contextData.activeGroupId = slot1_1.groupId
	slot0_1.contextData.ignoredIds = {}

	table.insert(slot0_1.contextData.ignoredIds, slot1_1.id)
	slot0_1:CollectIgnoredIdsForPlay(slot0_1.contextData.ignoredIds)

	slot0_1.contextData.onCommander = function(slot0, slot1, slot2, slot3)
		return slot0_1:IsLegalForPlay(slot1_1, slot0, slot1, slot2)
	end

	slot0_0.super.didEnter(slot0_1)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_0.super.RegisterEvent(slot0_1)
	slot0_1:bind(CommanderCatDockPage.ON_SORT, function (slot0)
		onNextTick(function ()
			local slot0, slot1
			slot0 = slot0_1.pages[CommanderCatScene.PAGE_DOCK]

			if slot0 and slot0:GetLoaded() then
				slot1 = Clone(slot0.sortData)

				if slot0_1.contextData.OnSort then
					slot0_1.contextData.OnSort(slot1)
				end
			end
		end)
	end)
end

slot0_0.CollectIgnoredIdsForPlay = function(slot0, slot1_1)
	local slot3
	for slot6, slot7 in pairs(getProxy(CommanderProxy):getRawData()) do
		if slot7:isLocked() then
			table.insert(slot1_1, slot7.id)
		end
	end

	slot3 = getProxy(ChapterProxy):getActiveChapter()

	if slot3 then
		_.each(slot3.fleets, function (slot0)
			for slot5, slot6 in pairs(slot0:getCommanders()) do
				table.insert(slot1_1, slot6.id)
			end
		end)
	end
end

slot0_0.IsLegalForPlay = function(slot0, slot1, slot2, slot3, slot4)
	if nowWorld():CheckCommanderInFleet(slot2.id) then
		return false, i18n("commander_is_in_bigworld")
	end

	if slot1:isMaxLevel() and not slot1:isSameGroup(slot2.groupId) then
		return false, i18n("commander_select_matiral_erro")
	end

	if getProxy(CommanderProxy):IsHome(slot2.id) then
		return false, i18n("cat_sleep_notplay")
	end

	if not slot0:CheckFormation(slot2, slot4, slot3) then
		return false, nil
	end

	if not slot0:CheckGuild(slot2, slot4, slot3) then
		return false, nil
	end

	if not slot0:CheckExtra(slot2, slot4, slot3) then
		return false, nil
	end

	if not slot0:CheckFullExp(slot1, slot2) and not slot1:isSameGroup(slot2.groupId) then
		return false, i18n("commander_exp_limit")
	end

	return true
end

slot0_0.SimulateAddCommanderExp = function(slot0, slot1, slot2)
	slot3 = Clone(slot1)

	slot3:addExp(slot2)

	return slot3, slot1
end

slot0_0.CheckFullExp = function(slot0, slot1, slot2)
	local slot4
	slot3 = {}
	slot4 = slot0.pages[CommanderCatScene.PAGE_DOCK]

	if slot4 and slot4.selectedList then
		slot3 = slot4.selectedList
	end

	slot5, slot6 = CommanderCatUtil.GetSkillExpAndCommanderExp(slot1, slot3)

	if slot0:SimulateAddCommanderExp(slot1, slot5):isMaxLevel() then
		return false
	end

	return true
end

slot0_0.CheckFormation = function(slot0, slot1_1, slot2_1, slot3)
	local slot4_1, slot5_1, slot6_1
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = slot4_1:getCommanders()
	slot6_1 = _.detect(slot5_1, function (slot0)
		return slot1_1.id == slot0.commanderId
	end)

	if not slot6_1 then
		return true
	end

	slot0.contextData.msgBox:ExecuteAction("Show", {
		content = i18n("commander_material_is_in_fleet_tip"),
		onYes = function ()
			pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
				commanderId = 0,
				fleetId = slot6_1.fleetId,
				pos = slot6_1.pos,
				callback = function ()
					slot5_1 = slot4_1:getCommanders()

					if slot2_1 then
						slot2_1()
					end
				end
			})
		end,
		onNo = slot3,
		onClose = slot3
	})

	return false
end

slot0_0.CheckGuild = function(slot0, slot1_1, slot2_1, slot3)
	local slot4_1
	slot4_1 = getProxy(GuildProxy):getRawData()

	if not slot4_1 or not slot4_1:ExistCommander(slot1_1.id) then
		return true
	end

	slot0.contextData.msgBox:ExecuteAction("Show", {
		content = i18n("commander_is_in_guild"),
		onYes = function ()
			local slot0, slot1, slot2, slot3, slot4
			slot0 = slot4_1:GetActiveEvent()

			if not slot0 then
				return
			end

			slot1 = slot0:GetBossMission()

			if not slot1 or not slot1:IsActive() then
				return
			end

			slot2 = slot1:GetFleetCommanderId(slot1_1.id)

			if not slot2 then
				return
			end

			slot3 = Clone(slot2)
			slot4 = slot3:GetCommanderPos(slot1_1.id)

			if not slot4 then
				return
			end

			slot3:RemoveCommander(slot4)
			pg.m02:sendNotification(GAME.GUILD_UPDATE_BOSS_FORMATION, {
				force = true,
				editFleet = {
					[slot3.id] = slot3
				},
				callback = slot2_1
			})
		end,
		onNo = slot3,
		onClose = slot3
	})

	return false
end

slot0_0.CheckExtra = function(slot0, slot1_1, slot2_1, slot3)
	local slot4_1, slot5_1, slot7_1
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = slot4_1:getCommanders()
	slot7_1 = _.detect(slot4_1:GetExtraCommanders(), function (slot0)
		return slot1_1.id == slot0.commanderId
	end)

	if not slot7_1 then
		return true
	end

	slot0.contextData.msgBox:ExecuteAction("Show", {
		content = i18n("commander_material_is_in_fleet_tip"),
		onYes = function ()
			pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
				commanderId = 0,
				fleetId = slot7_1.fleetId,
				pos = slot7_1.pos,
				callback = function ()
					slot5_1 = slot4_1:getCommanders()

					if slot2_1 then
						slot2_1()
					end
				end
			})
		end,
		onNo = slot3,
		onClose = slot3
	})

	return false
end

return slot0_0
