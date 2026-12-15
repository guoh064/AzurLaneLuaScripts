local slot0_0
slot0_0 = class("CompensateMediator", import("view.base.ContextMediator"))
slot0_0.ON_GET_REWARD = "CompensateMediator.ON_GET_REWARD"

slot0_0.register = function(slot0_1)
	local slot1
	slot1 = getProxy(CompensateProxy)

	slot0_1:bind(slot0_0.ON_GET_REWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_COMPENSATE_REWARD, slot1)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.DEAL_COMPENSATE_REWARD_DONE] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			slot0.viewComponent:UpdateOperationDeal()
			slot0:ShowAndCheckDrops(slot2.items)
		end,
		[PlayerProxy.UPDATED] = function (slot0, slot1)
			slot0.viewComponent:UpdateRes()
		end,
		[CompensateProxy.Compensate_Remove] = function (slot0, slot1)
			slot0.viewComponent:UpdateOperationDeal()
		end
	}
end

slot0_0.ShowAndCheckDrops = function(slot0_1, slot1_1)
	local slot2, slot3_1
	if not slot1_1 then
		return
	end

	slot2 = {}

	if #slot1_1 > 0 then
		table.insert(slot2, function (slot0)
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1_1, slot0)
		end)
	end

	slot3_1 = underscore.detect(slot1_1, function (slot0)
		return slot0.type == DROP_TYPE_ITEM and Item.StaticIsExchangeSkinType(slot0:getConfig("type"), slot0:getConfig("virtual_type")) and Item.InTimeLimitSkinAssigned(slot0.id)
	end)

	if slot3_1 then
		table.insert(slot2, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				hideNo = true,
				content = i18n("skin_exchange_usetip", slot3_1:getName()),
				onYes = slot0,
				onNo = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		local slot0, slot1, slot2
		slot0 = nil
		slot1 = getProxy(TechnologyProxy)

		if PlayerPrefs.GetInt("help_research_package", 0) == 0 then
			for slot5, slot6 in ipairs(slot1_1) do
				if slot6.type == DROP_TYPE_ITEM then
					slot0 = checkExist(slot1:getItemCanUnlockBluePrint(slot6.id), {
						1
					})

					if slot0 then
						break
					end
				end
			end
		end

		if slot0 then
			PlayerPrefs.SetInt("help_research_package", 1)
			PlayerPrefs.Save()

			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("help_research_package"),
				show_blueprint = slot0
			})
		end
	end)
end

return slot0_0
