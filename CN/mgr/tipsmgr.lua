local slot1, slot0_0
pg = pg or {}
slot0_0 = pg
slot0_0.TipsMgr = singletonClass("TipsMgr")
slot1 = slot0_0.TipsMgr

slot1.Ctor = function(slot0)
	slot0._go = nil
end

slot1.Init = function(slot0_1, slot1_1)
	print("initializing tip manager...")

	slot0_1._count = 0
	slot0_1._tipTable = {}

	LoadAnyAsync("ui/TipPanel", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)
		slot0_1._go.transform:SetParent(GameObject.Find("Overlay/UIOverlay").transform, false)

		slot0_1._tips = slot0_1._go.transform:Find("toolTip")
		slot0_1._picTips = slot0_1._go.transform:Find("toolPicTip")
		slot0_1._grid = slot0_1._go.transform:Find("Grid")

		slot1_1()
	end, true)
end

slot1.ShowTips = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot0_0.CriMgr.GetInstance()

	slot4:PlaySoundEffect_V3(slot3 or SFX_UI_TIP)
	slot0_1._go.transform:SetAsLastSibling()
	SetActive(slot0_1._go, true)

	slot0_1._count = slot0_1._count + 1
	slot4 = cloneTplTo(slot0_1._tips, slot0_1._grid)

	setText(slot4.transform:Find("Text"), "<color=" .. (slot2 or "white") .. ">" .. slot1 .. "</color>")

	slot4.transform.localScale = Vector3(0, 0.1, 1)

	LeanTween.scale(slot4, Vector3(1.8, 0.1, 1), 0.1):setUseEstimatedTime(true)
	LeanTween.scale(slot4, Vector3(1.1, 1.1, 1), 0.1):setDelay(0.1):setUseEstimatedTime(true)

	slot6 = function(slot0_2, slot1)
		local slot2
		slot2 = GetOrAddComponent(slot0_2, "CanvasGroup")

		Timer.New(function ()
			if IsNil(slot0_2) then
				return
			end

			LeanTween.scale(slot0_2, Vector3(0.1, 1.5, 1), 0.1):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
				LeanTween.scale(slot0_2, Vector3.zero, 0.1):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
					Destroy(slot0_2)

					for slot3, slot4 in pairs(slot0_1._tipTable) do
						if slot4 == slot0_2 then
							table.remove(slot0_1._tipTable, slot3)
						end
					end

					slot0_1._count = slot0_1._count - 1

					if slot0_1._count == 0 then
						SetActive(slot0_1._go, false)
					end
				end))
			end))
		end, 3):Start()
	end

	if slot0_1._count <= 3 then
		slot0_1._tipTable[slot0_1._count] = slot4

		slot6(slot4, slot0_1._count)
	else
		Destroy(slot0_1._tipTable[1])
		table.remove(slot0_1._tipTable, 1)

		slot0_1._count = 3
		slot0_1._tipTable[3] = slot4

		slot6(slot4, slot0_1._count)
	end
end

slot1.ShowPicTips = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot7
	slot5 = slot0_0.CriMgr.GetInstance()

	slot5:PlaySoundEffect_V3(slot4 or SFX_UI_TIP)
	slot0_1._go.transform:SetAsLastSibling()
	SetActive(slot0_1._go, true)

	slot0_1._count = slot0_1._count + 1
	slot5 = cloneTplTo(slot0_1._picTips, slot0_1._grid)

	setText(slot5.transform:Find("Text"), "<color=" .. (slot3 or "white") .. ">\"" .. slot1 .. "\" x" .. slot2 .. "</color>")

	slot7 = function(slot0_2)
		local slot1, slot2
		slot1 = GetOrAddComponent(slot0_2, "CanvasGroup")
		slot1.alpha = 1
		slot2 = LeanTween.alphaCanvas(slot1, 0, 5):setUseEstimatedTime(true):setOnComplete(System.Action(function ()
			Destroy(slot0_2)

			for slot3, slot4 in pairs(slot0_1._tipTable) do
				if slot4 == slot0_2 then
					table.remove(slot0_1._tipTable, slot3)
				end
			end

			slot0_1._count = slot0_1._count - 1

			if slot0_1._count == 0 then
				SetActive(slot0_1._go, false)
			end
		end))
	end

	if slot0_1._count <= 3 then
		slot0_1._tipTable[slot0_1._count] = slot5

		slot7(slot5)
	else
		Destroy(slot0_1._tipTable[1])
		table.remove(slot0_1._tipTable, 1)

		slot0_1._count = 3
		slot0_1._tipTable[3] = slot5

		slot7(slot5)
	end
end
