local slot0_0
slot0_0 = class("MailMgrWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MailMgrMsgboxUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot3, slot5, slot6, slot1_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = slot0_1._tf
	slot0_1.closeBtn = slot1_1:Find("window/top/btnBack")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = slot0_1._tf
	slot0_1.readBtn = slot1_1:Find("window/button_container/btn_read")

	onButton(slot0_1, slot0_1.readBtn, function ()
		slot0_1:emit(MailMediator.ON_OPERATION, {
			cmd = "read",
			filter = slot0_1:GetFilterData()
		})
	end, SFX_CONFIRM)

	slot1_1 = slot0_1._tf
	slot0_1.attachBtn = slot1_1:Find("window/button_container/btn_get")

	onButton(slot0_1, slot0_1.attachBtn, function ()
		slot0_1:emit(MailMediator.ON_OPERATION, {
			cmd = "attachment",
			filter = slot0_1:GetFilterData()
		})
	end, SFX_CONFIRM)

	slot1_1 = slot0_1._tf
	slot0_1.deleteBtn = slot1_1:Find("window/button_container/btn_delete")

	onButton(slot0_1, slot0_1.deleteBtn, function ()
		seriesAsync({
			function (slot0)
				pg.m02:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
					type = MailProxy.MailMessageBoxType.ShowTips,
					content = i18n("main_mailLayer_quest_clear_choice"),
					onYes = slot0
				})
			end
		}, function ()
			slot0_1:emit(MailMediator.ON_OPERATION, {
				cmd = "delete",
				filter = slot0_1:GetFilterData()
			})
		end)
	end, SFX_CONFIRM)

	slot1_1 = {}
	slot5 = {}
	slot6 = ITEM_ID_CUBE
	slot5[1] = slot6

	for slot5, slot6 in pairs({
		[DROP_TYPE_RESOURCE] = {
			PlayerConst.ResGold,
			PlayerConst.ResOil,
			PlayerConst.ResExploit,
			PlayerConst.ResDiamond
		},
		[DROP_TYPE_ITEM] = slot5
	}) do
		for slot10, slot11 in ipairs(slot6) do
			table.insert(slot1_1, Drop.New({
				type = slot5,
				id = slot11
			}))
		end
	end

	if MailWaterSelect then
		table.insert(slot1_1, Drop.New({
			id = 50002,
			type = DROP_TYPE_ITEM
		}))
	end

	slot0_1.filterDic = {}
	slot0_1.rtContent = slot0_1._tf:Find("window/frame/toggle_group/filter/content")

	UIItemList.StaticAlign(slot0_1.rtContent, slot0_1.rtContent:Find("toggle_tpl"), #slot1_1, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1]

			GetImageSpriteFromAtlasAsync(slot3_2:getIcon(), "", slot2:Find("Image"))
			onToggle(slot0_1, slot2, function (slot0)
				slot0_1.filterDic[slot3_2.type .. "_" .. slot3_2.id] = slot0

				if slot0 then
					triggerToggle(slot0_1._tf:Find("window/frame/toggle_group/filter"), true)
				end
			end, SFX_PANEL)
		end
	end)
	eachChild(slot0_1._tf:Find("window/frame/toggle_group"), function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1.filterType = slot0_2.name

				if slot0_1.filterType == "all" then
					eachChild(slot0_1.rtContent, function (slot0)
						triggerToggle(slot0, false)
					end)
				end
			end
		end, SFX_PANEL)
	end)
	setText(slot0_1._tf:Find("window/top/bg/infomation/title"), i18n("mail_manager_title"))
	setText(slot0_1._tf:Find("window/frame/tip/Text"), i18n("mail_manage_tip_1"))
	setText(slot0_1._tf:Find("window/frame/tip_1/Text"), i18n("mail_manager_tips_2"))
	setText(slot0_1._tf:Find("window/frame/toggle_group/all/Text"), i18n("mail_manage_1"))
	setText(slot0_1._tf:Find("window/frame/toggle_group/filter/Text"), i18n("mail_manage_2"))
	setText(slot0_1.attachBtn:Find("Text"), i18n("mail_get_oneclick"))
	setText(slot0_1.readBtn:Find("Text"), i18n("mail_read_oneclick"))
	setText(slot0_1.deleteBtn:Find("Text"), i18n("mail_delete_oneclick"))
end

slot0_0.GetFilterData = function(slot0_1)
	return switch(slot0_1.filterType, {
		all = function ()
			return {
				type = "all"
			}
		end,
		filter = function ()
			local slot0, slot6, slot7
			slot0 = {}

			for slot4, slot5 in pairs(slot0_1.filterDic) do
				if slot5 then
					slot6, slot7 = unpack(string.split(slot4, "_"))

					table.insert(slot0, Drop.New({
						type = tonumber(slot6),
						id = tonumber(slot7)
					}))
				end
			end

			return {
				type = "drops",
				list = slot0
			}
		end
	}, function ()
		assert(false)
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	triggerToggle(slot0._tf:Find("window/frame/toggle_group/all"), true)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
