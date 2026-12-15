slot0 = class("Match3Page", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.goBtn = slot0.bg:Find("go")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
end

slot0.OnDataSetting = function(slot0)
	slot0.drop = slot0.activity:getConfig("config_client").drop
	slot0.id = slot0.activity:getConfig("config_client").gameId
	slot0.day = #slot0.drop
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot3, slot4, slot2_1
	setActive(slot0_1.item, false)

	slot1 = getProxy(MiniGameProxy)
	slot4 = slot0_1.activity
	slot2_1 = slot1:GetHubByHubId(slot4:getConfig("config_id"))

	setActive(slot0_1.item, false)

	slot3 = slot0_1.itemList

	slot3:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			local slot5_2
			slot3 = slot2:Find("item")
			slot4 = slot0_1.drop[slot1 + 1]
			slot5_2 = {
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			}

			updateDrop(slot3, slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot4 = slot2:Find("mask")

			setActive(slot2:Find("got"), slot1 < slot2_1.usedtime)
			setActive(slot4, slot1 >= slot2_1.usedtime + slot2_1.count)
		end
	end)

	slot3 = slot0_1.itemList

	slot3:align(slot0_1.day)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot0_1.id)
	end)
end

slot0.OnUpdateFlush = function(slot0)
	slot0.itemList:align(slot0.day)
end

slot0.OnDestroy = function(slot0)
end

return slot0
