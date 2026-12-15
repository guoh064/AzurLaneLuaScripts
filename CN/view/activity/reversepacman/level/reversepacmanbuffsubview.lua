local slot0_0
slot0_0 = class("ReversePacmanBuffSubView", import("view.base.BaseSubView"))
slot0_0.LOCAL_SAVE_KEY = "ReversePacmanBuff"

slot0_0.getUIName = function(slot0)
	return "ReversePacmanBuffPanel"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	onButton(slot0_1, slot0_1.uiMaskTF, function ()
		slot0_1:Hide()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SOUND_BACK)

	slot3 = slot0_1.uiContentTF
	slot0_1.buffUIList = UIItemList.New(slot0_1.uiContentTF, slot3:Find("tpl"))
	slot1 = slot0_1.buffUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitBuffTpl(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateBuffTpl(slot1, slot2)
		end
	end)

	slot3 = slot0_1.uiSlotsTF
	slot0_1.slotUIList = UIItemList.New(slot0_1.uiSlotsTF, slot3:Find("tpl"))
	slot1 = slot0_1.slotUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSlotTpl(slot1, slot2)
		end
	end)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN)
	slot0.slotCnt = slot1
	slot0.selSlot = 1
	slot0.owndBuffIds, slot0.owndBuffCnts = slot0:GetOwndBuffs()
	slot0.selBuffIds = slot0_0.GetSelBuffIds(slot0.slotCnt)

	slot0.buffUIList:align(#slot0.owndBuffIds)
	slot0.slotUIList:align(slot0.slotCnt)

	slot0.hideCallback = slot2
end

slot0_0.GetOwndBuffs = function(slot0)
	local slot1, slot2, slot10
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in pairs(ReversePacmanConst.BUFF) do
		slot10 = slot0.activity:GetVitemNumber(pg.activity_chasing_skill[slot7].item_id)

		if slot10 > 0 then
			table.insert(slot1, slot7)
			table.insert(slot2, slot10)
		end
	end

	return slot1, slot2
end

slot0_0.UpdateSlotTpl = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0.selBuffIds[slot1 + 1]
	slot5 = slot4 == 0

	setActive(slot2:Find("empty"), slot5)
	setActive(slot2:Find("icon"), not slot5)
	setActive(slot2:Find("Text"), false)

	if not slot5 then
		LoadImageSpriteAsync(pg.activity_chasing_skill[slot4].icon, "", slot2:Find("icon"))
	end
end

slot0_0.InitBuffTpl = function(slot0, slot1, slot2)
	slot3 = slot0.owndBuffIds[slot1 + 1]
	slot5 = pg.activity_chasing_skill[slot3]
	slot2.name = tostring(slot3)

	setText(slot2:Find("content/name"), slot5.name)
	setText(slot2:Find("content/desc"), string.gsub(slot5.desc, "$1", slot5.param))
	setText(slot2:Find("content/count"), slot0.owndBuffCnts[slot1 + 1])
	LoadImageSpriteAsync(slot5.icon, "", slot2:Find("icon"))
end

slot0_0.UpdateBuffTpl = function(slot0_1, slot1, slot2)
	local slot5, slot3_1, slot4_1, slot6_1
	slot3_1 = slot0_1.owndBuffIds[slot1 + 1]
	slot4_1 = table.contains(slot0_1.selBuffIds, slot3_1)

	setActive(slot2:Find("toggle/sel"), slot4_1)

	slot5 = underscore.all(slot0_1.selBuffIds, function (slot0)
		return slot0 ~= 0
	end)
	slot6_1 = not slot4_1 and slot5

	setGray(slot2:Find("toggle"), slot6_1)
	onButton(slot0_1, slot2:Find("toggle"), function ()
		if slot6_1 then
			return
		end

		if slot4_1 then
			slot0_1.selBuffIds[table.indexof(slot0_1.selBuffIds, slot3_1)] = 0
		else
			slot0_1.selBuffIds[(function ()
				for slot3, slot4 in ipairs(slot0_1.selBuffIds) do
					if slot4 == 0 then
						return slot3
					end
				end
			end)()] = slot3_1
		end

		slot0_1:SortAndSaveSelIds()
		slot0_1.slotUIList:align(slot0_1.slotCnt)
		slot0_1.buffUIList:align(#slot0_1.owndBuffIds)
	end, SFX_PANEL)
end

slot0_0.SortAndSaveSelIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.selBuffIds) do
		if slot6 ~= 0 then
			table.insert(slot1, slot6)
		end
	end

	for slot5 = 1, slot0.slotCnt do
		if slot1[slot5] == nil then
			slot1[slot5] = 0
		end

		slot0_0.SetLocalBuffData(slot5, slot1[slot5])
	end

	slot0.selBuffIds = slot1
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	existCall(slot0.hideCallback)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.GetLocalBuffData = function(slot0)
	return PlayerPrefs.GetInt(slot0_0.LOCAL_SAVE_KEY .. "_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. slot0) or 0
end

slot0_0.SetLocalBuffData = function(slot0, slot1)
	PlayerPrefs.SetInt(slot0_0.LOCAL_SAVE_KEY .. "_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. slot0, slot1)
	PlayerPrefs.Save()
end

slot0_0.GetSelBuffIds = function(slot0)
	local slot1, slot6
	slot1 = {}

	for slot5 = 1, slot0 do
		slot6 = slot0_0.GetLocalBuffData(slot5)

		if slot6 ~= 0 and table.contains(slot1, slot6) then
			slot0_0.SetLocalBuffData(slot5, 0)
		end

		table.insert(slot1, slot6)
	end

	return slot1
end

return slot0_0
