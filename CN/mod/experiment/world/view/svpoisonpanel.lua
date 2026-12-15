slot0 = class("SVPoisonPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "SVPoisonPanel"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.rtName = slot1:Find("window/content/name_mask/name")
	slot1 = slot0_1._tf
	slot0_1.rtDesc = slot1:Find("window/content/intro_view/Viewport/Content/intro")
	slot1 = slot0_1._tf
	slot0_1.rtPoisonRate = slot1:Find("window/content/poison_rate")
	slot1 = slot0_1._tf
	slot0_1.rtBg = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.btnClose = slot1:Find("window/top/btnBack")
	slot1 = slot0_1._tf
	slot0_1.btnConfirm = slot1:Find("window/button_container/confirm_btn")

	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0.OnDestroy = function(slot0)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.Setup = function(slot0_1, slot1_1)
	local slot4, slot2_1
	setText(slot0_1.rtName, i18n("world_sairen_title"))

	slot2_1 = Clone(pg.gameset.world_sairen_infection.description)

	table.insert(slot2_1, 1, 0)
	table.insert(slot2_1, 999)

	slot4 = slot0_1.rtPoisonRate

	eachChild(slot4:Find("bg/ring"), function (slot0)
		local slot1
		slot1 = slot0:GetSiblingIndex() + 1

		if slot2_1[slot1] <= slot1_1 and slot1_1 < slot2_1[slot1 + 1] then
			setActive(slot0, true)

			slot0:GetComponent(typeof(Image)).fillAmount = slot1_1 / 100

			setText(slot0_1.rtDesc, i18n("world_sairen_description" .. slot1, slot1_1))
		else
			setActive(slot0, false)
		end

		setText(slot0_1.rtPoisonRate:Find("bg/Text"), slot1_1 .. "%")
	end)
end

return slot0
