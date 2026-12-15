local slot0_0
slot0_0 = class("BackYardThemeTemplateInfoPage", import("...Shop.pages.BackYardThemeInfoPage"))

slot0_0.getUIName = function(slot0)
	return "BackYardTemplateInfoPage"
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.purchaseBtn, function ()
		slot0_1.contextData.themeMsgBox:ExecuteAction("SetUp", slot0_1.template, slot0_1.dorm, slot0_1.player)
	end, SFX_PANEL)
	setActive(slot0_1.icon, false)

	slot0_1.iconRaw = slot0_1._tf:Find("frame/icon/Image_raw"):GetComponent(typeof(RawImage))

	setActive(slot0_1.leftArrBtn, false)
	setActive(slot0_1.rightArrBtn, false)
end

slot0_0.OnInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BackYardThemTemplateFurnitureCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if slot2_1.furniture:canPurchase() and slot2_1.furniture:inTime() and (slot2_1.furniture:canPurchaseByGem() or slot2_1.furniture:canPurchaseByDormMoeny()) then
			slot0_1.contextData.furnitureMsgBox:ExecuteAction("SetUp", slot2_1.furniture, slot0_1.dorm, slot0_1.target)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0:Show()

	slot0.template = slot1
	slot0.dorm = slot2
	slot0.target = slot3
	slot0.player = getProxy(PlayerProxy):getData()

	slot0:InitFurnitureList()
	slot0:UpdateThemeInfo()
	slot0:UpdateRes()
end

slot0_0.InitFurnitureList = function(slot0)
	local slot2, slot3_1
	slot0.displays = {}
	slot2 = slot0.dorm:GetPurchasedFurnitures()

	for slot6, slot7 in pairs(slot0.template:GetFurnitureCnt()) do
		if pg.furniture_data_template[slot6] then
			table.insert(slot0.displays, slot2[slot6] or Furniture.New({
				id = slot6
			}))
		end
	end

	slot3_1 = function(slot0)
		if slot0:inTime() then
			if slot0:canPurchaseByGem() and not slot0:canPurchaseByDormMoeny() then
				return 1
			elseif slot0:canPurchaseByGem() and slot0:canPurchaseByDormMoeny() then
				return 2
			else
				return 3
			end
		else
			return 4
		end
	end

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:canPurchase() and 1 or 0
		slot3 = slot1:canPurchase() and 1 or 0

		if slot2 == slot3 then
			return slot3_1(slot0) < slot3_1(slot1)
		else
			return slot3 < slot2
		end
	end)
	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0_0.UpdateThemeInfo = function(slot0_1)
	local slot1
	slot1 = slot0_1.template
	slot0_1.nameTxt.text = slot1:GetName()

	setActive(slot0_1.iconRaw.gameObject, false)
	BackYardThemeTempalteUtil.GetTexture(slot1:GetTextureName(), slot1:GetImageMd5(), function (slot0)
		if not IsNil(slot0_1.iconRaw) and slot0 then
			slot0_1.iconRaw.texture = slot0

			setActive(slot0_1.iconRaw.gameObject, true)
		end
	end)

	slot0_1.desc.text = slot1:GetDesc()

	slot0_1:UpdatePurchaseBtn()
end

slot0_0.UpdatePurchaseBtn = function(slot0)
	local slot9
	slot1 = slot0.template:OwnThemeTemplateFurniture()
	slot3 = false

	for slot7, slot8 in pairs(slot0.template:GetFurnitureCnt()) do
		slot9 = Furniture.New({
			id = slot7
		})
		slot10 = slot0.dorm:GetOwnFurnitureCount(slot7)

		if slot9:inTime() and slot9:canPurchaseByDormMoeny() and slot10 < slot8 then
			slot3 = true

			break
		end
	end

	setActive(slot0.purchaseBtn, not slot1 and slot3)
	setActive(slot0.purchaseAllBtn, false)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if not IsNil(slot0.iconRaw.texture) then
		Object.Destroy(slot0.iconRaw.texture)

		slot0.iconRaw.texture = nil
	end
end

return slot0_0
