local slot0_0
slot0_0 = class("CourtYardBuffPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CourtYardBuffListPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/list/content"), slot0._tf:Find("frame/list/content/tpl"))
	slot0.totalExp = slot0._tf:Find("frame/subtitle/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/title"), i18n("courtyard_label_exp_addition"))
	setText(slot0._tf:Find("frame/subtitle"), i18n("courtyard_label_total_exp_addition"))

	slot0.timers = {}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:Flush(slot1)

	slot0.list = slot1
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = 0
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot1) do
		if slot8:getLeftTime() > 0 then
			table.insert(slot3_1, slot8)
		end
	end

	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			updateDrop(slot2:Find("award"), {
				count = 0,
				type = DROP_TYPE_BUFF,
				id = slot3.id
			})
			setText(slot2:Find("Text"), slot3:getConfig("desc"))
			slot0_1:AddTimer(slot2:Find("time"), slot3)

			slot2_1 = slot2_1 + tonumber(slot3:getConfig("benefit_effect"))
		end
	end)
	slot0_1.uiItemList:align(#slot3_1)

	slot0_1.totalExp.text = slot2_1 .. "%"
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot0_1:RemoveTimer(slot2_1.id)

	slot3 = Timer.New(function ()
		local slot0, slot1
		slot0 = slot2_1:getLeftTime()

		if slot0 > 0 then
			slot1 = pg.TimeMgr.GetInstance():DescCDTime(slot0)

			setText(slot1_1, slot0 <= 600 and setColorStr(slot1, COLOR_RED) or setColorStr(slot1, "#72bc42"))
		else
			slot0_1:RemoveTimer(slot2_1.id)
			slot0_1:Flush(slot0_1.list)
		end
	end, 1, -1)

	slot3.func()
	slot3:Start()

	slot0_1.timers[slot2_1.id] = slot3
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.RemoveAllTimer = function(slot0)
	slot1 = pairs
	slot2 = slot0.timers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveAllTimer()
end

return slot0_0
