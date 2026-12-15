slot0 = class("ActivityBossPtAwardSubPanel", import("view.base.BaseSubPanel"))

slot0.getUIName = function(slot0)
	return "ActivitybonusWindow_btnVer"
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.scrollPanel = slot1:Find("window/panel")
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.UIlist = UIItemList.New(slot2:Find("window/panel/list"), slot3:Find("window/panel/list/item"))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("window/pt/Text")
	slot0_1.totalTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("window/pt/title")
	slot0_1.totalTitleTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("window/top/btnBack")
	slot1 = slot0_1._tf
	slot0_1.btn_banned = slot1:Find("window/btn_banned")
	slot1 = slot0_1._tf
	slot0_1.btn_get = slot1:Find("window/btn_get")
	slot1 = slot0_1._tf
	slot0_1.btn_got = slot1:Find("window/btn_got")
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg_dark"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btn_get, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})
	end, SFX_PANEL)
end

slot0.UpdateView = function(slot0, slot1)
	local slot7, slot9, slot10
	slot0.ptData = slot1
	slot2 = slot1.dropList
	slot3 = slot1.targets
	slot4 = slot1.level
	slot5 = slot1.count
	slot7 = slot1:GetRes():getName()

	if slot1.type == 2 then
		slot9 = i18n("pt_count", i18n("pt_cosume", slot7))
		slot0.cntTitle = i18n("pt_total_count", i18n("pt_cosume", slot7))
		slot0.resTitle = slot9
	else
		slot9 = i18n("pt_count", slot7)
		slot0.cntTitle = i18n("pt_total_count", slot7)
		slot0.resTitle = slot9
	end

	slot9 = slot0.ptData:CanGetAward()
	slot10 = slot0.ptData:GetBossProgress()

	setActive(slot0.btn_get, slot9)
	setActive(slot0.btn_banned, not slot9)
	slot0:UpdateList(slot2, slot3, slot4, slot10)
	Canvas.ForceUpdateCanvases()
end

slot0.UpdateList = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	assert(#slot1_1 == #slot2_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot6, slot5_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1_1[slot1 + 1]

		setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
		setText(slot2:Find("target/Text"), slot2_1[slot1 + 1])
		setText(slot2:Find("target/title"), slot0_1.resTitle)

		slot5_2 = {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}

		updateDrop(slot2:Find("award"), slot5_2, {
			hideName = true
		})
		onButton(slot0_1, slot2:Find("award"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot5_2)
		end, SFX_PANEL)
		setActive(slot2:Find("award/mask"), slot1 + 1 <= slot3_1)

		slot6 = slot0_1.ptData.progress_target[slot1 + 1] < slot4_1

		setActive(slot2:Find("mask"), slot6)

		if slot6 then
			setText(slot2:Find("mask/Text"), i18n("world_boss_award_limit", math.round(slot0_1.ptData.progress_target[slot1 + 1] / 100)))
		end

		setActive(slot2:Find("award/mask/Image"), slot1 + 1 <= slot3_1)
	end)
	slot0_1.UIlist:align(#slot1_1)
	scrollTo(slot0_1.scrollPanel, 0, 1 - slot3_1 * 166 / (#slot2_1 * 166 + 20 - 570))
end

slot0.OnShow = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.viewParent._tf)
end

return slot0
