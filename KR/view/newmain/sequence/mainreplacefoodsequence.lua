local slot0_0
slot0_0 = class("MainReplaceFoodSequence")

slot0_0.Execute = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ActivityProxy):getActiveBannerByType(GAMEUI_BANNER_10)

	if slot2 then
		slot0:Repalce(slot2, slot1)
	else
		slot0:Revert()
		slot1()
	end
end

slot0_0.Repalce = function(slot0, slot1_1, slot2_1)
	local slot3_1
	if slot0_0.backUp then
		slot2_1()

		return
	end

	slot3_1 = nil
	slot3_1 = coroutine.wrap(function ()
		local slot0, slot1
		onNextTick(slot3_1)
		coroutine.yield()

		slot0 = pg.item_data_statistics[50004]
		slot0_0.backUp = {
			icon = slot0.icon,
			name = slot0.name,
			display = slot0.display
		}

		onNextTick(slot3_1)
		coroutine.yield()

		slot0.icon = "Props/" .. slot1_1.pic
		slot1 = string.split(slot1_1.param, "|")
		slot0.name = slot1[1]
		slot0.display = slot1[2]
		pg.benefit_buff_template[1].icon = "Props/" .. slot1_1.pic

		slot2_1()
	end)

	slot3_1()
end

slot0_0.Revert = function(slot0)
	local slot1
	if slot0_0.backUp then
		slot1 = pg.item_data_statistics[50004]
		slot1.icon = slot0_0.backUp.icon
		slot1.name = slot0_0.backUp.name
		slot1.display = slot0_0.backUp.display
		pg.benefit_buff_template[1].icon = slot0_0.backUp.icon
		slot0_0.backUp = nil
	end
end

return slot0_0
