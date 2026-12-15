slot0 = class("MainNotificationWindowSequence")

slot0.Execute = function(slot0, slot1)
	local slot4, slot5, slot7, slot9, slot10_1, slot11_1, slot6_1
	slot4 = {}

	if #getProxy(PlayerProxy):getData().buildShipNotification > 0 then
		table.insert(slot4, function (slot0)
			local slot1, slot8
			slot1 = {}
			slot2 = getProxy(BayProxy)

			for slot6, slot7 in ipairs(getProxy(PlayerProxy):getRawData().buildShipNotification) do
				slot8 = slot2:getShipById(slot7.uid)

				if slot8 then
					slot8.virgin = slot7.new

					table.insert(slot1, slot8)
				else
					pg.TipsMgr.GetInstance():ShowTips("without ship data from uid:" .. slot7.uid)
				end
			end

			pg.m02:sendNotification(GAME.CONFIRM_GET_SHIP, {
				ships = slot1,
				callback = slot0
			})
		end)
	end

	slot5 = {}
	slot7 = getProxy(BagProxy)
	slot9 = {
		Item.SKIN_ASSIGNED_TYPE
	}
	slot10_1 = Item.MESH_SKIN_ASSIGNED_TYPE
	slot9[2] = slot10_1

	for slot9, slot10_1 in ipairs(slot7:getItemsByTypeList(slot9)) do
		slot11_1 = slot10_1:getConfig("usage_arg")[1]
		slot5[slot11_1] = slot5[slot11_1] or {}

		table.insert(slot5[slot11_1], {
			type = DROP_TYPE_ITEM,
			id = slot10_1.id,
			count = slot10_1.count
		})
	end

	for slot9, slot10_1 in pairs(slot5) do
		slot11_1 = getProxy(ActivityProxy):getActivityById(slot9)

		if slot11_1 and not slot11_1:isEnd() then
			local slot13_1
			slot13_1 = slot11_1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

			if math.floor(slot13_1 / 86400) < PlayerPrefs.GetInt(string.format("skin_select_item_act_%d_last_time", slot9), 3) then
				table.insert(slot4, function (slot0)
					local slot1
					PlayerPrefs.SetInt(string.format("skin_select_item_act_%d_last_time", slot11_1.id), math.floor(slot13_1 / 86400))

					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("skin_exchange_timelimit", pg.TimeMgr.GetInstance():STimeDescS(slot11_1.stopTime, "%m.%d")),
						items = slot10_1,
						onYes = function ()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
								warp = StoreHouseConst.WARP_TO_MATERIAL
							})
						end,
						yesText = i18n("msgbox_text_forward"),
						onNo = slot0
					})
				end)
			end
		end
	end

	slot6_1 = getProxy(MailProxy)

	if not slot6_1.overTip and PlayerPrefs.GetString("mail_msg_tips", "") ~= pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d") and MAIL_COUNT_LIMIT < slot6_1.total then
		slot9 = pg.TimeMgr.GetInstance()

		PlayerPrefs.SetString("mail_msg_tips", slot9:CurrentSTimeDesc("%Y/%m/%d"))
		table.insert(slot4, function (slot0)
			pg.m02:sendNotification(GAME.LOAD_LAYERS, {
				parentContext = getProxy(ContextProxy):getCurrentContext(),
				context = Context.New({
					mediator = MailTipsWindowMediator,
					viewComponent = MailTipsLayer,
					data = {
						onYes = function ()
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MAIL)
						end,
						content = i18n("warning_mail_max_3", slot6_1.total)
					}
				})
			})
		end)
	end

	slot6_1.overTip = true

	seriesAsync(slot4, slot1)
end

return slot0
