local slot0_0
slot0_0 = class("NewSelectSkinLayer", import(".NewSkinAtlasLayer"))
slot0_0.MODE_SELECT = 1
slot0_0.MODE_VIEW = 2

slot0_0.init = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.init(slot0)

	slot1 = "shop_new_able_to_exchange"
	slot2 = slot0.contextData.itemId

	if slot2 and Item.New({
		id = slot2
	}):IsVItemSkinCoupon() then
		slot1 = "shop_new_able_to_exchange_1"
	end

	slot3 = i18n(slot1)

	setText(slot0._tf:Find("adapt/top/title/Text"), slot3)
	setText(slot0._tf:Find("adapt/top/have/Text"), slot3)

	slot0.msgBox = SelectSkinMsgbox.New(slot0._tf, slot0.event)
end

slot0_0.InitData = function(slot0)
	local slot1
	slot0.skins = {}
	slot1 = slot0.contextData.selectableSkinList
	slot1 = slot1 or {}

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0:GetTimeLimitWeight()
		slot3 = slot1:GetTimeLimitWeight()

		if slot2 == slot3 then
			slot4 = slot0:GetOwnWeight()
			slot5 = slot1:GetOwnWeight()

			if slot4 == slot5 then
				return slot1.skinId < slot0.skinId
			else
				return slot5 < slot4
			end
		else
			return slot3 < slot2
		end
	end)

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.skins, slot6:ToShipSkin())
	end

	slot0:GetSkinClassify()

	slot0.filterValues = {
		shipHaveType = 0,
		ownType = 0,
		typeType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		themeType = {
			0
		}
	}
	slot0.filterValuesTemp = Clone(slot0.filterValues)
end

slot0_0.Check = function(slot0_1, slot1_1)
	local slot3
	if getProxy(ShipSkinProxy):hasSkin(slot1_1.id) then
		return
	end

	slot3 = slot0_1.contextData.itemId

	slot0_1.msgBox:ExecuteAction("Show", {
		content = i18n("skin_exchange_confirm", Item.getConfigData(slot3).name, slot1_1.skinName),
		leftDrop = {
			count = 1,
			type = DROP_TYPE_ITEM,
			id = slot3
		},
		rightDrop = {
			count = 1,
			type = DROP_TYPE_SKIN,
			id = slot1_1.id
		},
		onYes = function ()
			slot0_1.contextData.OnConfirm(slot1_1.id)
			slot0_1:closeView()
		end
	})
end

slot0_0.ClickTrigger = function(slot0, slot1, slot2)
	if slot0.contextData.mode == slot0_0.MODE_VIEW then
		return
	end

	slot0:Check(slot1.skin)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot3_1
	TweenItemAlphaAndWhite(slot2)

	slot1 = slot1 + 1
	slot3_1 = slot0_1.scrollDisplays[slot1]

	if slot0_1.goDic[slot2] and slot0_1.goDic[slot2] ~= slot1 then
		slot4 = slot0_1.scrollShowClassifyIds[slot0_1.goDic[slot2]]
		slot5 = slot0_1:GetDisplayIndex(slot4)

		slot0_1:ReturnIndex(slot0_1.goDic[slot2])

		if slot5 ~= slot0_1:GetDisplayIndex(slot4) then
			slot6 = {}

			table.insert(slot6, slot5)
			table.insert(slot6, slot0_1:GetDisplayIndex(slot4))
			slot0_1:ChangeClassifyName(slot6)
		end
	end

	slot0_1.goDic[slot2] = slot1
	slot4 = slot0_1.scrollShowClassifyIds[slot1]
	slot5 = slot0_1:GetDisplayIndex(slot4)

	slot0_1:RegisterIndex(slot1)

	slot6 = {}

	if slot5 ~= slot0_1:GetDisplayIndex(slot4) then
		table.insert(slot6, slot5)
	end

	table.insert(slot6, slot1)
	slot0_1:ChangeClassifyName(slot6)

	if slot3_1 then
		slot7 = UIItemList.New(tf(slot2):Find("skins"), tf(slot2):Find("skins/SkinAtlasCard"))

		slot7:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				local slot3_2, slot4_2
				slot3_2 = slot3_1[slot1 + 1]
				slot4_2 = SkinAtlasCard.New(slot2)

				table.insert(slot0_1.cards, slot4_2)
				slot4_2:Update(slot3_2, slot1 + 1, true)
				onButton(slot0_1, slot2, function ()
					slot0_1:ClickTrigger(slot4_2, slot3_2)
				end, SFX_PANEL)
				onButton(slot0_1, slot4_2.changeSkinUI, function ()
					slot4_2:changeSkinNext()
				end, SFX_PANEL)
			end
		end)
		slot7:align(#slot3_1)
	end
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	slot0.msgBox:Destroy()
end

return slot0_0
