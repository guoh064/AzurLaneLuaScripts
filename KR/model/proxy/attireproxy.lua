local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("AttireProxy", import(".NetProxy"))
slot0_0.ATTIREFRAME_UPDATED = "AttireProxy:ATTIREFRAME_UPDATED"
slot0_0.ATTIREFRAME_ADDED = "AttireProxy:ATTIREFRAME_ADDED"
slot0_0.ATTIREFRAME_EXPIRED = "AttireProxy:ATTIREFRAME_EXPIRED"
slot1_0 = pg.item_data_frame
slot2_0 = pg.item_data_chat
slot3_0 = pg.item_data_battleui
slot4_0 = false

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.timers = {}
	slot0_1.expiredChaces = {}
	slot0_1.data.iconFrames = {}
	slot0_1.data.chatFrames = {}
	slot0_1.data.combatUIStyles = {}

	for slot4, slot5 in ipairs(slot1_0.all) do
		if slot5 == 0 then
			slot0_1.data.iconFrames[slot5] = IconFrame.New({
				end_time = 0,
				id = slot5
			})
		else
			slot0_1.data.iconFrames[slot5] = IconFrame.New({
				id = slot5
			})
		end
	end

	for slot4, slot5 in ipairs(slot2_0.all) do
		if slot5 == 0 then
			slot0_1.data.chatFrames[slot5] = ChatFrame.New({
				end_time = 0,
				id = slot5
			})
		else
			slot0_1.data.chatFrames[slot5] = ChatFrame.New({
				id = slot5
			})
		end
	end

	for slot4, slot5 in ipairs(slot3_0.all) do
		slot0_1.data.combatUIStyles[slot5] = CombatUIStyle.New({
			id = slot5
		})
	end

	if pg.gameset.new_auto_unlock_combat_ui.description ~= PlayerPrefs.GetString("new_auto_unlock_combat_ui") then
		for slot6, slot7 in ipairs(string.split(pg.gameset.new_auto_unlock_combat_ui.description, "|")) do
			slot0_1.data.combatUIStyles[tonumber(slot7)]:setNew()
		end
	end

	PlayerPrefs.SetString("new_auto_unlock_combat_ui", pg.gameset.new_auto_unlock_combat_ui.description)
	slot0_1:on(11003, function (slot0)
		local slot1, slot2, slot6
		for slot4, slot5 in ipairs(slot0.icon_frame_list) do
			slot6 = slot0_1.data.iconFrames[slot5.id]

			slot6:updateData(slot5)
			slot0_1:updateAttireFrame(slot6)
			slot0_1:addExpiredTimer(slot6)
		end

		slot1 = ipairs
		slot2 = slot0.chat_frame_list or {}

		for slot4, slot5 in slot1(slot2) do
			slot6 = slot0_1.data.chatFrames[slot5.id]

			slot6:updateData(slot5)
			slot0_1:updateAttireFrame(slot6)
			slot0_1:addExpiredTimer(slot6)
		end

		slot1 = ipairs
		slot2 = slot0.battle_ui_list or {}

		for slot4, slot5 in slot1(slot2) do
			slot6 = slot0_1.data.combatUIStyles[slot5]

			slot6:setUnlock()
			slot0_1:updateAttireFrame(slot6)
			slot0_1:addExpiredTimer(slot6)
		end

		for slot4, slot5 in pairs(slot0_1.data.combatUIStyles) do
			if not slot5:isOwned() then
				slot5:setLock()
			end
		end
	end)

	if slot4_0 then
		slot0_1.timer = Timer.New(function ()
			local slot0, slot1, slot6, slot7
			slot0 = {}
			slot1 = {
				101,
				102,
				201,
				301
			}

			for slot5 = 1, 5 do
				slot6 = math.random(1, 4)
				slot7 = Drop.New({
					count = 1,
					type = slot5 % 2 == 0 and DROP_TYPE_ICON_FRAME or DROP_TYPE_CHAT_FRAME,
					id = slot1[slot6]
				})

				slot0_1:sendNotification(GAME.ADD_ITEM, slot7)
				table.insert(slot0, slot7)
			end

			table.insert(slot0, Drop.New({
				count = 1000,
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResGold
			}))
			slot0_1:sendNotification(GAME.ACT_NEW_PT_DONE, {
				awards = slot0
			})
		end, 10, 1)

		slot0_1.timer:Start()
	end
end

slot0_0.getDataAndTrophys = function(slot0, slot1)
	slot2 = slot0:getData()

	if slot1 then
		slot0:clearNew()
	end

	slot2.trophys = getProxy(CollectionProxy):getTrophys()
	slot2.loveTrophys = getProxy(LoveLetterProxy):GetTrophyList()

	return slot2
end

slot0_0.clearNew = function(slot0)
	for slot4, slot5 in pairs(slot0.data.iconFrames) do
		slot5:clearNew()
	end

	for slot4, slot5 in pairs(slot0.data.chatFrames) do
		slot5:clearNew()
	end

	for slot4, slot5 in pairs(slot0.data.combatUIStyles) do
		slot5:clearNew()
	end

	pg.EasyRedDotMgr.GetInstance():TriggerMarks("ATTIRE")
end

slot0_0.getExpiredChaces = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.expiredChaces) do
		table.insert(slot1, slot6)
	end

	slot0.expiredChaces = {}

	return slot1
end

slot0_0.getAttireFrame = function(slot0, slot1, slot2)
	slot3 = nil

	if slot1 == AttireConst.TYPE_ICON_FRAME then
		slot3 = slot0.data.iconFrames[slot2]
	elseif slot1 == AttireConst.TYPE_CHAT_FRAME then
		slot3 = slot0.data.chatFrames[slot2]
	elseif slot1 == AttireConst.TYPE_COMBAT_UI_STYLE then
		slot3 = slot0.data.combatUIStyles[slot2]
	end

	return slot3
end

slot0_0.addAttireFrame = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getType()
	slot3 = slot0:getAttireFrame(slot2, slot1.id)

	if slot1:expiredType() and slot3 and not slot3:isExpired() then
		slot1:updateEndTime(slot3:getExpiredTime() + slot1:getConfig("time_second"))
	end

	if slot2 == AttireConst.TYPE_ICON_FRAME then
		slot0.data.iconFrames[slot1.id] = slot1
	elseif slot2 == AttireConst.TYPE_CHAT_FRAME then
		slot0.data.chatFrames[slot1.id] = slot1
	elseif slot2 == AttireConst.TYPE_COMBAT_UI_STYLE then
		slot0.data.combatUIStyles[slot1.id] = slot1
	end

	slot0:addExpiredTimer(slot1)
	slot0:sendNotification(slot0_0.ATTIREFRAME_ADDED, slot1:clone())
end

slot0_0.updateAttireFrame = function(slot0, slot1)
	local slot2
	slot2 = slot1:getType()

	if slot2 == AttireConst.TYPE_ICON_FRAME then
		assert(slot0.data.iconFrames[slot1.id])

		slot0.data.iconFrames[slot1.id] = slot1
	elseif slot2 == AttireConst.TYPE_CHAT_FRAME then
		assert(slot0.data.chatFrames[slot1.id])

		slot0.data.chatFrames[slot1.id] = slot1
	elseif slot2 == AttireConst.TYPE_COMBAT_UI_STYLE then
		assert(slot0.data.combatUIStyles[slot1.id])

		slot0.data.combatUIStyles[slot1.id] = slot1
	end

	slot0:sendNotification(slot0_0.ATTIREFRAME_UPDATED, slot1:clone())
end

slot0_0.addExpiredTimer = function(slot0_1, slot1_1)
	local slot4, slot5, slot2_1
	slot0_1:removeExpiredTimer(slot1_1)

	if not slot1_1:expiredType() then
		return
	end

	slot2_1 = function()
		local slot0, slot1, slot2
		slot0 = getProxy(PlayerProxy)
		slot1 = slot0:getData()
		slot2 = slot1_1:getType()

		if slot1:getAttireByType(slot2) == slot1_1.id then
			slot1:updateAttireFrame(slot2, 0)
			slot0:updatePlayer(slot1)
		end

		table.insert(slot0_1.expiredChaces, slot1_1)
		slot0_1:sendNotification(slot0_0.ATTIREFRAME_EXPIRED, slot1_1:clone())
	end

	slot4 = slot1_1:getExpiredTime() - pg.TimeMgr.GetInstance():GetServerTime()

	if slot4 > 0 then
		slot5 = slot1_1:getTimerKey()
		slot0_1.timers[slot5] = Timer.New(function ()
			slot2_1()
			slot0_1:removeExpiredTimer(slot1_1)
		end, slot4, 1)

		slot0_1.timers[slot5]:Start()
	else
		slot2_1()
	end
end

slot0_0.removeExpiredTimer = function(slot0, slot1)
	local slot2
	slot2 = slot1:getTimerKey()

	if slot0.timers[slot2] then
		slot0.timers[slot2]:Stop()

		slot0.timers[slot2] = nil
	end
end

slot0_0.remove = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0_0.needTip = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = slot1 or slot0:getDataAndTrophys()

	slot5 = function(slot0)
		slot1 = false

		for slot5, slot6 in pairs(slot0) do
			if slot6:isNew() then
				slot1 = true

				break
			end
		end

		return slot1
	end

	for slot9, slot10 in ipairs({
		slot3.iconFrames,
		slot3.chatFrames,
		slot3.trophys,
		slot3.combatUIStyles
	}) do
		if slot9 == 3 then
			table.insert(slot2, false)
		else
			table.insert(slot2, slot5(slot10))
		end
	end

	return slot2
end

slot0_0.IsShowRedDot = function(slot0)
	return _.any(slot0:needTip(), function (slot0)
		return slot0 == true
	end)
end

slot0_0.getAllData = function(slot0)
	local slot1
	slot1 = {
		iconFrames = {},
		chatFrames = {},
		combatUIStyles = {},
		trophys = getProxy(CollectionProxy):getTrophys(),
		loveTrophys = getProxy(LoveLetterProxy):GetTrophyList()
	}

	for slot5, slot6 in ipairs(slot1_0.all) do
		slot1.iconFrames[slot6] = IconFrame.New({
			id = slot6,
			end_time = slot6 == 0 and 0 or nil
		})
	end

	for slot5, slot6 in ipairs(slot2_0.all) do
		slot1.chatFrames[slot6] = ChatFrame.New({
			id = slot6,
			end_time = slot6 == 0 and 0 or nil
		})
	end

	for slot5, slot6 in ipairs(slot3_0.all) do
		slot1.combatUIStyles[slot6] = CombatUIStyle.New({
			id = slot6
		})
	end

	return slot1
end

return slot0_0
