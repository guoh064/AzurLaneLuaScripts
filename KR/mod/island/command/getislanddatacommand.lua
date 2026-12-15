slot0 = class("GetIslandDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	slot2 = slot1:getBody()

	slot0:GetIslandData(slot2.id, slot2.list, slot2.isCardRequest, slot2.callback, slot2.reconnect, slot2.checkCanEnterMap)
end

slot0.GetIslandData = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot7
	if LOCK_ISLAND_DISPLAY then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21200, {
		island_id = slot1_1
	}, 21201, function (slot0)
		local slot1, slot3, slot4, slot5, slot6, slot7
		slot1 = slot0_1:IsSelf(slot1_1)
		slot3 = (slot1 and Island or SharedIsland).New(slot0.island)

		if slot0.player_position then
			slot4 = slot0.player_position.map_id
			slot5 = Vector3(slot0.player_position.position.x, slot0.player_position.position.y, slot0.player_position.position.z)
			slot6 = Vector3(slot0.player_position.rotation.x, slot0.player_position.rotation.y, slot0.player_position.rotation.z)

			slot3:SetMapId(slot4)
			slot3:SetLastExitPosition(slot4, slot5, slot6)
		end

		if slot5_1 then
			slot4 = getProxy(IslandProxy):GetTempPlayerPosition()

			if slot4 then
				slot5, slot6, slot7 = unpack(slot4)

				slot3:SetMapId(slot5)
				slot3:SetLastExitPosition(slot5, slot6, slot7)
			end
		end

		slot4 = {}

		for slot8, slot9 in ipairs(slot2_1) do
			slot4[slot9.id] = IslandPlayer.New(slot9)
		end

		slot3:GetVisitorAgency():SetPlayerList(slot4)

		if slot1 then
			getProxy(IslandProxy):SetIsland(slot3)
		else
			getProxy(IslandProxy):SetSharedIsland(slot3)
		end

		if slot3_1 then
			existCall(slot4_1)

			return
		end

		slot0_1:AfterIslandInit()

		if slot6_1 then
			existCall(slot6_1)

			return
		end

		slot0_1:sendNotification(GAME.ISLAND_ENTER_MAP, {
			islandId = slot1_1,
			mapId = slot3:GetMapId(),
			callback = function ()
				slot0_1:GoScene(slot1_1)
			end
		})
	end)
end

slot0.IsSelf = function(slot0, slot1)
	return getProxy(PlayerProxy):getRawData().id == slot1
end

slot0.GoScene = function(slot0, slot1)
	if slot0:IsSelf(slot1) then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.ISLAND, {
			id = slot1
		})
	else
		slot0:sendNotification(GAME.GO_SCENE, SCENE.SHARED_ISLAND, {
			id = slot1
		})
	end
end

slot0.AfterIslandInit = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland()

	slot1:GetAchievementAgency():InitRuntimeRecords()
	slot1:GetTechnologyAgency():InitLockData()
	slot1:GetGlobalBuffAgency():InitShipSkillGlobalBuff()
	slot1:GetBookAgency():InitRuntimeTypesData()
end

return slot0
