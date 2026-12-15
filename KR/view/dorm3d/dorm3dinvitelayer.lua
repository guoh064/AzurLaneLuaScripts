local slot0_0
slot0_0 = class("Dorm3dInviteLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dInviteWindow"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot12, slot13, slot14, slot15, slot1_1, slot5_1
	slot1_1 = {}
	slot2 = slot0.contextData
	slot2 = slot2 or {}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot4 = slot2.roomId
	slot4 = slot4 and pg.dorm3d_rooms[slot2.roomId]
	slot5_1 = {}

	slot6 = function(slot0)
		if slot0 and not table.contains(slot5_1, slot0) then
			table.insert(slot5_1, slot0)
		end
	end

	if slot4 then
		if noEmptyStr(slot4.assets_prefix) then
			slot3("dorm3dselect/room_invite_" .. slot4.assets_prefix)
		end

		slot7 = ipairs
		slot8 = slot4.character or {}

		for slot10, slot11 in slot7(slot8) do
			slot6(slot11)
		end

		slot7 = ipairs
		slot8 = slot4.character_pay or {}

		for slot10, slot11 in slot7(slot8) do
			slot6(slot11)
		end
	end

	slot7 = ipairs
	slot8 = slot2.groupIds or {}

	for slot10, slot11 in slot7(slot8) do
		slot6(slot11)
	end

	for slot10, slot11 in ipairs(slot5_1) do
		slot12 = pg.dorm3d_resource.get_id_list_by_ship_group[slot11]
		slot13 = slot12 and slot12[1]
		slot14 = slot13 and pg.dorm3d_resource[slot13]

		slot3(slot14 and slot14.head_Icon)

		if slot4 then
			slot15 = Apartment.New({
				ship_group = slot11
			}):GetSkinModelID(slot4.tag)

			if slot15 then
				slot3(string.format("dorm3dselect/room_card_apartment_%d", slot15))
			end

			slot3(string.format("dorm3dselect/room_card_apartment_name_%d", slot11))
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	slot0_1.rtInvitePanel = slot0_1._tf:Find("invite_panel")

	setText(slot0_1.rtInvitePanel:Find("window/Text"), i18n("dorm3d_invite_beach_tip"))
	setText(slot0_1.rtInvitePanel:Find("window/btn_confirm/Text"), i18n("text_confirm"))
	onButton(slot0_1, slot0_1.rtInvitePanel:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtInvitePanel:Find("window/btn_close"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.rtSelectPanel = slot0_1._tf:Find("select_panel")

	setText(slot0_1.rtSelectPanel:Find("window/character/title"), i18n("dorm3d_select_tip"))
	onButton(slot0_1, slot0_1.rtSelectPanel:Find("bg"), function ()
		slot0_1:HideSelectPanel()
		slot0_1:ShowInvitePanel()
	end, SFX_CANCEL)
	setText(slot0_1.rtSelectPanel:Find("window/title/Text"), i18n("dorm3d_data_choose"))
	setText(slot0_1.rtSelectPanel:Find("window/bottom/container/btn_confirm/Text"), i18n("text_confirm"))

	slot0_1.selectCountTip = i18n("dorm3d_select_tip")
end

slot0_0.ShowInvitePanel = function(slot0_1)
	local slot3, slot1_1, slot2_1
	GetImageSpriteFromAtlasAsync("dorm3dselect/room_invite_" .. slot0_1.room:getConfig("assets_prefix"), "", slot0_1.rtInvitePanel:Find("window/Image"))
	setText(slot0_1.rtInvitePanel:Find("window/Text"), i18n("dorm3d_data_go", slot0_1.room:getRoomName()))

	slot1_1, slot2_1 = slot0_1.room:getInteractRange()
	slot3 = slot0_1.rtInvitePanel:Find("window/container")

	UIItemList.StaticAlign(slot3, slot3:GetChild(0), slot2_1, function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.selectIds[slot1]

			setActive(slot2:Find("empty"), not slot3)
			setActive(slot2:Find("ship"), slot3)

			if slot3 then
				GetImageSpriteFromAtlasAsync(pg.dorm3d_resource[pg.dorm3d_resource.get_id_list_by_ship_group[slot3][1]].head_Icon, "", slot2:Find("ship"), true)
			end

			onButton(slot0_1, slot2, function ()
				slot0_1:HideInvitePanel()
				slot0_1:ShowSelectPanel()
			end, SFX_PANEL)

			if slot1 == slot2_1 or not slot3 then
				setActive(slot2:Find("tip"), PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dRoomInviteSuccess_" .. slot0_1.room.id, 1) == 0)
			end
		end
	end)
	onButton(slot0_1, slot0_1.rtInvitePanel:Find("window/btn_confirm"), function ()
		local slot0
		if #slot0_1.selectIds < slot1_1 or slot2_1 < #slot0_1.selectIds then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_data_Invite_lack"))

			return
		end

		slot0 = {}

		if #slot0_1.selectIds >= 3 and not ApartmentProxy.CheckDeviceRAMEnough() then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("drom3d_beach_memory_limit_tip"),
					onYes = slot0
				})
			end)
		end

		table.insert(slot0, function (slot0)
			getProxy(ApartmentProxy):SetRoomInviteList(slot0_1.room.id, slot0_1.selectIds)
			slot0()
		end)
		seriesAsync(slot0, function ()
			slot0_1:emit(Dorm3dInviteMediator.ON_DORM, {
				roomId = slot0_1.room.id,
				groupIds = underscore.to_array(slot0_1.selectIds)
			})
		end)
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.rtInvitePanel, {
		force = true
	})
	setActive(slot0_1.rtInvitePanel, true)
	pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_sidebar")
end

slot0_0.HideInvitePanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtInvitePanel, slot0._tf)
	setActive(slot0.rtInvitePanel, false)
end

slot0_0.ShowSelectPanel = function(slot0_1)
	local slot2, slot7, slot8, slot1_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot1_1 = slot0_1.room:getInviteList()
	slot2, slot3_1 = slot0_1.room:getInteractRange()
	slot4_1 = {}
	slot5_1 = {}

	for slot9, slot10 in ipairs(slot1_1) do
		if not slot0_1.room.unlockCharacter[slot10] then
			slot5_1[slot10] = "lock"
		elseif not getProxy(ApartmentProxy):getApartment(slot10) then
			slot5_1[slot10] = "room"
		elseif Apartment.New({
			ship_group = slot10
		}):needDownload() then
			slot5_1[slot10] = "download"
		else
			slot5_1[slot10] = nil
		end
	end

	slot6_1 = getProxy(PlayerProxy):getRawData().id
	slot7 = slot0_1.rtSelectPanel:Find("window/character/container")

	UIItemList.StaticAlign(slot7, slot7:GetChild(0), #slot1_1, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1]

			setActive(slot2:Find("base"), slot3_2)
			setActive(slot2:Find("empty"), not slot3_2)

			if not slot3_2 then
				slot2.name = "null"

				setText(slot2:Find("empty/Text"), i18n("dorm3d_waiting"))
			else
				slot2.name = tostring(slot3_2)

				slot0_1:UpdateSelectableCard(slot2:Find("base"), slot3_2, function (slot0)
					table.removebyvalue(slot4_1, slot3_2, true)

					if slot0 then
						table.insert(slot4_1, slot3_2)
					end

					setText(slot0_1.rtSelectPanel:Find("window/bottom/title/Text"), slot0_1.selectCountTip .. #slot4_1 .. "/" .. slot3_1)
				end)
				triggerToggle(slot2:Find("base"), table.contains(slot0_1.selectIds, slot3_2))
				setActive(slot2:Find("base/mask"), slot5_1[slot3_2])
				onButton(slot0_1, slot2:Find("base/mask"), function ()
					if slot5_1[slot3_2] == "lock" then
						slot0_1:HideSelectPanel()
						slot0_1:emit(Dorm3dInviteMediator.OPEN_ROOM_UNLOCK_WINDOW, slot0_1.room:GetConfigID(), slot3_2)
					elseif slot5_1[slot3_2] == "room" then
						pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_role_locked"))
					elseif slot5_1[slot3_2] == "download" then
						pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_guide_beach_tip"))
					end
				end, SFX_PANEL)
				eachChild(slot2:Find("base/operation"), function (slot0)
					setActive(slot0, slot0.name == slot5_1[slot3_2])
				end)
			end

			setActive(slot2:Find("tip"), PlayerPrefs.GetInt(slot6_1 .. "_dorm3dRoomInviteSuccess_" .. slot0_1.room.id .. "_" .. slot3_2, 1) == 0)
			PlayerPrefs.SetInt(slot6_1 .. "_dorm3dRoomInviteSuccess_" .. slot0_1.room.id .. "_" .. slot3_2, 1)
		end
	end)
	PlayerPrefs.SetInt(slot6_1 .. "_dorm3dRoomInviteSuccess_" .. slot0_1.room.id, 1)
	onButton(slot0_1, slot0_1.rtSelectPanel:Find("window/bottom/container/btn_confirm"), function ()
		if slot3_1 < #slot4_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_data_Invite_lack"))

			return
		end

		slot0_1.selectIds = slot4_1

		slot0_1:HideSelectPanel()
		slot0_1:ShowInvitePanel()
	end, SFX_CONFIRM)

	slot8 = pg.UIMgr.GetInstance()

	slot8:OverlayPanel(slot0_1.rtSelectPanel, {
		force = true,
		pbList = {
			slot0_1.rtSelectPanel:Find("window")
		}
	})
	setActive(slot0_1.rtSelectPanel, true)
end

slot0_0.UpdateSelectableCard = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot6, slot5_1
	GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_card_apartment_%d", Apartment.New({
		ship_group = slot2_1
	}):GetSkinModelID(slot0.room:getConfig("tag"))), "", slot1_1:Find("Image"))
	GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_card_apartment_name_%d", slot2_1), "", slot1_1:Find("name"))

	slot5_1 = getProxy(ApartmentProxy):getApartment(slot2_1)
	slot6 = not slot5_1 or slot5_1:needDownload()

	setActive(slot1_1:Find("lock"), slot6)
	setActive(slot1_1:Find("mask"), slot6)
	setActive(slot1_1:Find("unlock"), not slot6)
	setActive(slot1_1:Find("favor_level"), slot5_1)

	if slot5_1 then
		setText(slot1_1:Find("favor_level/Text"), slot5_1.level)
	end

	onToggle(slot0, slot1_1, function (slot0)
		slot3_1(slot0)

		if slot0 then
			if not slot5_1 then
				pg.TipsMgr.GetInstance():ShowTips(string.format("need unlock apartment{%d}", slot2_1))
				triggerToggle(slot1_1, false)
			elseif slot5_1:needDownload() then
				pg.TipsMgr.GetInstance():ShowTips(string.format("need download resource{%d}", slot2_1))
				triggerToggle(slot1_1, false)
			end
		end
	end, SFX_UI_CLICK)
end

slot0_0.HideSelectPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtSelectPanel, slot0._tf)
	setActive(slot0.rtSelectPanel, false)
end

slot0_0.UpdateRoom = function(slot0, slot1)
	slot0.room = slot1
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.selectIds = underscore.filter(slot0_1.contextData.groupIds or {}, function (slot0)
		return slot0_1.room.unlockCharacter[slot0] and tobool(getProxy(ApartmentProxy):getApartment(slot0)) and not Apartment.New({
			ship_group = slot0
		}):needDownload()
	end)
	slot0_1.contextData.groupIds = nil

	slot0_1:ShowInvitePanel()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.rtSelectPanel) then
		slot0:HideSelectPanel()
		slot0:ShowInvitePanel()
	else
		slot0:closeView()
	end
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.rtSelectPanel) then
		slot0:HideSelectPanel()
	else
		slot0:HideInvitePanel()
	end
end

return slot0_0
