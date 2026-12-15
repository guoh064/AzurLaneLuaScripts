local slot0_0
slot0_0 = class("Day7LoginPage", import("...base.BaseActivityPage"))

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/activityuipage/day7_login_atlas"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.labelDay = slot0._tf:Find("days")
	slot0.items = slot0._tf:Find("items")
	slot0.item = slot0._tf:Find("item")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_7_day_sign[slot0.activity:getConfig("config_id")]
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot5
	setActive(slot0_1.item, false)

	for slot4 = 1, 7 do
		local slot7_1
		slot5 = cloneTplTo(slot0_1.item, slot0_1.items)
		slot7_1 = Drop.Create(slot0_1.config.front_drops[slot4])

		updateDrop(slot5:Find("item"), slot7_1)
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot6
	slot4 = slot0.labelDay

	GetImageSpriteFromAtlasAsync("ui/activityuipage/day7_login_atlas", string.format("0%d", math.max(slot0.activity.data1, 1)), slot4, true)

	for slot4 = 1, 7 do
		slot5 = slot0.items:GetChild(slot4 - 1)
		slot6 = slot4 <= slot0.activity.data1

		GetImageSpriteFromAtlasAsync("ui/activityuipage/day7_login_atlas", string.format("day%d", slot4) .. (slot6 and "_sel" or ""), slot5:Find("day"), true)
		setActive(slot5:Find("got"), slot6)
	end
end

slot0_0.OnDestroy = function(slot0)
	clearImageSprite(slot0.bg)
	removeAllChildren(slot0.items)
end

return slot0_0
