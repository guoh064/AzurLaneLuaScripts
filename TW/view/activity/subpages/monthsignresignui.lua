slot0 = class("MonthSignReSignUI", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "MonthSignReSignUI"
end

slot0.OnInit = function(slot0)
	slot0:InitUI()
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.InitUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.destroyBonusList = slot1:Find("frame/bg/scrollview/list")
	slot1 = slot0_1.destroyBonusList
	slot0_1.itemTpl = slot1:Find("item_tpl")
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/title_text/Text"), i18n("month_sign_resign"))

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/top/btnBack"), function ()
		slot0_1:Destroy()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/actions/confirm_btn"), function ()
		slot0_1:Destroy()
	end, SFX_UI_EQUIPMENT_RESOLVE)
end

slot0.setAwardShow = function(slot0, slot1, slot2)
	slot0.awards = slot1
	slot0.callback = slot2

	slot0:displayAwards()
end

slot0.OnDestroy = function(slot0)
	slot0.selectedIds = nil

	if slot0.callback then
		slot0.callback()

		slot0.callback = nil
	end

	slot0.awards = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.displayAwards = function(slot0_1)
	local slot5, slot7, slot8, slot9
	assert(#slot0_1.awards ~= 0, "items数量不能为0")
	removeAllChildren(slot0_1.destroyBonusList)

	for slot4 = 1, #slot0_1.awards do
		local slot6_1
		slot5 = cloneTplTo(slot0_1.itemTpl, slot0_1.destroyBonusList):Find("bg")
		slot6_1 = slot0_1.awards[slot4]

		updateDrop(tf(slot5), slot6_1, {
			fromAwardLayer = true
		})
		setActive(findTF(slot5, "bonus"), slot6_1.riraty)

		slot7 = findTF(slot5, "name")
		slot8 = findTF(slot5, "name_mask")
		slot9 = findTF(slot5, "name_mask/name"):GetComponent("ScrollText")

		setActive(slot7, false)
		setActive(slot8, true)
		slot9:SetText(slot6_1.name or getText(slot7))
		onButton(slot0_1, slot5, function ()
			if slot0_1.inAniming then
				return
			end

			slot0_1:emit(BaseUI.ON_DROP, slot6_1)
		end, SFX_PANEL)
	end
end

return slot0
