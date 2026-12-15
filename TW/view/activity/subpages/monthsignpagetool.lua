slot0 = class("MonthSignPageTool")

slot0.Ctor = function(slot0, slot1)
	slot0._event = slot1
end

slot0.onAcheve = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = nil

	slot4_1 = function()
		local slot0, slot1
		if slot3_1 and coroutine.status(slot3_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot3_1)

			assert(slot0, slot1)
		end
	end

	slot3_1 = coroutine.create(function ()
		local slot0, slot1, slot3, slot4, slot5
		if table.getCount(slot1_1) > 0 then
			local slot6_2, slot7_2
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.MONTH_SIGN_ACTIVITY_ID)
			slot1 = pg.activity_month_sign[slot0.data2].resign_count
			slot3 = pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "*t")

			if slot0:getSpecialData("reMonthSignDay") ~= nil then
				slot0_1.reMonthSignItems = slot0_1.reMonthSignItems and slot0_1.reMonthSignItems or {}

				for slot7_2, slot8 in pairs(slot1_1) do
					table.insert(slot0_1.reMonthSignItems, slot8)
				end

				if slot3.day > #slot0.data1_list and slot0.data3 < slot1 then
					Timer.New(function ()
						slot2_1()
					end, 0.3, 1):Start()

					return
				else
					slot0_1._event:emit(MonthSignPage.SHOW_RE_MONTH_SIGN, slot0_1.reMonthSignItems, slot4_1)

					slot1_1 = slot0_1.reMonthSignItems
				end
			else
				slot0_1.reMonthSignItems = nil

				slot0_1._event:emit(BaseUI.ON_AWARD, {
					items = slot1_1,
					removeFunc = slot4_1
				})
			end

			coroutine.yield()

			slot5 = _.filter(slot1_1, function (slot0)
				return slot0.type == DROP_TYPE_OPERATION
			end)
			slot4 = #_.filter(slot1_1, function (slot0)
				return slot0.type == DROP_TYPE_SHIP
			end) + #slot5
			slot6_2 = getProxy(BayProxy)
			slot7_2 = slot6_2:getNewShip(true)

			_.each(slot5, function (slot0)
				table.insert(slot7_2, slot6_2:getShipById(slot0.id))
			end)

			if slot4 <= (pg.gameset.award_ship_limit and pg.gameset.award_ship_limit.key_value or 20) then
				for slot12 = math.max(1, #slot7_2 - slot4 + 1), #slot7_2 do
					slot0_1._event:emit(ActivityMediator.OPEN_LAYER, Context.New({
						mediator = NewShipMediator,
						viewComponent = NewShipLayer,
						data = {
							ship = slot7_2[slot12]
						},
						onRemoved = slot4_1
					}))
					coroutine.yield()
				end
			end

			for slot12, slot13 in pairs(slot1_1) do
				if slot13.type == DROP_TYPE_SKIN then
					if pg.ship_skin_template[slot13.id].skin_type ~= ShipSkin.SKIN_TYPE_REMAKE then
						slot0_1._event:emit(ActivityMediator.OPEN_LAYER, Context.New({
							mediator = NewSkinMediator,
							viewComponent = NewSkinLayer,
							data = {
								skinId = slot13.id
							},
							onRemoved = slot4_1
						}))
					end

					coroutine.yield()
				end
			end
		end

		if slot2_1 then
			slot2_1()
		end
	end)

	slot4_1()
end

return slot0
