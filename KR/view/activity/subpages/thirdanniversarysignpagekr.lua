local slot0_0
slot0_0 = class("ThirdAnniversarySignPageKR", import(".TemplatePage.LoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("mask/items")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
	slot0.initItems = {}
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		slot0_1.nday = slot0_1.activity.data1

		if slot0 == UIItemList.EventUpdate then
			if not table.contains(slot0_1.initItems, slot1) then
				local slot5_2
				slot3 = slot2:Find("item")
				slot4 = slot0_1.config.front_drops[slot1 + 1]
				slot5_2 = {
					type = slot4[1],
					id = slot4[2],
					count = slot4[3]
				}

				updateDrop(slot3, slot5_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(BaseUI.ON_DROP, slot5_2)
				end, SFX_PANEL)
				table.insert(slot0_1.initItems, slot1)
			end

			setActive(slot2:Find("got"), slot1 < slot0_1.nday)
		end
	end)
	print(slot0_1.nday)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)

	slot0.nday = slot0.activity.data1

	eachChild(slot0.items, function (slot0)
	end)
	print("1222222222222222222222222222222222222")
end

return slot0_0
