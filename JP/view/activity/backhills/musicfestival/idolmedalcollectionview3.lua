local slot0_0
slot0_0 = class("IdolMedalCollectionView3", import(".IdolMedalCollectionView2"))

slot0_0.GetContainerPositions = function(slot0)
	return {
		0,
		100
	}
end

slot0_0.GetActivityID = function(slot0)
	return ActivityConst.MUSIC_FESTIVAL_MEDALCOLLECTION_3
end

slot0_0.getUIName = function(slot0)
	return "IdolMedalCollectionUI3"
end

slot0_0.didEnter = function(slot0)
	local slot1
	slot1 = math.random()

	setActive(slot0.bg:Find("1"), slot1 >= 0.5)
	setActive(slot0.bg:Find("2"), slot1 < 0.5)
	slot0_0.super.didEnter(slot0)
	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.idol3rd_collection.tip
		})
	end, SFX_PANEL)
end

slot0_0.IsShowMainTip = function(slot0)
	return Activity.IsActivityReady(slot0)
end

return slot0_0
