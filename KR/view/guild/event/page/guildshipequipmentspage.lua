local slot0_0
slot0_0 = class("GuildShipEquipmentsPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildShipEquipmentsPage"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"shiptype",
		"weaponframes",
		"ui/iconcolorful"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getEquipmentResList = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1 and slot1:getActiveEquipments() or {}, function (slot0)
		if slot0 then
			table.insert(slot2_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Equipment.Equip, slot0:getConfig("icon")))
		end
	end)

	return slot2_1
end

slot0_0.OnLoaded = function(slot0)
	slot0.shipNameTxt = slot0._tf:Find("frame/ship_info/shipname"):GetComponent(typeof(Text))
	slot0.userNameTxt = slot0._tf:Find("frame/ship_info/username"):GetComponent(typeof(Text))
	slot0.shipTypeIcon = slot0._tf:Find("frame/ship_info/ship_type"):GetComponent(typeof(Image))
	slot0.shipStarList = UIItemList.New(slot0._tf:Find("frame/ship_info/stars"), slot0._tf:Find("frame/ship_info/stars/star_tpl"))
	slot0.shipLvTxt = slot0._tf:Find("frame/ship_info/lv/Text"):GetComponent(typeof(Text))
	slot0.equipmentList = UIItemList.New(slot0._tf:Find("frame/equipemtns"), slot0._tf:Find("frame/equipemtns/equipment_tpl"))
	slot0.playerId = getProxy(PlayerProxy):getRawData().id
	slot0.nextBtn = slot0._tf:Find("frame/next")
	slot0.prevBtn = slot0._tf:Find("frame/prev")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		if slot0_1.onNext then
			slot0_1.onNext()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, function ()
		if slot0_1.onPrev then
			slot0_1.onPrev()
		end
	end, SFX_PANEL)
end

slot0_0.SetCallBack = function(slot0, slot1, slot2)
	slot0.onPrev = slot1
	slot0.onNext = slot2
end

slot0_0.downloadEquipmentResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getEquipmentResList(slot1), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot2_1()
	end)
end

slot0_0.Show = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	slot0_1:downloadEquipmentResList(slot1_1, function ()
		slot0_0.super.Show(slot0_1)

		slot0_1.OnHide = slot3_1

		if slot4_1 then
			slot4_1()
		end

		slot0_1:Flush(slot1_1, slot2_1)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
		setActive(slot0_1.nextBtn, slot0_1.onNext ~= nil)
		SetActive(slot0_1.prevBtn, slot0_1.onPrev ~= nil)
	end)
end

slot0_0.Flush = function(slot0, slot1, slot2)
	slot0.ship = slot1
	slot0.member = slot2

	slot0:UpdateShipInfo()
	slot0:UpdateEquipments()
end

slot0_0.Refresh = function(slot0_1, slot1_1, slot2_1)
	slot0_1:downloadEquipmentResList(slot1_1, function ()
		slot0_1:Flush(slot1_1, slot2_1)
	end)
end

slot0_0.UpdateShipInfo = function(slot0)
	local slot1, slot2, slot5, slot6_1
	slot1 = slot0.ship
	slot2 = slot0.member
	slot0.shipNameTxt.text = slot1:getName()
	slot0.userNameTxt.text = slot0.playerId == slot2.id and "" or i18n("guild_ship_from") .. slot2.name
	slot0.shipTypeIcon.sprite = GetSpriteFromAtlas("shiptype", shipType2print(pg.ship_data_statistics[slot1.configId].type))
	slot5 = slot1:getMaxStar()
	slot6_1 = slot1:getStar()

	slot0.shipStarList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("star_tpl"), slot1 <= slot6_1)
		end
	end)
	slot0.shipStarList:align(slot5)

	slot0.shipLvTxt.text = slot1.level
end

slot0_0.UpdateEquipments = function(slot0)
	local slot2_1
	slot2_1 = slot0.ship:getActiveEquipments()

	slot0.equipmentList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			setActive(slot2:Find("info"), slot3)
			setActive(slot2:Find("empty"), not slot3)

			if slot3 then
				updateEquipment(slot2:Find("info"), slot3)
				setText(slot2:Find("info/name_bg/Text"), shortenString(slot3:getConfig("name"), 5))
			end
		end
	end)
	slot0.equipmentList:align(5)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.OnHide then
		slot0.OnHide()

		slot0.OnHide = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
