local slot0_0
slot0_0 = class("MonopolyCar2024PickPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MonopolyCar2024PickUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot0_1.confirmBtn = slot0_1._tf:Find("confirm")
	slot0_1.anim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.anim:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetEndEvent(function ()
		slot0_0.super.Hide(slot0_1)
	end)

	slot0_1.items = {
		slot0_1._tf:Find("list/1"),
		slot0_1._tf:Find("list/2"),
		slot0_1._tf:Find("list/3")
	}

	setText(slot0_1._tf:Find("title/Text"), i18n("MonopolyCar2024Game_pick_tip"))
	setText(slot0_1.confirmBtn:Find("Text"), i18n("MonopolyCar2024Game_sel_label"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.selectedId = 0

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.selectedId <= 0 then
			return
		end

		if slot0_1.callback then
			slot0_1.callback(slot0_1.selectedId)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateList = function(slot0_1)
	local slot6
	for slot4_1, slot5 in ipairs(slot0_1.items) do
		slot6 = table.contains(slot0_1.banList, slot4_1)

		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.selectedId = slot4_1
			end
		end, SFX_PANEL)
		setToggleEnabled(slot5, not slot6)
		warning(slot4_1, slot6)
		setActive(slot5:Find(slot4_1 .. "/active"), not slot6)
		setActive(slot5:Find(slot4_1 .. "/coin"), slot0_1.banCount < 3 and not slot6)

		if not slot6 then
			triggerToggle(slot5, true)
		end
	end
end

slot0_0.Show = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0_0.super.Show(slot0)

	slot0.activityId = slot1
	slot0.turnCnt = slot4
	slot0.banCount = #slot2

	if slot0.banCount >= 3 then
		slot0.banList = {}
	else
		slot0.banList = slot2
	end

	slot0.callback = slot5

	slot0:UpdateList()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0.anim:Play("anim_monopolycar_pick_in")
	slot0:CheckAuto(slot3)
end

slot0_0.CheckAuto = function(slot0, slot1)
	local slot2
	if not slot1 then
		return
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot0.items) do
		if not table.contains(slot0.banList, slot6) then
			table.insert(slot2, slot6)
		end
	end

	slot0.selectedId = slot2[math.random(1, #slot2)]

	if slot0.callback then
		slot0.callback(slot0.selectedId)
	end
end

slot0_0.Hide = function(slot0)
	slot0.anim:Play("anim_monopolycar_pick_out")

	for slot4, slot5 in ipairs(slot0.items) do
		triggerToggle(slot5, false)
	end

	slot0.selectedId = 0

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
