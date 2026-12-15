local slot0_0
slot0_0 = class("AnniversaryIslandHotSpringMediator", import("view.activity.BackHills.NewYearFestival.NewYearHotSpringMediator"))

slot0_0.register = function(slot0_1)
	local slot2, slot1_1
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2)
		slot0_1:OnSelShips(slot1, slot2)
	end)

	slot1_1 = getProxy(ActivityProxy)
	slot1_1 = slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)
	slot0_1.activity = slot1_1
	slot2 = slot0_1.viewComponent

	slot2:SetActivity(slot1_1)
	slot0_1:bind(slot0_0.OPEN_INFO, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = AnniversaryIslandSpringShipSelectMediator,
			viewComponent = AnniversaryIslandSpringShipSelectLayer,
			data = {
				actId = slot1_1.id
			}
		}))
	end)
end

slot0_0.OnSelected = function(slot0, slot1, slot2_1, slot3)
	local slot5, slot7, slot4_1, slot6_1_1, slot7_1
	slot5 = slot0.activity
	slot4_1 = Clone(slot5:GetShipIds())
	slot7 = slot0.activity

	_.each(_.range(slot7:GetSlotCount()), function (slot0)
		slot4_1[slot0] = slot4_1[slot0] or 0
	end)

	if slot2_1 == nil or #slot2_1 == 0 then
		if slot4_1[slot1] > 0 then
			slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
				activity_id = slot0.activity.id,
				cmd = Spring2Activity.OPERATION_SETSHIP,
				kvargs1 = {
					{
						value = 0,
						key = slot1
					}
				}
			})
		end

		existCall(slot3)

		return
	end

	slot5 = _.filter(slot2_1, function (slot0)
		return not table.contains(slot4_1, slot0)
	end)

	table.Foreach(slot4_1, function (slot0, slot1)
		if slot1 == 0 or table.contains(slot2_1, slot1) then
			return
		end

		slot4_1[slot0] = 0
	end)

	if #slot5 == 1 and slot4_1[slot1] == 0 then
		slot4_1[slot1] = slot5[1]
	else
		local slot6_1
		slot6_1 = 0

		_.each(slot5, function (slot0)
			while slot6_1 <= #slot4_1 do
				slot6_1 = slot6_1 + 1

				if slot4_1[slot6_1] == 0 then
					break
				end
			end

			slot4_1[slot6_1] = slot0
		end)
	end

	slot6_1_1 = {}
	slot7_1 = slot0.activity
	slot7_1 = slot7_1:GetShipIds()

	table.Foreach(slot4_1, function (slot0, slot1)
		if (slot7_1[slot0] or 0) ~= slot1 then
			table.insert(slot6_1_1, {
				key = slot0,
				value = slot1
			})
		end
	end)

	if #slot6_1_1 > 0 then
		slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
			activity_id = slot0.activity.id,
			cmd = Spring2Activity.OPERATION_SETSHIP,
			kvargs1 = slot6_1_1
		})
	end

	slot3()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		slot0_0.OPEN_CHUANWU
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == nil then
		-- Nothing
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_HOTSPRING_2 then
			slot0.activity = slot3

			slot0.viewComponent:SetActivity(slot3)
			slot0.viewComponent:UpdateView()
		end
	elseif slot2 == slot0_0.OPEN_CHUANWU then
		slot0.viewComponent:emit(slot0_0.OPEN_CHUANWU, unpack(slot3))
	end
end

return slot0_0
