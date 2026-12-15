pg = pg or {}
pg.DynamicBgMgr = singletonClass("DynamicBgMgr")
slot0 = pg.DynamicBgMgr

slot0.Ctor = function(slot0)
	slot0.cache = {}
end

slot0.LoadBg = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot7_1, slot8_1, slot9_1
	slot7_1 = "bg/star_level_bg_" .. slot2
	slot8_1 = "ui/star_level_bg_" .. slot2
	slot9_1 = slot1_1:getUIName()

	slot0_1:ClearBg(slot9_1)

	if checkABExist(slot8_1) then
		PoolMgr.GetInstance():GetPrefab(slot8_1, "", true, function (slot0)
			local slot1
			if slot1_1.exited then
				PoolMgr.GetInstance():ReturnPrefab(slot8_1, "", slot0, true)

				return
			end

			setActive(slot4_1, false)
			setParent(slot0, slot3_1, false)
			setActive(slot0, false)
			setActive(slot0, true)

			slot1 = slot0:GetComponent(typeof(CriManaEffectUI))

			if slot1 then
				slot1.renderMode = CriWare.CriManaMovieMaterialBase.RenderMode.Always

				slot1:Pause(false)
			else
				tf(slot0).anchorMin = Vector2(0, 0)
				tf(slot0).anchorMax = Vector2(1, 1)
				tf(slot0).offsetMin = Vector2(0, 0)
				tf(slot0).offsetMax = Vector2(0, 0)
			end

			slot0_1.cache[slot9_1] = {
				path = slot8_1,
				dyBg = slot0
			}

			existCall(slot5_1, slot0)
		end, 1)
	else
		PoolMgr.GetInstance():GetSprite(slot7_1, "", true, function (slot0)
			if slot1_1.exited then
				PoolMgr.GetInstance():DecreasSprite(slot7_1, "")

				return
			end

			setActive(slot4_1, true)
			setImageSprite(slot4_1, slot0)

			slot0_1.cache[slot9_1] = {
				path = slot7_1,
				staticBgTf = slot4_1,
				sp = slot0
			}

			existCall(slot6_1, slot0)
		end)
	end
end

slot0.ClearBg = function(slot0, slot1)
	local slot2, slot3
	if not slot0.cache[slot1] then
		return
	end

	slot2 = slot0.cache[slot1]

	if slot2.dyBg then
		slot3 = slot2.dyBg:GetComponent(typeof(CriManaEffectUI))

		if slot3 then
			slot3:Pause(true)
		end

		PoolMgr.GetInstance():ReturnPrefab(slot2.path, "", slot2.dyBg, true)
	elseif slot2.staticBgTf then
		PoolMgr.GetInstance():DecreasSprite(slot2.path, "")
	else
		assert(false)
	end

	slot0.cache[slot1] = nil
end
