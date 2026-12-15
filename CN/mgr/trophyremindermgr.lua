local slot1, slot0_0
pg = pg or {}
slot0_0 = pg
slot0_0.TrophyReminderMgr = singletonClass("TrophyReminderMgr")
slot1 = slot0_0.TrophyReminderMgr

slot1.Ctor = function(slot0)
	slot0._go = nil
end

slot1.Init = function(slot0_1, slot1_1)
	print("initializing tip manager...")

	slot0_1._count = 0
	slot0_1._tipTable = {}

	LoadAnyAsync("ui/TrophyRemindPanel", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)
		slot0_1._go.transform:SetParent(GameObject.Find("Overlay/UIOverlay").transform, false)

		slot0_1._tips = slot0_1._go.transform:Find("trophyRemind")
		slot0_1._grid = slot0_1._go.transform:Find("Grid_trophy")

		slot1_1()
	end)
end

slot1.ShowTips = function(slot0_1, slot1)
	local slot2, slot3, slot4_1
	slot0_0.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_TIP)
	slot0_1._go.transform:SetAsLastSibling()
	SetActive(slot0_1._go, true)

	slot0_1._count = slot0_1._count + 1
	slot2 = cloneTplTo(slot0_1._tips, slot0_1._grid)
	slot3 = slot0_0.medal_template[slot1]

	LoadImageSpriteAsync("medal/s_" .. slot3.icon, slot2.transform:Find("content/icon"), "", true)
	setText(slot2.transform:Find("content/name"), slot3.name)
	setText(slot2.transform:Find("content/label"), i18n("trophy_achieved"))

	slot4_1 = slot2.transform:Find("content")
	slot4_1.localPosition = Vector3(-850, 0, 0);

	(function (slot0_2)
		LeanTween.moveX(rtf(slot4_1), -275, 0.5)
		LeanTween.moveX(rtf(slot4_1), -850, 0.5):setDelay(5):setOnComplete(System.Action(function ()
			Destroy(slot0_2)

			slot0_1._count = slot0_1._count - 1

			if slot0_1._count == 0 then
				SetActive(slot0_1._go, false)
			end
		end))
	end)(slot2)
end
