local slot0_0, slot1_0, slot2_0
slot0_0 = class("ChapterRewardPanel", BaseSubView)

slot0_0.getUIName = function(slot0)
	return "ChapterRewardPanel"
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1._tf

	setText(slot2:Find("window/bg/text"), i18n("desc_defense_reward"))

	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.UIlist = UIItemList.New(slot2:Find("window/bg/panel/list"), slot3:Find("window/bg/panel/list/item"))
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("window/top/btnBack")
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("window/btn_confirm")

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot1_0 = {
	"s",
	"a",
	"b"
}

slot2_0 = function(slot0_1, slot1, slot2_1, slot3_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)

			slot3 = tostring(slot2_1[slot1 + 1] - 1)

			if slot2_1[slot1 + 1] - 1 ~= slot2_1[slot1 + 2] then
				slot3 = tostring(slot2_1[slot1 + 2]) .. "-" .. slot3
			end

			setText(slot2:Find("target/title"), i18n("text_rest_HP") .. "：")
			setText(slot2:Find("target/Text"), slot3)

			slot4_2 = slot3_1[slot1 + 1]

			updateDrop(slot2:Find("award"), slot4_2, {
				hideName = true
			})
			onButton(slot0_1, slot2:Find("award"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
			setActive(slot2:Find("award/mask"), false)
		end
	end)
	slot0_1.UIlist:align(#slot3_1)
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.Enter = function(slot0, slot1)
	local slot3, slot4, slot5, slot11
	slot3 = pg.chapter_defense[slot1.id]

	assert(slot3, "Chapter Detail should only be Defense Type")

	slot4 = Clone(slot3.score)

	table.insert(slot4, 1, slot3.port_hp + 1)

	slot5 = {}

	for slot9, slot10 in ipairs(slot1_0) do
		slot11 = slot3["evaluation_display_" .. slot10]

		if #slot11 > 0 then
			table.insert(slot5, {
				type = slot11[1],
				id = slot11[2],
				count = slot11[3]
			})
		end
	end

	slot2_0(slot0, slot3, slot4, slot5)
	slot0:Show()
	Canvas.ForceUpdateCanvases()
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
