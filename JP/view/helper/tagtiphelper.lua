local slot0_0
slot0_0 = class("TagTipHelper")

slot0_0.FuDaiTagTip = function(slot0_1)
	local slot2, slot1_1
	triggerToggle(slot0_1, false)

	slot1_1 = {}
	slot2 = pg.pay_data_display

	for slot6, slot7 in ipairs(slot2.all) do
		if slot2[slot7].type == 1 and pg.TimeMgr.GetInstance():inTime(slot2[slot7].time) and type(slot2[slot7].time) == "table" then
			table.insert(slot1_1, slot2[slot7])
		end
	end

	if #slot1_1 > 0 then
		local slot3_1, slot4_1, slot5_1
		slot3_1 = function(slot0)
			local slot1, slot3, slot4
			table.sort(slot1_1, function (slot0, slot1)
				return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1.time[1]) < pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0.time[1])
			end)

			slot1 = slot1_1[1]
			slot3 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1.time[1])
			slot4 = PlayerPrefs.GetInt("Ever_Enter_Mall_", 0)

			if not (slot0[slot1.id] ~= nil) and slot4 < slot3 then
				slot0_0.FudaiTime = slot3

				triggerToggle(slot0_1, true)
			end
		end

		slot4_1 = getProxy(ShopsProxy)
		slot5_1 = slot4_1:getChargedList()

		if not slot5_1 then
			pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
				callback = function ()
					slot5_1 = slot4_1:getChargedList()

					slot3_1(slot5_1)
				end
			})
		else
			slot3_1(slot5_1)
		end
	end
end

slot0_0.SetFuDaiTagMark = function()
	if slot0_0.FudaiTime then
		PlayerPrefs.SetInt("Ever_Enter_Mall_", slot0_0.FudaiTime)
		PlayerPrefs.Save()

		slot0_0.FudaiTime = nil
	end
end

slot0_0.SkinTagTip = function(slot0)
	local slot2, slot4, slot6
	triggerToggle(slot0, false)

	slot2 = {}

	for slot6, slot7 in ipairs(getProxy(ShipSkinProxy):GetAllSkins()) do
		if slot7.type == Goods.TYPE_SKIN and type(slot7:getConfig("time")) == "table" and slot7.genre ~= ShopArgs.SkinShopTimeLimit then
			table.insert(slot2, pg.TimeMgr.GetInstance():parseTimeFromConfig(slot7:getConfig("time")[1]))
		end
	end

	if #slot2 > 0 then
		table.sort(slot2, function (slot0, slot1)
			return slot1 < slot0
		end)

		slot4 = slot2[1]
		slot6 = PlayerPrefs.GetInt("Ever_Enter_Skin_Shop_", 0) < slot4

		if slot6 then
			slot0_0.SkinTime = slot4
		end

		triggerToggle(slot0, slot6)
	end
end

slot0_0.SetSkinTagMark = function()
	if slot0_0.SkinTime then
		PlayerPrefs.SetInt("Ever_Enter_Skin_Shop_", slot0_0.SkinTime)
		PlayerPrefs.Save()

		slot0_0.SkinTime = nil
	end
end

slot0_0.MonthCardTagTip = function(slot0)
	triggerToggle(slot0, MonthCardOutDateTipPanel.GetShowMonthCardTag())
end

slot0_0.GiftPackagesTag = function(slot0)
	getProxy(ShopsProxy):GiftPackageRedDotTip(slot0, nil)
end

slot0_0.FreeGiftTag = function(slot0_1)
	local slot1_1
	slot1_1 = getProxy(ShopsProxy)

	if not slot1_1:getChargedList() then
		pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
			callback = function ()
				if _.all(slot0_1, function (slot0)
					return not IsNil(slot0)
				end) then
					for slot3, slot4 in ipairs(slot0_1) do
						setActive(slot4, slot1_1:checkHasFreeNormal())
					end
				end
			end
		})
	else
		for slot6, slot7 in ipairs(slot0_1) do
			setActive(slot7, slot1_1:checkHasFreeNormal())
		end
	end
end

slot0_0.FreeBuildTicketTip = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ActivityProxy):IsShowFreeBuildMark(false)

	if slot3 then
		setActive(slot0, true)
		LoadImageSpriteAtlasAsync(Drop.New({
			type = DROP_TYPE_VITEM,
			id = slot3:getConfig("config_client")[1]
		}):getIcon(), "", slot0:Find("Image"))

		slot4 = tostring(slot3.data1)

		if slot3.data1 < 10 then
			slot4 = slot4 .. " "
		end

		setText(slot0:Find("Text"), i18n("build_ticket_expire_warning", slot4))

		slot0_0.BuildMark = true
	else
		setActive(slot0, false)
	end
end

slot0_0.TecShipGiftTip = function(slot0)
	slot1 = {
		2001,
		2002,
		2003,
		2004,
		2005,
		2006,
		2007,
		2008
	}
	slot4 = 30 <= getProxy(PlayerProxy):getData().level
	slot5 = PlayerPrefs.GetInt("Tec_Ship_Gift_Enter_Tag", 0) > 0
	slot6 = false

	for slot10, slot11 in ipairs(pg.pay_data_display.all) do
		if table.contains(slot1, slot11) then
			slot6 = true

			break
		end
	end

	if slot6 and slot4 and not slot5 then
		triggerToggle(slot0, true)
	else
		triggerToggle(slot0, false)
	end
end

slot0_0.SetFreeBuildMark = function()
	local slot0
	if slot0_0.BuildMark then
		slot0 = getProxy(ActivityProxy):IsShowFreeBuildMark(false)

		if slot0 then
			PlayerPrefs.SetString("Free_Build_Ticket_" .. slot0.id, pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d"))
			PlayerPrefs.Save()
		end

		slot0_0.BuildMark = nil
	end
end

return slot0_0
