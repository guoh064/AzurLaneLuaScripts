local slot0_0
slot0_0 = class("AmusementParkShopMediator", import("view.base.ContextMediator"))
slot0_0.ON_ACT_SHOPPING = "AmusementParkShopMediator:ON_ACT_SHOPPING"
slot0_0.GO_SCENE = "GO_SCENE"

slot0_0.register = function(slot0_1)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SHOP_PROGRESS_REWARD)

	assert(slot2, "Activity Type ACTIVITY_TYPE_SHOP_PROGRESS_REWARD Not exist")
	slot0_1:TransActivity2ShopData(slot2)
	slot0_1:AddSpecialList(slot2)
	slot0_1:bind(slot0_0.ON_ACT_SHOPPING, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.ACTIVITY_SHOP_PROGRESS_REWARD, {
			activity_id = slot1,
			cmd = slot2,
			arg1 = slot3,
			arg2 = slot4
		})
	end)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:HandleSpecialReach(slot2)
end

slot0_0.TransActivity2ShopData = function(slot0, slot1)
	if slot1 and not slot1:isEnd() then
		slot0.viewComponent:SetShop(ActivityShop.New(slot1))
	end
end

slot0_0.AddSpecialList = function(slot0, slot1)
	local slot2
	slot2 = {}

	if pg.gameset.activity_lottery_rewards then
		slot3 = ipairs
		slot4 = pg.gameset.activity_lottery_rewards.description or {}

		for slot6, slot7 in slot3(slot4) do
			slot8 = Drop.Create(slot7[2])
			slot8.HasGot = table.contains(slot1.data3_list, slot7[1])

			table.insert(slot2, slot8)
		end
	end

	slot0.viewComponent:SetSpecial(slot2)
end

slot0_0.HandleSpecialReach = function(slot0, slot1)
	if not pg.gameset.activity_lottery_rewards or not pg.gameset.activity_lottery_rewards.description then
		return
	end

	slot2 = _.reduce(slot1.data2_list, 0, function (slot0, slot1)
		return slot0 + slot1
	end)

	for slot6, slot7 in ipairs(pg.gameset.activity_lottery_rewards.description) do
		if slot7[1] <= slot2 and not table.contains(slot1.data3_list, slot7[1]) then
			slot0:sendNotification(GAME.ACTIVITY_SHOP_PROGRESS_REWARD, {
				cmd = 2,
				arg2 = 0,
				activity_id = slot1.id,
				arg1 = slot7[1]
			})

			return true
		end
	end

	return false
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityShopWithProgressRewardCommand.SHOW_SHOP_REWARD
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_SHOP_PROGRESS_REWARD then
			slot4 = slot3_1

			slot0_1:TransActivity2ShopData(slot4)
			slot0_1:AddSpecialList(slot4)
			slot0_1.viewComponent:UpdateView()
			slot0_1:HandleSpecialReach(slot4)
		end
	elseif slot2 == ActivityShopWithProgressRewardCommand.SHOW_SHOP_REWARD then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			if slot3_1.shopType == 1 then
				slot0_1.viewComponent:ShowShipWord(i18n("amusementpark_shop_success"))
			elseif slot3_1.shopType == 2 then
				slot0_1.viewComponent:ShowShipWord(i18n("amusementpark_shop_special"))
			end

			existCall(slot3_1.callback)
		end)
	end
end

return slot0_0
