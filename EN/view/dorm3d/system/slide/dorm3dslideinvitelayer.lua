local slot0_0
slot0_0 = class("Dorm3dSlideInviteLayer", import("view.dorm3d.Dorm3dInviteLayer"))

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	setText(slot0.rtSelectPanel:Find("window/title/Text"), i18n("3ddorm_beach_slide_tip4"))
	setText(slot0.rtSelectPanel:Find("window/character/title"), i18n("3ddorm_beach_slide_tip5"))

	slot0.selectCountTip = i18n("3ddorm_beach_slide_tip6")

	GetImageSpriteFromAtlasAsync("ui/3dd_select_atlas", "title_slide", slot0.rtInvitePanel:Find("window/title"))
end

slot0_0.ShowInvitePanel = function(slot0_1)
	local slot2, slot3, slot4
	slot0_0.super.ShowInvitePanel(slot0_1)

	slot4 = slot0_1.rtInvitePanel

	GetImageSpriteFromAtlasAsync("dorm3dselect/slide_invite", "", slot4:Find("window/Image"))

	slot2 = slot0_1.rtInvitePanel

	setText(slot2:Find("window/Text"), i18n("dorm3d_data_go", i18n("3ddorm_beach_slide_tip3")))

	slot3 = slot0_1.rtInvitePanel

	onButton(slot0_1, slot3:Find("window/btn_confirm"), function ()
		local slot0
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

		seriesAsync(slot0, function ()
			local slot1, slot2, slot3, slot4, slot0_3, slot5_3
			slot0_3 = getProxy(ApartmentProxy)
			slot1 = ApartmentProxy.GetRoomInviteList(slot0_1.contextData.roomId)
			slot2, slot3, slot4 = table.Diff(slot1, slot0_1.selectIds)
			slot5_3 = slot0_1.selectIds

			if #slot3 > 0 then
				slot0_3:SetRoomInviteList(slot0_1.contextData.roomId, table.mergeArray(slot1, slot3), function ()
					slot0_3:SetSlideInviteList(slot5_3)
				end)
			else
				slot0_3:SetSlideInviteList(slot5_3)
			end

			slot0_1:closeView()
		end)
	end, SFX_DORM_CLICK)
end

slot0_0.didEnter = function(slot0)
	slot0.selectIds = slot0.contextData.groupIds

	slot0:ShowInvitePanel()
end

return slot0_0
