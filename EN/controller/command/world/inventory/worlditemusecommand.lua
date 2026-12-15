slot0 = class("WorldItemUseCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.itemID
	slot4_1 = slot2.count
	slot5_1 = slot2.args
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(33301, {
		id = slot3_1,
		count = slot4_1,
		arg = slot5_1
	}, 33302, function (slot0_2)
		local slot6
		if slot0_2.result == 0 then
			local slot1_2, slot2_2, slot4_2
			slot1_2 = {}
			slot2_2 = nowWorld()

			slot2_2:GetInventoryProxy():RemoveItem(slot3_1, slot4_1)

			slot4_2 = WorldItem.New({
				id = slot3_1,
				count = slot4_1
			})
			slot6 = slot4_2:getWorldItemType()

			switch(slot6, {
				[WorldItem.UsageBuff] = function ()
					local slot0
					slot0 = slot4_2:getItemBuffID()

					for slot4, slot5 in ipairs(slot5_1) do
						slot2_2:GetShip(slot5):AddBuff(slot0, slot4_2.count)
					end
				end,
				[WorldItem.UsageHPRegenerate] = function ()
					local slot0
					slot0 = slot4_2:getItemRegenerate() * slot4_2.count

					for slot4, slot5 in ipairs(slot5_1) do
						slot2_2:GetShip(slot5):Regenerate(slot0)
					end
				end,
				[WorldItem.UsageHPRegenerateValue] = function ()
					local slot0
					slot0 = slot4_2:getItemRegenerate() * slot4_2.count

					for slot4, slot5 in ipairs(slot5_1) do
						slot2_2:GetShip(slot5):RegenerateValue(slot0)
					end
				end,
				[WorldItem.UsageRecoverAp] = function ()
					slot2_2.staminaMgr:ExchangeStamina(slot4_2:getItemStaminaRecover() * slot4_2.count)
					slot0_1:sendNotification(GAME.WORLD_STAMINA_EXCHANGE_DONE)
				end,
				[WorldItem.UsageWorldFlag] = function ()
					local slot1
					slot1 = slot4_2:getItemFlagKey()

					switch(slot1, {
						function ()
							slot2_2:SetGlobalFlag("treasure_flag", true)

							slot1_2 = PlayerConst.addTranDrop(slot0_2.drop_list)
						end
					})
				end
			}, function ()
				slot1_2 = PlayerConst.addTranDrop(slot0_2.drop_list)
			end)
			slot0_1:sendNotification(GAME.WORLD_ITEM_USE_DONE, {
				drops = slot1_2,
				item = slot4_2
			})

			return
		end

		if PLATFORM_CODE == PLATFORM_CHT then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("Operation Siren item usage failure:" .. slot0_2.result))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n1("Operation Siren item usage failure:" .. slot0_2.result))
		end
	end)
end

return slot0
