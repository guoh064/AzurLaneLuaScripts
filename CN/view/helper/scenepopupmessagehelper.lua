local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
slot0 = class("ScenePopupMessageHelper")
slot1_0 = "popup_message:%s:%s:%s:%s"
slot2_0, slot3_0, slot4_0 = nil

slot5_0 = function(slot0)
	slot1, slot2 = unpack(slot0)

	return table.concat(slot1, "-") .. "_" .. table.concat(slot2, "-")
end

slot6_0 = function(slot0, slot1)
	return string.format(slot1_0, PLATFORM_CODE, slot0, slot1.id, slot1.startKey)
end

slot7_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot9, slot10, slot11, slot12, slot13
	slot2 = {}
	slot3 = math.huge
	slot4 = ipairs
	slot5 = pg.popup_message.get_id_list_by_trigger[1] or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = pg.popup_message[slot8]

		if table.contains(slot9.effective_platform, PLATFORM) then
			slot10 = slot0:parseTimeFromConfig(slot9.time[1])
			slot11 = slot0:parseTimeFromConfig(slot9.time[2])

			if slot1 < slot10 then
				slot3 = math.min(slot3, slot10)
			elseif slot1 <= slot11 then
				slot3 = math.min(slot3, slot11 + 1)
				slot12 = {
					id = slot8,
					startKey = slot5_0(slot9.time[1]),
					frequency = slot9.tip_frequency,
					text = slot9.text
				}
				slot13 = {}

				for slot17, slot18 in ipairs(slot9.effective_scene) do
					if not slot13[slot18] then
						slot13[slot18] = true
						slot2[slot18] = slot2[slot18] or {}

						table.insert(slot2[slot18], slot12)
					end
				end
			end
		end
	end

	for slot7, slot8 in pairs(slot2) do
		table.sort(slot8, CompareFuncs({
			function (slot0)
				return slot0.id
			end
		}))
	end

	return slot2, slot3
end

slot8_0 = function(slot0, slot1, slot2)
	if not slot2_0 or slot2 < slot3_0 or slot4_0 <= slot2 then
		slot2_0, slot4_0 = slot7_0(slot1, slot2)
		slot3_0 = slot2
	end

	return slot2_0[slot0]
end

slot0.OnSceneLoaded = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot14, slot15
	if not slot0 then
		return
	end

	slot1 = getProxy(ContextProxy)

	if not slot1 or slot1:getCurrentContext() ~= slot0 then
		return
	end

	slot3 = UserProxy
	slot2 = getProxy(slot3)
	slot3 = slot2 and slot2:GetLoginedFlag() and slot2:getRawData()

	if not slot3 or not slot3.uid or slot3.uid == 0 then
		return
	end

	slot4 = pg.TimeMgr.GetInstance()
	slot5 = slot4:GetServerTime()
	slot6 = slot8_0(slot0.scene, slot4, slot5)

	if not slot6 then
		return
	end

	slot7 = pg.MsgboxMgr.GetInstance()
	slot8 = pg.NewStyleMsgboxMgr.GetInstance().showList

	if slot7.enable or slot7.locked or slot8 and #slot8 > 0 then
		return
	end

	for slot12, slot13 in ipairs(slot6) do
		slot14 = slot6_0(slot3.uid, slot13)
		slot15 = tonumber(PlayerPrefs.GetString(slot14, ""))

		if not slot15 or slot13.frequency == 2 and not slot4:IsSameDay(slot15, slot5) then
			slot7:ShowMsgBox({
				modal = false,
				hideYes = false,
				hideNo = true,
				hideClose = false,
				type = MSGBOX_TYPE_HELP,
				helps = {
					{
						info = slot13.text
					},
					helpSize = {
						y = 350
					},
					helpPos = {
						y = 20
					}
				}
			})
			PlayerPrefs.SetString(slot14, tostring(slot5))
			PlayerPrefs.Save()

			return
		end
	end
end

return slot0
