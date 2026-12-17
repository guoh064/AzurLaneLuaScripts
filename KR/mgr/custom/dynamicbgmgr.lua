pg = pg or {}
pg.DynamicBgMgr = singletonClass("DynamicBgMgr")
slot0 = pg.DynamicBgMgr

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Ctor = function(slot0)
	slot0.cache = {}
end

slot0.LoadBg = function(slot0_1, slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot8, slot7_1, slot9_1
	slot7_1 = "bg/star_level_bg_" .. slot2
	slot8 = "ui/star_level_bg_" .. slot2
	slot9_1 = slot1:getUIName()

	slot0_1:ClearBg(slot9_1)

	if checkABExist(slot8) then
		slot0_1.cache[slot9_1] = slot0_1:GetLoader():GetPrefab(slot8, "", true, function (slot0)
			local slot1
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

			existCall(slot5_1, slot0)
		end)
	else
		slot0_1.cache[slot9_1] = slot0_1:GetLoader():GetAsset(slot7_1, "", typeof(Sprite), true, function (slot0)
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
	local slot2
	if not slot0.cache[slot1] then
		return
	end

	if isa(slot0.cache[slot1], GetPrefabRequestPackage) and slot0.cache[slot1].target then
		slot2 = slot0.cache[slot1].target:GetComponent(typeof(CriManaEffectUI))

		if slot2 then
			slot2:Pause(true)
		end
	end

	slot0:GetLoader():CancelRequest(slot0.cache[slot1])

	slot0.cache[slot1] = nil
end
