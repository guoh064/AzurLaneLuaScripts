local slot0_0
slot0_0 = class("WorldBossFormationPreViewPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "WorldBossFormationPreViewPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.shipList = {
		slot0._tf:Find("frame/ships/1"),
		slot0._tf:Find("frame/ships/2"),
		slot0._tf:Find("frame/ships/3")
	}
	slot0.returnBtn = slot0._tf:Find("frame/return")
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.returnBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("frame/toggles/main"), function (slot0)
		if slot0 then
			slot0_1:Switch(1)
		end
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("frame/toggles/vanguard"), function (slot0)
		if slot0 then
			slot0_1:Switch(2)
		end
	end, SFX_PANEL)
end

slot0_0.Switch = function(slot0, slot1)
	slot2 = slot0.ships[slot1]

	for slot6, slot7 in ipairs(slot0.shipList) do
		slot0:UpdateShip(slot7, slot2[slot6])
	end
end

slot0_0.Show = function(slot0, slot1)
	local slot2, slot3, slot9
	slot0_0.super.Show(slot0)
	setParent(slot0._tf, pg.UIMgr.GetInstance().UIMain)

	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		slot9 = slot8:getTeamType()

		if slot9 == TeamType.Vanguard then
			table.insert(slot3, slot8)
		elseif slot9 == TeamType.Main then
			table.insert(slot2, slot8)
		end
	end

	slot0.ships = {
		slot2,
		slot3
	}

	triggerToggle(slot0._tf:Find("frame/toggles/main"), true)
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateShip = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot9
	slot3 = slot1:Find("bg/info")

	setActive(slot3, slot2)

	if slot2 then
		local slot10_1
		slot5 = slot3:Find("ship_type"):GetComponent(typeof(Image))
		slot6 = UIItemList.New(slot3:Find("stars"), slot3:Find("stars/star_tpl"))
		slot7 = slot3:Find("lv"):GetComponent(typeof(Text))
		slot3:Find("name"):GetComponent(typeof(Text)).text = shortenString(slot2:getName(), 6)
		slot5.sprite = GetSpriteFromAtlas("shiptype", shipType2print(pg.ship_data_statistics[slot2.configId].type))
		slot9 = slot2:getMaxStar()
		slot10_1 = slot2:getStar()

		slot6:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				setActive(slot2:Find("star_tpl"), slot1 <= slot10_1)
			end
		end)
		slot6:align(slot9)

		slot7.text = "Lv." .. slot2.level
		slot3:Find("mask/icon"):GetComponent(typeof(Image)).sprite = LoadSprite("HeroHrzIcon/" .. slot2:getPainting())
	end

	slot1:Find("bg/line").sizeDelta = slot2 and Vector2(235, 2) or Vector2(461, 2)

	slot0:UpdateEquipments(slot3, slot2)
end

slot0_0.UpdateEquipments = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = UIItemList.New(slot1.parent:Find("equipemtns"), slot1.parent:Find("equipemtns/equipment_tpl"))
	slot4_1 = slot2 and slot2:getActiveEquipments() or {}

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1[slot1 + 1]

			setActive(slot2:Find("info"), slot3_2)
			setActive(slot2:Find("empty"), not slot3_2)

			if slot3_2 then
				updateEquipment(slot2:Find("info"), slot3_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(BaseUI.ON_EQUIPMENT, {
						type = EquipmentInfoMediator.TYPE_DISPLAY,
						equipment = slot3_2
					})
				end, SFX_PANEL)
			else
				removeOnButton(slot2)
			end
		end
	end)
	slot3:align(5)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
