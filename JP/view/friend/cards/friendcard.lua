slot0 = class("FriendCard")

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.go = slot1
	slot0.tf = tf(slot1)
	slot0.nameTF = slot0.tf:Find("frame/request_info/name_bg/Text"):GetComponent(typeof(Text))
	slot0.iconTF = slot0.tf:Find("icon/icon_bg/icon"):GetComponent(typeof(Image))
	slot0.circle = slot0.tf:Find("icon/icon_bg/frame")
	slot0.starList = UIItemList.New(slot0.tf:Find("icon/icon_bg/stars"), slot0.tf:Find("icon/icon_bg/stars/star"))
	slot0.manifestoTF = slot0.tf:Find("frame/request_content/Text"):GetComponent(typeof(Text))
	slot0.resumeBtn = slot0.tf:Find("resume_btn")
end

slot0.update = function(slot0_1, slot1)
	local slot2, slot3, slot4_1
	slot0_1:clear()

	slot0_1.friendVO = slot1
	slot0_1.nameTF.text = slot1.name
	slot2 = pg.ship_data_statistics[slot1.icon]
	slot3 = Ship.New({
		configId = slot1.icon
	})

	LoadSpriteAsync("qicon/" .. slot3:getPrefab(), function (slot0)
		slot0_1.iconTF.sprite = slot0
	end)

	slot4_1 = AttireFrame.attireFrameRes(slot1, slot1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot1.propose)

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
	slot0_1.starList:align(slot3:getStar())
end

slot0.clear = function(slot0)
	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end
end

slot0.dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:clear()
end

return slot0
