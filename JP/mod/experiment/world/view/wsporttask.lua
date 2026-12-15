slot0 = class("WSPortTask", import("...BaseEntity"))
slot0.Fields = {
	btnOnGoing = "userdata",
	txDesc = "userdata",
	onDrop = "function",
	transform = "userdata",
	timer = "number",
	btnInactive = "userdata",
	btnFinished = "userdata",
	task = "table",
	rtRarity = "userdata",
	rtType = "userdata",
	progress = "userdata",
	txProgress = "userdata",
	onButton = "function",
	rtName = "userdata",
	rfAwardPanle = "userdata",
	rfItemTpl = "userdata"
}
slot0.Listeners = {
	onTaskUpdate = "OnTaskUpdate"
}

slot0.Build = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)
	slot0:Init(slot1)
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0.Init = function(slot0, slot1)
	slot0.transform = slot1
	slot0.rtType = slot1:Find("type")
	slot0.rtRarity = slot1:Find("rarity")
	slot0.rtName = slot1:Find("name")
	slot0.txDesc = slot1:Find("desc")
	slot0.btnInactive = slot1:Find("button/inactive")
	slot0.btnOnGoing = slot1:Find("button/ongoing")
	slot0.btnFinished = slot1:Find("button/finished")
	slot0.progress = slot1:Find("name/slider")
	slot0.txProgress = slot1:Find("name/slider_progress")
	slot0.rfAwardPanle = slot1:Find("award_panel/content")
	slot0.rfItemTpl = slot1:Find("item_tpl")
end

slot0.Setup = function(slot0, slot1)
	slot0.task = slot1

	slot0:OnTaskUpdate()
end

slot0.OnTaskUpdate = function(slot0_1)
	local slot2, slot7
	setImageColor(slot0_1.rtName, slot0_1.task.config.type == 5 and Color(0.058823529411764705, 0.0784313725490196, 0.10980392156862745, 0.3) or Color(0.5450980392156862, 0.596078431372549, 0.8196078431372549, 0.3))
	setText(slot0_1.rtName:Find("Text"), slot0_1.task.config.name)
	setText(slot0_1.txDesc, slot0_1.task.config.description)
	GetImageSpriteFromAtlasAsync("ui/worldportui_atlas", pg.WorldToastMgr.Type2PictrueName[slot0_1.task.config.type], slot0_1.rtType, true)
	GetImageSpriteFromAtlasAsync("ui/worldportui_atlas", "rarity_" .. slot0_1.task.config.rank, slot0_1.rtRarity, true)
	removeAllChildren(slot0_1.rfAwardPanle)

	for slot5, slot6 in ipairs(slot0_1.task.config.show) do
		local slot8_1
		slot7 = cloneTplTo(slot0_1.rfItemTpl, slot0_1.rfAwardPanle)
		slot8_1 = {
			type = slot6[1],
			id = slot6[2],
			count = slot6[3]
		}

		updateDrop(slot7, slot8_1)
		onButton(slot0_1, slot7, function ()
			slot0_1.onDrop(slot8_1)
		end, SFX_PANEL)
		setActive(slot7, true)
	end

	setActive(slot0_1.rfItemTpl, false)

	slot2 = slot0_1.task:getState()

	setActive(slot0_1.btnInactive, slot2 == WorldTask.STATE_INACTIVE)
	setActive(slot0_1.btnOnGoing, slot2 == WorldTask.STATE_ONGOING)
	setActive(slot0_1.btnFinished, slot2 == WorldTask.STATE_FINISHED)
	setActive(slot0_1.txProgress, false)
	setActive(slot0_1.progress, false)
end

return slot0
