slot0 = class("GuildRequestCard")

slot0.Ctor = function(slot0, slot1)
	slot0.tf = tf(slot1)
	slot0.nameTF = slot0.tf:Find("frame/request_info/name"):GetComponent(typeof(Text))
	slot0.levelTF = slot0.tf:Find("frame/request_info/level"):GetComponent(typeof(Text))
	slot0.dateTF = slot0.tf:Find("frame/request_info/date"):GetComponent(typeof(Text))
	slot0.msg = slot0.tf:Find("frame/request_content/Text"):GetComponent(typeof(Text))
	slot0.iconTF = slot0.tf:Find("frame/shipicon/icon"):GetComponent(typeof(Image))
	slot0.starsTF = slot0.tf:Find("frame/shipicon/stars")
	slot0.circle = slot0.tf:Find("frame/shipicon/frame")
	slot0.starTF = slot0.tf:Find("frame/shipicon/stars/star")
	slot0.rejectBtn = slot0.tf:Find("frame/refuse_btn")
	slot0.accpetBtn = slot0.tf:Find("frame/accpet_btn")
end

slot0.Update = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot7, slot4_1
	slot0_1:Clear()

	slot0_1.requestVO = slot1
	slot0_1.nameTF.text = slot1.player.name
	slot0_1.levelTF.text = "Lv." .. slot1.player.level
	slot0_1.dateTF.text = getOfflineTimeStamp(slot1.timestamp)
	slot0_1.msg.text = slot1.content
	slot3 = slot1.player
	slot4_1 = AttireFrame.attireFrameRes(slot3, slot3.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot3.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot4_1, slot4_1, true, function (slot0)
		if IsNil(slot0_1.tf) then
			return
		end

		if slot0_1.circle then
			slot0.name = slot4_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.circle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot4_1, slot4_1, slot0)
		end
	end)

	slot5 = pg.ship_data_statistics[slot1.player.icon]

	if slot5 then
		slot6 = slot1.player

		LoadSpriteAsync("qicon/" .. slot6:getPainting(), function (slot0)
			slot0_1.iconTF.sprite = slot0
		end)

		slot7 = slot0_1.starsTF.childCount

		for slot11 = slot7, slot5.star - 1 do
			cloneTplTo(slot0_1.starTF, slot0_1.starsTF)
		end

		for slot11 = 1, slot7 do
			setActive(slot0_1.starsTF:GetChild(slot11 - 1), slot11 <= slot5.star)
		end
	end
end

slot0.Clear = function(slot0)
	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0)
		slot2 = slot1.gameObject.name

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot2, slot2, slot1.gameObject)
	end
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0
