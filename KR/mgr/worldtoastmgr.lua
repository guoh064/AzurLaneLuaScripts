local slot0_0
pg = pg or {}
pg.WorldToastMgr = singletonClass("WorldToastMgr")
slot0_0 = pg.WorldToastMgr
slot0_0.Type2PictrueName = {
	[0] = "type_operation",
	"type_fight",
	"type_search",
	"type_build",
	"type_defience",
	"type_special",
	"type_collection",
	"type_boss"
}

slot0_0.Init = function(slot0_1, slot1_1)
	LoadAnyAsync("ui/WorldTaskFloatUI", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1._tf = slot0_1._go.transform

		slot0_1._tf:SetParent(pg.UIMgr.GetInstance().OverlayToast, false)

		slot0_1.displayList = {}

		if slot1_1 then
			slot1_1()
		end
	end, true, true)
end

slot0_0.ShowToast = function(slot0, slot1, slot2)
	table.insert(slot0.displayList, {
		taskVO = slot1,
		isSubmitDone = slot2
	})

	if #slot0.displayList == 1 then
		slot0:StartToast()
	end
end

slot0_0.StartToast = function(slot0_1)
	local slot1, slot2, slot3
	setAnchoredPosition(slot0_1._tf, {
		y = slot0_1._tf.rect.height
	})
	setActive(slot0_1._tf, true)

	slot1 = slot0_1.displayList[1]

	setActive(slot0_1._tf:Find("accept_info"), not slot1.isSubmitDone)
	setActive(slot0_1._tf:Find("submit_info"), slot1.isSubmitDone)

	slot2 = slot1.taskVO

	GetImageSpriteFromAtlasAsync("ui/worldtaskfloatui_atlas", slot0_0.Type2PictrueName[slot2.config.type], slot0_1._tf:Find("type_icon"), true)
	setText(slot0_1._tf:Find("desc"), setColorStr(shortenString(slot2.config.name, 12), slot1.isSubmitDone and COLOR_GREEN or COLOR_WHITE))

	slot3 = {}

	table.insert(slot3, function (slot0)
		slot0_1.twId = LeanTween.moveY(slot0_1._tf, 0, 0.5):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot3, function (slot0)
		slot0_1.twId = LeanTween.moveY(slot0_1._tf, slot0_1._tf.rect.height, 0.5):setDelay(3):setOnComplete(System.Action(slot0))
	end)
	seriesAsync(slot3, function ()
		table.remove(slot0_1.displayList, 1)

		if #slot0_1.displayList > 0 then
			slot0_1:StartToast()
		else
			setActive(slot0_1._tf, false)
		end
	end)
end

slot0_0.Dispose = function(slot0)
	LeanTween.cancel(slot0.twId)

	slot0.displayList = nil
end
