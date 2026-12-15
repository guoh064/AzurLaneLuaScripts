local slot0_0
slot0_0 = class("BackYardThemeTemplatePurchaseMsgbox", import("...Shop.msgbox.BackYardThemeMsgBoxPage"))

slot0_0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0.dorm = slot2
	slot0.template = slot1
	slot0.player = slot3
	slot0.count = 1
	slot0.maxCount = 1

	slot0:UpdateMainInfo()
	slot0:UpdateBtns()
	slot0:UpdatePrice()
	slot0:Show()

	slot0.purchase.text = i18n("purchase_backyard_theme_desc_for_onekey")

	setText(slot0.goldPurchaseBtn:Find("content/Text"), i18n("fur_onekey_buy"))
end

slot0_0.UpdateMainInfo = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1.template
	slot0_1.nameTxt.text = slot2:GetName()
	slot2 = slot0_1.template
	slot0_1.descTxt.text = slot2:GetDesc()

	setActive(slot0_1.icon.gameObject, false)
	setActive(slot0_1.rawIcon.gameObject, false)

	slot1 = slot0_1.template
	slot3 = slot0_1.template

	BackYardThemeTempalteUtil.GetTexture(slot3:GetTextureIconName(), slot1:GetIconMd5(), function (slot0)
		if not IsNil(slot0_1.rawIcon) and slot0 then
			setActive(slot0_1.rawIcon.gameObject, true)

			slot0_1.rawIcon.texture = slot0
		end
	end)
end

slot0_0.GetAddList = function(slot0)
	local slot1, slot9
	slot1 = {}
	slot3 = slot0.dorm:GetPurchasedFurnitures()

	for slot7, slot8 in pairs(slot0.template:GetFurnitureCnt()) do
		if pg.furniture_data_template[slot7] then
			slot9 = slot3[slot7]
			slot10 = 0

			if not slot9 then
				slot9 = Furniture.New({
					id = slot7
				})
			else
				slot10 = slot9.count
			end

			if slot9:canPurchase() and slot9:inTime() and slot9:canPurchaseByDormMoeny() then
				for slot14 = 1, slot8 - slot10 do
					table.insert(slot1, slot9)
				end
			end
		end
	end

	return slot1
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if not IsNil(slot0.rawIcon.texture) then
		Object.Destroy(slot0.rawIcon.texture)

		slot0.rawIcon.texture = nil
	end
end

return slot0_0
