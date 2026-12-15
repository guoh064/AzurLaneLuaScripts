slot0 = class("AccountSearchCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot6_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.update
	slot6_1 = getProxy(UserProxy):getData()
	slot8 = {}
	slot9_1 = false

	for slot13, slot14_1 in pairs(getProxy(ServerProxy).data) do
		table.insert(slot8, function (slot0_2)
			local slot1, slot2, slot4, slot3_2
			slot1 = slot14_1
			slot1 = slot1:getHost()
			slot2 = slot14_1
			slot2 = slot2:getPort()
			slot3_2 = nil
			slot4 = pg.SimpleConnectionMgr.GetInstance()

			slot4:Disconnect()

			slot4 = pg.SimpleConnectionMgr.GetInstance()

			slot4:SetErrorCB(function ()
				if not slot3_2 then
					slot9_1 = true

					slot4_1({
						isFail = true,
						id = slot14_1.id
					})
					slot0_2()
				end
			end)

			slot4 = pg.SimpleConnectionMgr.GetInstance()

			slot4:Connect(slot1, slot2, function ()
				local slot0
				slot0 = pg.SimpleConnectionMgr.GetInstance()

				slot0:Send(10026, {
					account_id = slot6_1.uid
				}, 10027, function (slot0)
					if slot0.user_id and slot0.user_id ~= 0 and slot0.level and slot0.level > 0 then
						slot4_1({
							id = slot14_1.id,
							user_id = slot0.user_id,
							level = slot0.level
						})
					else
						slot4_1({
							id = slot14_1.id
						})
					end

					slot3_2 = slot14_1.id

					slot0_2()
				end, nil, 0.5)
			end, 0.5)
		end)
	end

	seriesAsync(slot8, function ()
		slot3_1()

		if slot9_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("query_role_fail_and_retry"))
		end
	end)
end

return slot0
