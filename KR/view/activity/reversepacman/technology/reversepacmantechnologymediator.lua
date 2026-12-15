local slot0_0
slot0_0 = class("ReversePacmanTechnologyMediator", import("view.base.ContextMediator"))
slot0_0.CMD_GIFT = "ReversePacmanTechnologyMediator::CMD_GIFT"
slot0_0.CMD_SELECTED_OPTIONAL = "ReversePacmanTechnologyMediator::CMD_SELECTED_OPTIONAL"
slot0_0.BUY_SHOP_ITEM = "ReversePacmanTechnologyMediator::BUY_SHOP_ITEM"

slot0_0.register = function(slot0_1)
	local slot2_1
	slot2_1 = ReversePacmanTools.GetActivity().id

	slot0_1:bind(slot0_0.CMD_GIFT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REVERSE_PACMAN_GIFT_ROLE, {
			activityID = slot2_1,
			roleID = slot1.roleID,
			itemID = slot1.itemID
		})
	end)
	slot0_1:bind(slot0_0.CMD_SELECTED_OPTIONAL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REVERSE_PACMAN_ADD_FAVORABILITY, {
			activityID = slot2_1,
			roleID = slot1.roleID
		})
	end)
	slot0_1:bind(slot0_0.BUY_SHOP_ITEM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			arg2 = 1,
			activity_id = slot1.activityID,
			arg1 = slot1.shopID
		})
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.REVERSE_PACMAN_GIFT_ROLE_DONE] = function (slot0, slot1)
			local slot2
			slot2 = ReversePacmanTools.GetActivity()

			if slot2:GetGiftTip() then
				slot2:SetGiftTip()
			end

			slot0.viewComponent:RefreshTips()
			slot0:sendNotification(GAME.REVERSE_PACMAN_REFRESH_TIP)
			slot0.viewComponent:emit(ReversePacmanTechnologyHrView.GIFT_SUCCESS, slot1:getBody())
		end,
		[STORY_EVENT.OPTION_SELECTED] = function (slot0, slot1)
			slot0.viewComponent:emit(ReversePacmanTechnologyHrView.STORY_SELECTED_OPTIONAL, slot1:getBody())
		end,
		[GAME.REVERSE_PACMAN_ADD_FAVORABILITY_DONE] = function (slot0, slot1)
			slot0.viewComponent:emit(ReversePacmanTechnologyHrView.STORY_ADD_FAVORABILITY, slot1:getBody())
		end,
		[ShopsProxy.ACTIVITY_SHOP_GOODS_UPDATED] = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1:getBody().goodsId
			slot3 = ReversePacmanTools.GetActivity()

			if table.keyof(slot3:getConfig("config_client").technologyShopIDList, slot2) then
				if slot3:GetRoleSkillTip() then
					slot3:SetRoleSkillTip()
				end
			elseif slot3:GetPlayerSkillTip() then
				slot3:SetPlayerSkillTip()
			end

			slot0.viewComponent:emit(ReversePacmanTechnologyRoleSkillView.BUY_SHOP_ITEM_SUCCESS, slot2)
		end,
		[ActivityProxy.ACTIVITY_SHOP_SHOW_AWARDS] = function (slot0, slot1)
			slot2 = slot1:getBody()

			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2.awards, slot2.callback)
		end,
		[PlayerProxy.UPDATED] = function (slot0, slot1)
			slot0.viewComponent:RefreshTips()
			slot0:sendNotification(GAME.REVERSE_PACMAN_REFRESH_TIP)
			slot0.viewComponent:emit(ReversePacmanTechnologyRoleSkillView.REFRESH_ITEM_CNT)
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
