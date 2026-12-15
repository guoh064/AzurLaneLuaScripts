slot0 = class("LightLoginTemplatePage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.bar = slot0.bg:Find("bar")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
end

slot0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_7_day_sign[slot0.activity:getConfig("config_id")]
	slot0.Day = #slot0.config.front_drops
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot4_2 = Drop.Create(slot0_1.config.front_drops[slot1 + 1])

			updateDrop(slot2:Find("item"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
			GetImageSpriteFromAtlasAsync("ui/share/light_login_atlas", "DAY" .. slot1 + 1, slot2:Find("day"), true)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 < slot0_1.nday

			setActive(slot2:Find("got"), slot3)
			setActive(slot2:Find("get"), slot3)
			setActive(slot2:Find("bg"), not slot3)
		end
	end)
end

slot0.OnUpdateFlush = function(slot0)
	slot0.nday = slot0.activity.data1

	slot0.itemList:align(slot0.Day)
	setFillAmount(slot0.bar, slot0.nday / slot0.Day)
end

slot0.OnDestroy = function(slot0)
	clearImageSprite(slot0.bg)
	removeAllChildren(slot0.items)
end

return slot0
