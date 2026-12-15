local slot0, slot2, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0 = singletonClass("PoolMgr")
pg = pg or {}
pg.PoolMgr = slot0
PoolMgr = slot0
slot1_0 = require("Mgr/Pool/PoolPlural")
slot2 = require("Mgr/Pool/PoolSingleton")
slot3_0 = require("Mgr/Pool/PoolObjPack")
slot4_0 = require("Mgr/Pool/PoolUtil")
slot5_0 = ResourceMgr.Inst

slot0.Ctor = function(slot0)
	slot0.root = GameObject.New("__Pool__").transform
	slot0.pools_plural = {}
	slot0.pools_pack = {}
	slot0.callbacks = {}
	slot0.pluralIndex = 0
	slot0.singleIndex = 0
	slot0.preloadDic = {
		["ui/share/world_common_atlas"] = 1,
		["shipyardicon/unknown"] = 1,
		["ui/commonui_atlas"] = 1,
		channel = 1,
		skillframe = 1,
		["painting/mat"] = 1,
		["ui/share/msgbox_atlas"] = 1,
		shipframeb = 1,
		["ui/story_atlas"] = 1,
		["ui/guide_atlas"] = 1,
		energy = 1,
		weaponframes = 1,
		attricon = 1,
		skinicon = 1,
		shipstatus = 1,
		custom_builtin = 1,
		shiptype = 1,
		shipframe = 1
	}
	slot0.keepDic = {}
end

slot0.Init = function(slot0_1, slot1)
	local slot2
	print("initializing pool manager...")

	slot2 = {}

	for slot6_1, slot7 in pairs(slot0_1.preloadDic) do
		table.insert(slot2, function (slot0_2)
			AssetBundleHelper.LoadAssetBundle(slot6_1, true, true, function (slot0)
				slot0_1:AddPoolsPack(slot6_1, slot0)
				slot0_2()
			end)
		end)
	end

	slot0_1:RegisterUIConst()
	seriesAsync(slot2, slot1)
end

slot0.GetSpineChar = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6, slot7, slot8
	slot4 = {}
	slot6 = "char/" .. slot1_1
	slot7, slot8 = HXSet.autoHxShiftPath("char/" .. slot1_1, slot1_1)
	slot8 = slot8 .. "_SkeletonData"

	slot0_1:FromPlural(slot7, "", slot2, 1, function (slot0)
		setActiveViaLayer(slot0, true)
		slot3_1(slot0)
	end, function (slot0)
		local slot1
		assert(slot0 ~= nil, "Spine角色不存在: " .. slot1_1)

		slot0 = SpineAnimUI.AnimChar(slot1_1, slot0)

		tf(slot0):SetParent(slot0_1.root, false)

		slot1 = slot0:GetComponent("SkeletonGraphic")
		slot1.material = slot1.skeletonDataAsset.atlasAssets[0].materials[0]

		slot0:SetActive(false)

		return slot0
	end)
end

slot0.ReturnSpineChar = function(slot0, slot1, slot2)
	local slot4
	slot4 = "char/" .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot4] then
		if slot2:GetComponent("SkeletonGraphic").allowMultipleCanvasRenderers then
			UIUtil.ClearChildren(slot2, {
				"Renderer"
			})
		else
			UIUtil.ClearChildren(slot2)
		end

		setActiveViaLayer(slot2.transform, true)
		slot2:SetActive(false)
		slot2.transform:SetParent(slot0.root, false)

		slot2.transform.localPosition = Vector3.New(0, 0, 0)
		slot2.transform.localScale = Vector3.New(0.5, 0.5, 1)
		slot2.transform.localRotation = Quaternion.identity

		slot0.pools_plural[slot4]:Enqueue(slot2)
		slot0:ExcessSpineChar()
	else
		slot4_0.Destroy(slot2)
	end
end

slot0.ExcessSpineChar = function(slot0, slot1)
	local slot4
	slot2 = 0
	slot3 = 6
	slot4 = {}

	for slot8, slot9 in pairs(slot0.pools_plural) do
		if string.find(slot8, "char/", nil, true) == 1 and slot9:AllReturned() then
			table.insert(slot4, slot8)
		end
	end

	if slot1 then
		for slot8, slot9 in ipairs(slot4) do
			slot0.pools_plural[slot9]:Clear()

			slot0.pools_plural[slot9] = nil
		end
	elseif slot3 < #slot4 then
		gcAll()
	end
end

slot0.GetSpineSkel = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5
	slot4, slot5 = HXSet.autoHxShiftPath("char/" .. slot1, slot1)
	slot5 = slot5 .. "_SkeletonData"

	slot0:LoadAsset(slot4, "", typeof(Object), slot2, function (slot0)
		slot3_1(slot0)
	end, true)
end

slot0.IsSpineSkelCached = function(slot0, slot1)
	return slot0.pools_plural["char/" .. slot1] ~= nil
end

slot6_0 = {
	WorldResPanel = 3,
	ResPanel = 3
}
slot7_0 = {
	"ResPanel",
	"WorldResPanel",
	"NewMainUI",
	"DockyardUI",
	"AwardInfoUI",
	"SkillInfoUI",
	"ItemInfoUI",
	"ShipDetailView",
	"LevelFleetSelectView",
	"Loading",
	"WorldUI"
}

slot0.RegisterUIConst = function(slot0)
	for slot4, slot5 in ipairs(slot7_0) do
		slot0:KeepUICache(slot5, true)
	end
end

slot0.GetUI = function(slot0, slot1, slot2, slot3)
	slot0:FromPlural("ui/" .. slot1, "", slot2, slot6_0[slot1] or 1, slot3)
end

slot0.ReturnUI = function(slot0, slot1, slot2)
	local slot4
	slot4 = "ui/" .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot4] then
		setActiveViaLayer(slot2, false)
		slot2.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot4]:Enqueue(slot2, true)

		if slot0.pools_plural[slot4]:AllReturned() and (not slot0.callbacks[slot4] or #slot0.callbacks[slot4] == 0) then
			slot0.pools_plural[slot4]:Clear()

			slot0.pools_plural[slot4] = nil
		end
	else
		slot4_0.Destroy(slot2)
	end
end

slot0.PreloadUI = function(slot0_1, slot1_1, slot2)
	local slot3, slot5_1
	slot3 = {}
	slot5_1 = "ui/" .. slot1_1

	if not slot0_1.pools_plural[slot5_1] then
		table.insert(slot3, function (slot0_2)
			slot0_1:GetUI(slot1_1, true, function (slot0)
				setActive(slot0, false)
				slot0_1.pools_plural[slot5_1]:Enqueue(slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0.KeepUICache = function(slot0, slot1, slot2)
	local slot3
	slot3 = "ui/" .. slot1
	slot0.keepDic[slot3] = slot2 or nil

	if slot0.pools_plural[slot3] then
		slot0.pools_plural[slot3]:SetKeep(tobool(slot0.keepDic[slot3]))

		if slot0.pools_plural[slot3]:AllReturned() and (not slot0.callbacks[slot3] or #slot0.callbacks[slot3] == 0) then
			slot0.pools_plural[slot3]:Clear()

			slot0.pools_plural[slot3] = nil
		end
	end
end

slot0.PreloadPainting = function(slot0_1, slot1_1, slot2)
	local slot3, slot5_1
	slot3 = {}
	slot5_1 = "painting/" .. slot1_1

	if not slot0_1.pools_plural[slot5_1] then
		table.insert(slot3, function (slot0_2)
			slot0_1:GetPainting(slot1_1, true, function (slot0)
				slot0_1.pools_plural[slot5_1]:Enqueue(slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0.GetPainting = function(slot0, slot1_1, slot2, slot3_1)
	local slot4, slot5
	slot4 = "painting/" .. slot1_1
	slot5 = slot4

	slot0:FromPlural(slot4, "", slot2, 1, function (slot0)
		slot0:SetActive(true)

		if ShipExpressionHelper.DefaultFaceless(slot1_1) then
			setActive(tf(slot0):Find("face"), true)
		end

		slot3_1(slot0)
	end)
end

slot0.ReturnPainting = function(slot0, slot1, slot2)
	local slot4, slot5
	slot4 = "painting/" .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot4] then
		setActiveViaLayer(slot2, true)

		slot5 = tf(slot2):Find("face")

		if slot5 then
			setActive(slot5, false)
		end

		slot2:SetActive(false)
		slot2.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot4]:Enqueue(slot2)
		slot0:ExcessPainting()
	else
		slot4_0.Destroy(slot2)
	end
end

slot0.ExcessPainting = function(slot0, slot1)
	local slot4
	slot2 = 0
	slot3 = 6
	slot4 = {}

	for slot8, slot9 in pairs(slot0.pools_plural) do
		if string.find(slot8, "painting/", nil, true) == 1 and slot9:AllReturned() then
			table.insert(slot4, slot8)
		end
	end

	if slot1 then
		for slot8, slot9 in ipairs(slot4) do
			slot0.pools_plural[slot9]:Clear()

			slot0.pools_plural[slot9] = nil
		end
	elseif slot3 < #slot4 then
		gcAll(false)
	end
end

slot0.GetPaintingWithPrefix = function(slot0, slot1_1, slot2, slot3_1, slot4)
	local slot5, slot6
	slot5 = slot4 .. slot1_1
	slot6 = slot5

	slot0:FromPlural(slot5, "", slot2, 1, function (slot0)
		slot0:SetActive(true)

		if ShipExpressionHelper.DefaultFaceless(slot1_1) then
			setActive(tf(slot0):Find("face"), true)
		end

		slot3_1(slot0)
	end)
end

slot0.ReturnPaintingWithPrefix = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot5 = slot3 .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot5] then
		setActiveViaLayer(slot2, true)

		slot6 = tf(slot2):Find("face")

		if slot6 then
			setActive(slot6, false)
		end

		slot2:SetActive(false)
		slot2.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot5]:Enqueue(slot2)
		slot0:ExcessPainting()
	else
		slot4_0.Destroy(slot2)
	end
end

slot0.GetSpinePainting = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5, slot6
	slot4 = nil
	slot5, slot6 = HXSet.autoHxShift("spinePainting/", slot1)

	slot0:FromPlural(slot5 .. slot6, "", slot2, 1, function (slot0)
		slot0:SetActive(true)
		slot3_1(slot0)
	end)
end

slot0.ReturnSpinePainting = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = nil
	slot4, slot1 = HXSet.autoHxShift("spinePainting/", slot1)
	slot4 = slot4 .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot4] then
		setActiveViaLayer(slot2, true)
		slot2:SetActive(false)
		slot2.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot4]:Enqueue(slot2)
		slot0:ExcessDymPainting()
	else
		slot4_0.Destroy(slot2)
	end
end

slot0.GetLive2D = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5, slot6
	slot4 = nil
	slot5, slot6 = HXSet.autoHxShift("live2d/", slot1)

	slot0:FromPlural(slot5 .. slot6, "", slot2, 1, function (slot0)
		slot0:SetActive(true)
		slot3_1(slot0)
	end)
end

slot0.ReturnLive2D = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = nil
	slot4, slot1 = HXSet.autoHxShift("live2d/", slot1)
	slot4 = slot4 .. slot1

	if IsNil(slot2) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot4] then
		setActiveViaLayer(slot2, true)
		slot2:SetActive(false)
		slot2.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot4]:Enqueue(slot2, true)
		slot0:ExcessDymPainting()
	else
		slot4_0.Destroy(slot2)
	end
end

slot8_0 = {
	["spinePainting/"] = true,
	["live2d/"] = true
}
slot9_0 = ApartmentProxy.CheckDeviceRAMEnough() and 6 or 2
slot10_0 = 0

slot0.ExcessDymPainting = function(slot0, slot1)
	local slot2, slot3, slot4, slot10
	slot2 = 0
	slot3 = slot9_0
	slot4 = {}

	for slot8, slot9 in pairs(slot0.pools_plural) do
		slot10 = string.find(slot8, "/", nil, true)

		if slot10 and slot8_0[string.sub(slot8, 1, slot10)] and slot9:AllReturned() then
			table.insert(slot4, slot8)
		end
	end

	slot10_0 = slot10_0 + 1

	if slot1 then
		slot10_0 = 0

		for slot8, slot9 in ipairs(slot4) do
			slot0.pools_plural[slot9]:Clear()

			slot0.pools_plural[slot9] = nil
		end
	elseif slot3 < #slot4 then
		gcAll(false)
	elseif slot10_0 >= 5 then
		gcAll(false)
	end
end

slot0.GetSprite = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:FromObjPack(slot1, tostring(slot2), typeof(Sprite), slot3, function (slot0)
		slot4_1(slot0)
	end)
end

slot0.DecreasSprite = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1

	if slot0.pools_pack[slot3] then
		slot0.pools_pack[slot3]:Remove(slot2)

		if slot0.pools_pack[slot3]:GetAmount() <= 0 then
			slot0:RemovePoolsPack(slot3)
		end
	end
end

slot0.DestroySprite = function(slot0, slot1)
	slot0:RemovePoolsPack(slot1)
end

slot0.DestroyAllSprite = function(slot0)
	local slot2
	slot2 = 24

	print("cached sprite size: " .. math.ceil(slot0:SpriteMemUsage() * 10) / 10 .. "/" .. slot2 .. "MB")

	for slot6, slot7 in pairs(slot0.pools_pack) do
		slot0:RemovePoolsPack(slot6)
	end

	slot5_0:unloadUnusedAssetBundles()
end

slot0.DisplayPoolPacks = function(slot0)
	local slot1
	slot1 = nil

	for slot5, slot6 in pairs(slot0.pools_pack) do
		table.insert(slot1, slot5)

		for slot10, slot11 in pairs(slot6.items) do
			table.insert(slot1, string.format("assetName:%s type:%s", slot10, tostring(slot6.type.FullName)))
		end
	end

	warning(table.concat(slot1, "\n"))
end

slot0.SpriteMemUsage = function(slot0)
	local slot1, slot9, slot15, slot16, slot18
	slot1 = 0
	slot2 = 9.5367431640625e-07
	slot3 = typeof(Sprite)

	for slot7, slot8 in pairs(slot0.pools_pack) do
		slot9 = {}

		for slot13, slot14 in pairs(slot8.items) do
			if slot8.typeDic[slot13] == slot3 then
				slot15 = slot8.items[slot13].texture
				slot16 = slot15.name

				if not slot9[slot16] then
					slot17 = 4
					slot18 = slot15.format

					if slot18 == TextureFormat.RGB24 then
						slot17 = 3
					elseif slot18 == TextureFormat.ARGB4444 or slot18 == TextureFormat.RGBA4444 then
						slot17 = 2
					elseif slot18 == TextureFormat.DXT5 or slot18 == TextureFormat.ASTC_4x4 or slot18 == TextureFormat.ETC2_RGBA8 then
						slot17 = 1
					elseif slot18 == TextureFormat.PVRTC_RGB4 or slot18 == TextureFormat.PVRTC_RGBA4 or slot18 == TextureFormat.ETC_RGB4 or slot18 == TextureFormat.ETC2_RGB or slot18 == TextureFormat.ASTC_6x6 or slot18 == TextureFormat.DXT1 then
						slot17 = 0.5
					end

					slot1 = slot1 + slot15.width * slot15.height * slot17 * slot2 / 8
					slot9[slot16] = true
				end
			end
		end
	end

	return slot1
end

slot11_0 = 64
slot12_0 = {
	"chapter/",
	"emoji/",
	"world/"
}

slot0.GetPrefab = function(slot0_1, slot1_1, slot2, slot3, slot4_1, slot5)
	local slot6
	slot6 = slot1_1

	slot0_1:FromPlural(slot1_1, "", slot3, slot5 or slot11_0, function (slot0)
		local slot1
		if string.find(slot1_1, "emoji/") == 1 then
			slot1 = slot0:GetComponent(typeof(CriManaEffectUI))

			if slot1 then
				slot1:Pause(false)
			end
		end

		slot0:SetActive(true)
		tf(slot0):SetParent(slot0_1.root, false)
		slot4_1(slot0)
	end)
end

slot0.ReturnPrefab = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	slot5 = slot1

	if IsNil(slot3) then
		Debugger.LogError(debug.traceback("empty go: " .. slot1))
	elseif slot0.pools_plural[slot5] then
		if string.find(slot1, "emoji/") == 1 then
			slot6 = slot3:GetComponent(typeof(CriManaEffectUI))

			if slot6 then
				slot6:Pause(true)
			end
		end

		slot3:SetActive(false)
		slot3.transform:SetParent(slot0.root, false)
		slot0.pools_plural[slot5]:Enqueue(slot3)

		if slot4 and slot0.pools_plural[slot5]:AllReturned() and (not slot0.callbacks[slot5] or #slot0.callbacks[slot5] == 0) then
			slot0:DestroyPrefab(slot1, slot2)
		end
	else
		slot4_0.Destroy(slot3)
	end
end

slot0.DestroyPrefab = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1

	if slot0.pools_plural[slot3] then
		slot0.pools_plural[slot3]:Clear()

		slot0.pools_plural[slot3] = nil
	end
end

slot0.DestroyAllPrefab = function(slot0_1)
	local slot1
	slot1 = {}

	for slot5_1, slot6 in pairs(slot0_1.pools_plural) do
		if _.any(slot12_0, function (slot0)
			return string.find(slot5_1, slot0) == 1
		end) then
			slot6:Clear()
			table.insert(slot1, slot5_1)
		end
	end

	_.each(slot1, function (slot0)
		slot0_1.pools_plural[slot0] = nil
	end)
end

slot0.DisplayPluralPools = function(slot0)
	local slot1
	slot1 = ""

	for slot5, slot6 in pairs(slot0.pools_plural) do
		if #slot1 > 0 then
			slot1 = slot1 .. "\n"
		end

		slot1 = slot1 .. " " .. table.concat(_.map({
			slot5,
			"balance",
			slot6.balance,
			"currentItmes",
			#slot6.items
		}, function (slot0)
			return tostring(slot0)
		end), " ")
	end

	warning(slot1)
end

slot0.GetPluralStatus = function(slot0, slot1)
	if not slot0.pools_plural[slot1] then
		return "NIL"
	end

	slot2 = slot0.pools_plural[slot1]

	return table.concat(_.map({
		slot1,
		"balance",
		slot2.balance,
		"currentItmes",
		#slot2.items
	}, tostring), " ")
end

slot0.FromPlural = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot8, slot7_1
	slot7_1 = slot2_1 == "" and slot1_1 or slot1_1 .. "|" .. slot2_1
	slot8 = {}

	if not slot0_1.pools_plural[slot7_1] then
		table.insert(slot8, function (slot0_2)
			slot0_1:LoadAsset(slot1_1, slot2_1, typeof(Object), slot3_1, function (slot0)
				if slot0 == nil then
					Debugger.LogError("can not find asset: " .. slot1_1 .. " : " .. slot2_1)

					return
				end

				if slot6_1 then
					slot0 = slot6_1(slot0)
				end

				if not slot0_1.pools_plural[slot7_1] then
					slot0_1.pools_plural[slot7_1] = slot1_0.New(slot0, slot4_1)

					slot0_1.pools_plural[slot7_1]:SetKeep(tobool(slot0_1.keepDic[slot7_1]))
				end

				slot0_2()
			end, true, true)
		end)
	end

	seriesAsync(slot8, function ()
		local slot0
		slot0 = slot0_1.pools_plural[slot7_1]
		slot0.index = slot0_1.pluralIndex
		slot0_1.pluralIndex = slot0_1.pluralIndex + 1

		slot5_1(slot0:Dequeue())
	end)
end

slot0.FromObjPack = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot7, slot9, slot6_1, slot8_1
	slot6_1 = slot1
	slot7 = {}
	slot8_1 = slot1
	slot9 = slot2_1

	if HXSet.isHx() then
		if slot2_1 == "" then
			if checkABExist(slot8_1 .. "_hx") then
				slot8_1 = slot8_1 .. "_hx"
			end
		else
			slot9 = slot9 .. "_hx"
		end
	end

	if not slot0_1.pools_pack[slot6_1] then
		table.insert(slot7, function (slot0_2)
			AssetBundleHelper.LoadAssetBundle(slot8_1, slot4_1, true, function (slot0)
				slot0_1:AddPoolsPack(slot6_1, slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot7, function ()
		slot5_1(slot0_1.pools_pack[slot6_1]:Get(slot2_1, slot3_1))
	end)
end

slot0.LoadAsset = function(slot0_1, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	local slot9, slot8_1
	slot1, slot2 = HXSet.autoHxShiftPath(slot1, slot2)
	slot8_1 = slot1 .. "|" .. slot2

	if slot0_1.callbacks[slot8_1] then
		if not slot4 then
			errorMsg("Sync Loading after async operation")
		end

		table.insert(slot0_1.callbacks[slot8_1], slot5)
	elseif slot4 then
		slot0_1.callbacks[slot8_1] = {
			slot5
		}
		slot9 = slot5_0

		slot9:getAssetAsync(slot1, slot2, slot3, UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1
			if slot0_1.callbacks[slot8_1] then
				slot1 = slot0_1.callbacks[slot8_1]
				slot0_1.callbacks[slot8_1] = nil

				while next(slot1) do
					table.remove(slot1)(slot0)
				end
			end
		end), slot6, slot7 or false)
	else
		slot5(slot5_0:getAssetSync(slot1, slot2, slot3, slot6, slot7 or false))
	end
end

slot0.AddPoolsPack = function(slot0, slot1, slot2)
	if slot0.pools_pack[slot1] then
		slot2:Dispose()
	else
		slot0.pools_pack[slot1] = slot3_0.New(slot1, slot2)
	end
end

slot0.RemovePoolsPack = function(slot0, slot1)
	if not slot0.pools_pack[slot1] or slot0.preloadDic[slot1] then
		return
	end

	slot0.pools_pack[slot1]:Clear()

	slot0.pools_pack[slot1] = nil
end

slot0.PrintPools = function(slot0)
	local slot1
	slot1 = ""

	for slot5, slot6 in pairs(slot0.pools_plural) do
		slot1 = slot1 .. "\n" .. slot5
	end

	warning(slot1)
end

slot0.PrintObjPack = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.pools_pack) do
		table.insert(slot1, slot5)

		for slot10, slot11 in pairs(slot6.items) do
			table.insert(slot1, "    :" .. slot10)
		end
	end

	warning(table.concat(slot1, "\n"))
end

return slot0
