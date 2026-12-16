local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleConfig
slot4_0 = require("Mgr/Pool/PoolUtil")
slot5_0 = singletonClass("BattleResourceManager")
slot0_0.Battle.BattleResourceManager = slot5_0
slot5_0.__name = "BattleResourceManager"

slot5_0.Ctor = function(slot0)
	slot0.rotateScriptMap = setmetatable({}, {
		__mode = "kv"
	})
end

slot5_0.Init = function(slot0)
	slot0._preloadList = {}
	slot0._resCacheList = {}
	slot0._allPool = {}
	slot0._ob2Pool = {}
	slot0._pendingFXLoads = {}
	slot1 = GameObject()

	slot1:SetActive(false)

	slot1.name = "PoolRoot"
	slot1.transform.position = Vector3(-10000, -10000, 0)
	slot0._poolRoot = slot1
	slot0._bulletContainer = GameObject("BulletContainer")
	slot0._battleCVList = {}
end

slot5_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._allPool) do
		slot5:Dispose()
	end

	for slot4, slot5 in pairs(slot0._resCacheList) do
		if string.find(slot4, "Char/") then
			slot5_0.ClearCharRes(slot4, slot5)
		elseif string.find(slot4, "painting/") then
			slot5_0.ClearPaintingRes(slot4, slot5)
		else
			slot4_0.Destroy(slot5)
		end
	end

	slot0._resCacheList = {}
	slot0._ob2Pool = {}
	slot0._allPool = {}
	slot0._pendingFXLoads = {}

	Object.Destroy(slot0._poolRoot)

	slot0._poolRoot = nil

	Object.Destroy(slot0._bulletContainer)

	slot0._bulletContainer = nil
	slot0.rotateScriptMap = setmetatable({}, {
		__mode = "kv"
	})

	for slot4, slot5 in pairs(slot0._battleCVList) do
		pg.CriMgr.UnloadCVBank(slot5)
	end

	slot0._battleCVList = {}

	slot0_0.Battle.BattleDataFunction.ClearConvertedBarrage()
end

slot5_0.GetBulletPath = function(slot0)
	return "Item/" .. slot0
end

slot5_0.GetOrbitPath = function(slot0)
	return "orbit/" .. slot0
end

slot5_0.GetCharacterPath = function(slot0)
	return "Char/" .. slot0
end

slot5_0.GetCharacterGoPath = function(slot0)
	return "chargo/" .. slot0
end

slot5_0.GetAircraftIconPath = function(slot0)
	return "AircraftIcon/" .. slot0
end

slot5_0.GetFXPath = function(slot0)
	return "Effect/" .. slot0
end

slot5_0.GetPaintingPath = function(slot0)
	return "painting/" .. slot0
end

slot5_0.GetHrzIcon = function(slot0)
	return "herohrzicon/" .. slot0
end

slot5_0.GetSquareIcon = function(slot0)
	return "squareicon/" .. slot0
end

slot5_0.GetQIcon = function(slot0)
	return "qicon/" .. slot0
end

slot5_0.GetCommanderHrzIconPath = function(slot0)
	return "commanderhrz/" .. slot0
end

slot5_0.GetCommanderIconPath = function(slot0)
	return "commandericon/" .. slot0
end

slot5_0.GetShipTypeIconPath = function(slot0)
	return "shiptype/" .. slot0
end

slot5_0.GetMapPath = function(slot0)
	return "Map/" .. slot0
end

slot5_0.GetUIPath = function(slot0)
	return "UI/" .. slot0
end

slot5_0.GetResName = function(slot0)
	local slot1, slot2
	slot1 = slot0
	slot2 = string.find(slot1, "%/")

	while slot2 do
		slot1 = string.sub(slot1, slot2 + 1)
		slot2 = string.find(slot1, "%/")
	end

	return slot1
end

slot5_0.ClearCharRes = function(slot0, slot1)
	local slot3
	slot3 = slot1:GetComponent("SkeletonRenderer").skeletonDataAsset

	if not PoolMgr.GetInstance():IsSpineSkelCached(slot5_0.GetResName(slot0)) then
		UIUtil.ClearSharedMaterial(slot1)
	end

	slot4_0.Destroy(slot1)
end

slot5_0.ClearPaintingRes = function(slot0, slot1)
	PoolMgr.GetInstance():ReturnPainting(slot5_0.GetPaintingName(slot5_0.GetResName(slot0)), slot1)
end

slot5_0.DestroyOb = function(slot0, slot1)
	local slot2
	if slot1 == nil or IsNil(slot1) then
		return
	end

	slot2 = slot0._ob2Pool[slot1]
	slot0._ob2Pool[slot1] = nil

	if slot2 then
		slot2:Recycle(slot1)
	else
		slot4_0.Destroy(slot1)
	end
end

slot5_0.popPool = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetObject()

	if not slot2 then
		slot3.transform.parent = nil
	end

	slot0._ob2Pool[slot3] = slot1

	return slot3
end

slot5_0.InstCharacter = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.GetCharacterPath(slot1_1)
	slot4_1 = slot0_1._allPool[slot3_1]

	if slot4_1 then
		slot2_1(slot0_1:popPool(slot4_1))
	elseif slot0_1._resCacheList[slot3_1] ~= nil then
		slot0_1:InitPool(slot3_1, slot0_1._resCacheList[slot3_1])
		slot2_1(slot0_1:popPool(slot0_1._allPool[slot3_1]))
	else
		slot0_1:LoadSpineAsset(slot1_1, function (slot0)
			local slot1
			if not slot0_1._poolRoot then
				slot5_0.ClearCharRes(slot3_1, slot0)

				return
			end

			assert(slot0, "角色资源加载失败：" .. slot1_1)

			slot1 = SpineAnim.AnimChar(slot1_1, slot0)

			slot1:SetActive(false)
			slot0_1:InitPool(slot3_1, slot1)

			slot4_1 = slot0_1._allPool[slot3_1]

			slot2_1(slot0_1:popPool(slot4_1))
		end)
	end
end

slot5_0.LoadSpineAsset = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = slot0.GetCharacterPath(slot1)

	if not PoolMgr.GetInstance():IsSpineSkelCached(slot1) then
		ResourceMgr.Inst:getAssetAsync(slot3, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			slot2_1(slot0)
		end), true, true)
	else
		PoolMgr.GetInstance():GetSpineSkel(slot1, true, slot2_1)
	end
end

slot5_0.InstAirCharacter = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.GetCharacterGoPath(slot1_1)
	slot4_1 = slot0_1._allPool[slot3_1]

	if slot4_1 then
		slot2_1(slot0_1:popPool(slot4_1))
	elseif slot0_1._resCacheList[slot3_1] ~= nil then
		slot0_1:InitPool(slot3_1, slot0_1._resCacheList[slot3_1])
		slot2_1(slot0_1:popPool(slot0_1._allPool[slot3_1]))
	else
		ResourceMgr.Inst:getAssetAsync(slot3_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if not slot0_1._poolRoot then
				slot4_0.Destroy(slot0)

				return
			else
				assert(slot0, "飞机资源加载失败：" .. slot1_1)
				slot0_1:InitPool(slot3_1, slot0)

				slot4_1 = slot0_1._allPool[slot3_1]

				slot2_1(slot0_1:popPool(slot4_1))
			end
		end), true, true)
	end
end

slot5_0.InstBullet = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot3_1, slot4_1
	slot3_1 = slot0_1.GetBulletPath(slot1_1)
	slot4_1 = slot0_1._allPool[slot3_1]

	if slot4_1 then
		slot5 = slot0_1:popPool(slot4_1, true)

		if string.find(slot1_1, "_trail") then
			slot6 = slot5:GetComponentInChildren(typeof(UnityEngine.TrailRenderer))

			if slot6 then
				slot6:Clear()
			end
		end

		slot2_1(slot5)

		return true
	elseif slot0_1._resCacheList[slot3_1] ~= nil then
		slot0_1:InitPool(slot3_1, slot0_1._resCacheList[slot3_1])

		slot5 = slot0_1:popPool(slot0_1._allPool[slot3_1], true)

		if string.find(slot1_1, "_trail") then
			slot6 = slot5:GetComponentInChildren(typeof(UnityEngine.TrailRenderer))

			if slot6 then
				slot6:Clear()
			end
		end

		slot2_1(slot5)

		return true
	else
		ResourceMgr.Inst:getAssetAsync(slot3_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if not slot0_1._poolRoot then
				slot4_0.Destroy(slot0)

				return
			else
				assert(slot0, "子弹资源加载失败：" .. slot1_1)
				slot0_1:InitPool(slot3_1, slot0)

				slot4_1 = slot0_1._allPool[slot3_1]

				slot2_1(slot0_1:popPool(slot4_1, true))
			end
		end), true, true)

		return false
	end
end

slot5_0.InstFX = function(slot0_1, slot1_1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot3_1
	slot3_1 = slot0_1.GetFXPath(slot1_1)
	slot4 = nil
	slot5 = slot0_1._allPool[slot3_1]
	slot6 = slot0_1._resCacheList[slot3_1]

	if slot5 then
		slot4 = slot0_1:popPool(slot5, slot2)
	elseif slot6 ~= nil and not IsNil(slot6) then
		slot0_1:InitPool(slot3_1, slot6)

		slot4 = slot0_1:popPool(slot0_1._allPool[slot3_1], slot2)
	else
		slot0_1._resCacheList[slot3_1] = nil

		if not slot0_1._pendingFXLoads[slot3_1] then
			local slot7_1
			slot7_1 = {}
			slot0_1._pendingFXLoads[slot3_1] = slot7_1

			ResourceMgr.Inst:getAssetAsync(slot3_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				local slot2
				if slot0_1._pendingFXLoads[slot3_1] ~= slot7_1 then
					if slot0 and not IsNil(slot0) then
						slot4_0.Destroy(slot0)
					end

					return
				end

				slot2 = slot3_1
				slot0_1._pendingFXLoads[slot2] = nil

				assert(slot0 and not IsNil(slot0), "特效资源加载失败：" .. slot1_1)

				if slot0_1._allPool[slot3_1] then
					slot4_0.Destroy(slot0)
				else
					slot0_1._resCacheList[slot3_1] = slot0

					slot0_1:InitPool(slot3_1, slot0)
				end
			end), true, true)
		end

		slot4 = GameObject(slot1_1 .. "临时假obj")

		slot4:SetActive(false)
	end

	slot7 = tf(slot4):Find("bullet")

	if slot7 and slot7:GetComponent(typeof(SpineAnim)) then
		slot8 = slot7:GetComponent(typeof(SpineAnim))
		slot9 = slot7:GetComponent("SkeletonAnimation")
		slot10 = "normal"

		if slot9 then
			slot10 = SpineAnimUtil.GetCharAnimDirect(slot9, math.sign(slot7.localScale.x), "normal")
		end

		slot8:SetAction(slot10, 0, false)
	end

	return slot4
end

slot5_0.InstOrbit = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot2_1 = slot0_1.GetOrbitPath(slot1_1)
	slot3 = nil
	slot4 = slot0_1._allPool[slot2_1]

	if slot4 then
		slot3 = slot0_1:popPool(slot4)
	elseif slot0_1._resCacheList[slot2_1] ~= nil then
		slot0_1:InitPool(slot2_1, slot0_1._resCacheList[slot2_1])

		slot3 = slot0_1:popPool(slot0_1._allPool[slot2_1])
	else
		ResourceMgr.Inst:getAssetAsync(slot2_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if not slot0_1._poolRoot then
				slot4_0.Destroy(slot0)

				return
			else
				assert(slot0, "特效资源加载失败：" .. slot1_1)
				slot0_1:InitPool(slot2_1, slot0)
			end
		end), true, true)

		slot3 = GameObject(slot1_1 .. "临时假obj")

		slot3:SetActive(false)

		slot0_1._resCacheList[slot2_1] = slot3
	end

	return slot3
end

slot5_0.InstSkillPaintingUI = function(slot0)
	slot1 = slot0._allPool["UI/SkillPainting"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstSkillPaintingDALUI = function(slot0)
	slot1 = slot0._allPool["UI/SkillPaintingDAL"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstBossWarningUI = function(slot0)
	slot1 = slot0._allPool["UI/MonsterAppearUI"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstGridmanSkillUI = function(slot0)
	slot1 = slot0._allPool["UI/combatgridmanskillfloat"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstSkillFloatSpecialUI = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot5_0.GetUIPath(slot1)
	slot3 = slot0._allPool[slot2]

	if not slot3 then
		slot4 = slot0._resCacheList[slot2]

		assert(slot4, "特殊技能弹条资源未预加载：" .. slot2)

		slot3 = pg.Pool.New(slot0._poolRoot.transform, slot4, 1, 20, false, false):InitSize()
		slot0._allPool[slot2] = slot3
	end

	slot4 = slot3:GetObject()
	slot0._ob2Pool[slot4] = slot3

	return slot4
end

slot5_0.InstReisalinAPUI = function(slot0)
	slot1 = slot0._allPool["UI/combatreisalinapui"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstYumiaManaUI = function(slot0)
	slot1 = slot0._allPool["UI/combatyumiamanaui"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.InstPainting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.GetPaintingPath(slot1)
	slot3 = nil
	slot4 = slot0._allPool[slot2]

	if slot4 then
		slot3 = slot4:GetObject()
		slot0._ob2Pool[slot3] = slot4
	elseif slot0._resCacheList[slot2] ~= nil then
		slot3 = Object.Instantiate(slot0._resCacheList[slot2])

		slot3:SetActive(true)
	end

	return slot3
end

slot5_0.InstMap = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.GetMapPath(slot1)
	slot3 = nil
	slot4 = slot0._allPool[slot2]

	if slot4 then
		slot3 = slot4:GetObject()
		slot0._ob2Pool[slot3] = slot4
	elseif slot0._resCacheList[slot2] ~= nil then
		slot3 = Object.Instantiate(slot0._resCacheList[slot2])
	else
		assert(false, "地图资源没有预加载：" .. slot1)
	end

	slot3:SetActive(true)

	return slot3
end

slot5_0.InstCardPuzzleCard = function(slot0)
	slot1 = slot0._allPool["UI/CardTowerCardCombat"]
	slot2 = slot1:GetObject()
	slot0._ob2Pool[slot2] = slot1

	return slot2
end

slot5_0.GetCharacterIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetHrzIcon(slot1)]
end

slot5_0.GetCharacterSquareIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetSquareIcon(slot1)]
end

slot5_0.GetCharacterQIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetQIcon(slot1)]
end

slot5_0.GetAircraftIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetAircraftIconPath(slot1)]
end

slot5_0.GetShipTypeIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetShipTypeIconPath(slot1)]
end

slot5_0.GetCommanderHrzIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetCommanderHrzIconPath(slot1)]
end

slot5_0.GetCommanderIcon = function(slot0, slot1)
	return slot0._resCacheList[slot5_0.GetCommanderIconPath(slot1)]
end

slot5_0.GetShader = function(slot0, slot1)
	return pg.ShaderMgr.GetInstance():GetShader(slot3_0.BATTLE_SHADER[slot1])
end

slot5_0.AddPreloadResource = function(slot0, slot1)
	if type(slot1) == "string" then
		slot0._preloadList[slot1] = false
	elseif type(slot1) == "table" then
		for slot5, slot6 in ipairs(slot1) do
			slot0._preloadList[slot6] = false
		end
	end
end

slot5_0.AddPreloadCV = function(slot0, slot1)
	local slot2
	slot2 = ShipWordHelper.RawGetCVKey(slot1)

	if slot2 > 0 then
		slot0._battleCVList[slot2] = pg.CriMgr.GetBattleCVBankName(slot2)
	end
end

slot5_0.StartPreload = function(slot0_1, slot1_1, slot2_1)
	local slot12, slot13, slot3_1, slot4_1, slot5_1
	slot3_1 = 0
	slot4_1 = 0

	for slot8, slot9_1 in pairs(slot0_1._preloadList) do
		slot4_1 = slot4_1 + 1
	end

	for slot8, slot9_1 in pairs(slot0_1._battleCVList) do
		slot4_1 = slot4_1 + 1
	end

	slot5_1 = function()
		if not slot0_1._poolRoot then
			return
		end

		slot3_1 = slot3_1 + 1

		if slot4_1 < slot3_1 then
			return
		end

		if slot2_1 then
			slot2_1(slot3_1)
		end

		if slot3_1 == slot4_1 then
			slot0_1._preloadList = nil

			slot1_1()
		end
	end

	for slot9_1, slot10 in pairs(slot0_1._battleCVList) do
		pg.CriMgr.GetInstance():LoadBattleCV(slot9_1, slot5_1)
	end

	for slot9_1, slot10 in pairs(slot0_1._preloadList) do
		local slot11_1
		slot11_1 = slot0_1.GetResName(slot9_1)

		if slot11_1 == "" or slot0_1._resCacheList[slot9_1] ~= nil then
			slot5_1()
		elseif string.find(slot9_1, "herohrzicon/") or string.find(slot9_1, "qicon/") or string.find(slot9_1, "squareicon/") or string.find(slot9_1, "commanderhrz/") or string.find(slot9_1, "commandericon/") or string.find(slot9_1, "AircraftIcon/") then
			slot12, slot13 = HXSet.autoHxShiftPath(slot9_1, slot11_1)

			ResourceMgr.Inst:getAssetAsync(slot12, "", typeof(Sprite), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					if not slot0_1._poolRoot then
						slot4_0.Destroy(slot0)

						return
					end

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot5_1()
			end), true, true)
		elseif string.find(slot9_1, "shiptype/") then
			GetSpriteFromAtlasAsync("shiptype", string.split(slot9_1, "/")[2], function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					if not slot0_1._poolRoot then
						slot4_0.Destroy(slot0)

						return
					end

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot5_1()
			end)
		elseif string.find(slot9_1, "painting/") then
			PoolMgr.GetInstance():GetPainting(slot5_0.GetPaintingName(slot11_1), true, function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					if not slot0_1._poolRoot then
						slot5_0.ClearPaintingRes(slot9_1, slot0)

						return
					end

					ShipExpressionHelper.SetExpression(slot0, slot11_1)
					slot0:SetActive(false)

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot5_1()
			end)
		elseif string.find(slot9_1, "Char/") then
			slot0_1:LoadSpineAsset(slot11_1, function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					slot0 = SpineAnim.AnimChar(slot11_1, slot0)

					if not slot0_1._poolRoot then
						slot5_0.ClearCharRes(slot9_1, slot0)

						return
					end

					slot0:SetActive(false)

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot0_1:InitPool(slot9_1, slot0)
				slot5_1()
			end)
		elseif string.find(slot9_1, "UI/") then
			LoadAndInstantiateAsync("UI", slot11_1, function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					if not slot0_1._poolRoot then
						slot4_0.Destroy(slot0)

						return
					end

					slot0:SetActive(false)

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot0_1:InitPool(slot9_1, slot0)
				slot5_1()
			end, true, true)
		else
			ResourceMgr.Inst:getAssetAsync(slot9_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				if slot0 == nil then
					originalPrint("资源预加载失败，检查以下目录：>>" .. slot9_1 .. "<<")
				else
					if not slot0_1._poolRoot then
						slot4_0.Destroy(slot0)

						return
					end

					if slot0_1._resCacheList then
						slot0_1._resCacheList[slot9_1] = slot0
					end
				end

				slot0_1:InitPool(slot9_1, slot0)
				slot5_1()
			end), true, true)
		end
	end

	return slot4_1
end

slot5_0.GetPaintingName = function(slot0)
	slot1 = false

	return slot0 .. ((PlayerPrefs.GetInt(BATTLE_HIDE_BG, 1) <= 0 or checkABExist("painting/" .. slot0 .. "_n")) and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot0, 0) ~= 0 and checkABExist("painting/" .. slot0 .. "_n") and "_n" or "")
end

slot6_0 = Vector3(0, 10000, 0)

slot5_0.HideBullet = function(slot0)
	slot0.transform.position = slot6_0
end

slot5_0.InitParticleSystemCB = function(slot0)
	pg.EffectMgr.GetInstance():CommonEffectEvent(slot0)
end

slot5_0.InitPool = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0._poolRoot.transform

	if string.find(slot1, "Item/") then
		if slot2:GetComponentInChildren(typeof(UnityEngine.TrailRenderer)) ~= nil or slot2:GetComponentInChildren(typeof(ParticleSystem)) ~= nil then
			slot0._allPool[slot1] = pg.Pool.New(slot0._bulletContainer.transform, slot2, 15, 20, true, false):InitSize()
		else
			slot4 = pg.Pool.New(slot0._bulletContainer.transform, slot2, 20, 20, true, true)

			slot4:SetRecycleFuncs(slot5_0.HideBullet)
			slot4:InitSize()

			slot0._allPool[slot1] = slot4
		end
	elseif string.find(slot1, "Effect/") then
		if slot2:GetComponent(typeof(UnityEngine.ParticleSystem)) then
			slot4 = 5

			if string.find(slot1, "smoke") and not string.find(slot1, "smokeboom") then
				slot4 = 30
			elseif string.find(slot1, "feijiyingzi") then
				slot4 = 1
			end

			slot5 = pg.Pool.New(slot3, slot2, slot4, 20, false, false)

			slot5:SetInitFuncs(slot5_0.InitParticleSystemCB)
			slot5:InitSize()

			slot0._allPool[slot1] = slot5
		else
			slot4 = 8

			if string.find(slot1, "AntiAirArea") or string.find(slot1, "AntiSubArea") then
				slot4 = 1
			end

			GetOrAddComponent(slot2, typeof(ParticleSystemEvent))

			slot5 = pg.Pool.New(slot3, slot2, slot4, 20, false, false)

			slot5:InitSize()

			slot0._allPool[slot1] = slot5
		end
	elseif string.find(slot1, "Char/") then
		slot4 = 1

		if string.find(slot1, "danchuan") then
			slot4 = 3
		end

		slot5 = pg.Pool.New(slot3, slot2, slot4, 20, false, false):InitSize()

		slot5:SetRecycleFuncs(slot5_0.ResetSpineAction)

		slot0._allPool[slot1] = slot5
	elseif string.find(slot1, "chargo/") then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 3, 20, false, false):InitSize()
	elseif string.find(slot1, "orbit/") then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 2, 20, false, false):InitSize()
	elseif slot1 == "UI/SkillPainting" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/SkillPaintingDAL" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/MonsterAppearUI" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/CardTowerCardCombat" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 7, 20, false, false):InitSize()
	elseif slot1 == "UI/combatgridmanskillfloat" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/CombatSkillFloatSpecial" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/combatreisalinapui" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/combatyumiamanaui" then
		slot0._allPool[slot1] = pg.Pool.New(slot3, slot2, 1, 20, false, false):InitSize()
	elseif slot1 == "UI/CombatHPBar" .. slot0_0.Battle.BattleState.GetCombatSkinKey() then
		slot0_0.Battle.BattleHPBarManager.GetInstance():Init(slot2, slot3)
	elseif string.find(slot1, "UI/CombatHPPop") then
		slot0_0.Battle.BattlePopNumManager.GetInstance():Init(slot2, slot3)
	end
end

slot5_0.GetRotateScript = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.rotateScriptMap

	if slot3[slot1] then
		return slot3[slot1]
	end

	slot4 = GetOrAddComponent(slot1, "BulletRotation")
	slot3[slot1] = slot4

	return slot4
end

slot5_0.GetCommonResource = function()
	return {
		slot5_0.GetMapPath("visionLine"),
		slot5_0.GetMapPath("exposeLine"),
		slot5_0.GetFXPath(slot0_0.Battle.BattleCharacterFactory.MOVE_WAVE_FX_NAME),
		slot5_0.GetFXPath(slot0_0.Battle.BattleCharacterFactory.BOMB_FX_NAME),
		slot5_0.GetFXPath(slot0_0.Battle.BattleBossCharacterFactory.BOMB_FX_NAME),
		slot5_0.GetFXPath(slot0_0.Battle.BattleAircraftCharacterFactory.BOMB_FX_NAME),
		slot5_0.GetFXPath("AlertArea"),
		slot5_0.GetFXPath("TorAlert"),
		slot5_0.GetFXPath("SquareAlert"),
		slot5_0.GetFXPath("AntiAirArea"),
		slot5_0.GetFXPath("AntiSubArea"),
		slot5_0.GetFXPath("AimBiasArea"),
		slot5_0.GetFXPath("shock"),
		slot5_0.GetFXPath("qianting_chushui"),
		slot5_0.GetFXPath(slot3_0.PLAYER_SUB_BUBBLE_FX),
		slot5_0.GetFXPath("weaponrange"),
		slot5_0.GetUIPath("SkillPainting"),
		slot5_0.GetUIPath("MonsterAppearUI"),
		slot5_0.GetUIPath("combatreisalinapui"),
		slot5_0.GetUIPath("combatyumiamanaui"),
		slot5_0.GetUIPath("CombatHPBar" .. slot0_0.Battle.BattleState.GetCombatSkinKey()),
		slot5_0.GetUIPath("CombatHPPop" .. slot0_0.Battle.BattleState.GetCombatSkinKey())
	}
end

slot5_0.GetDisplayCommonResource = function()
	return {
		slot5_0.GetFXPath(slot0_0.Battle.BattleCharacterFactory.MOVE_WAVE_FX_NAME),
		slot5_0.GetFXPath(slot0_0.Battle.BattleCharacterFactory.BOMB_FX_NAME),
		slot5_0.GetFXPath(slot0_0.Battle.BattleCharacterFactory.DANCHUAN_MOVE_WAVE_FX_NAME)
	}
end

slot5_0.GetMapResource = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0_0.Battle.BattleMap

	for slot6, slot7 in ipairs(slot2.LAYERS) do
		for slot12, slot13 in ipairs(slot2.GetMapResNames(slot0, slot7)) do
			slot1[#slot1 + 1] = slot5_0.GetMapPath(slot13)
		end
	end

	return slot1
end

slot5_0.GetBuffResource = function()
	local slot0
	slot0 = {}

	for slot5, slot6 in ipairs(require("buffFXPreloadList")) do
		slot0[#slot0 + 1] = slot5_0.GetFXPath(slot6)
	end

	return slot0
end

slot5_0.GetShipResource = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = {}
	slot4 = slot1_0.GetPlayerShipTmpDataFromID(slot0)

	if slot1 == nil or slot1 == 0 then
		slot1 = slot4.skin_id
	end

	slot5 = slot1_0.GetPlayerShipSkinDataFromID(slot1)
	slot3[#slot3 + 1] = slot5_0.GetCharacterPath(slot5.prefab)
	slot3[#slot3 + 1] = slot5_0.GetHrzIcon(slot5.painting)
	slot3[#slot3 + 1] = slot5_0.GetQIcon(slot5.painting)

	if table.contains(slot3_0.MIRROR_QICON_SHIP_GROUP, slot5.ship_group) then
		slot3[#slot3 + 1] = slot5_0.GetQIcon(slot5.painting .. slot3_0.MIRROR_QICON_KEY)
	end

	slot3[#slot3 + 1] = slot5_0.GetSquareIcon(slot5.painting)

	if slot2 and slot1_0.GetShipTypeTmp(slot4.type).team_type == TeamType.Main then
		slot3[#slot3 + 1] = slot5_0.GetPaintingPath(slot5.painting)
	end

	return slot3
end

slot5_0.GetPlayerShipResource = function(slot0, slot1)
	local slot2, slot3, slot4, slot10, slot11, slot12, slot13, slot14, slot17, slot18, slot19, slot20, slot24
	slot2 = {}
	slot3 = {}
	slot4 = nil

	for slot8, slot9 in ipairs(slot0) do
		slot10 = slot9.configId

		table.insert(slot3, slot9.skinId)

		slot14 = true

		for slot14, slot15 in pairs(slot5_0.GetShipResource(slot10, slot9.skinId, slot14)) do
			table.insert(slot2, slot15)
		end

		slot11 = slot1_0.GetPlayerShipTmpDataFromID(slot10)

		for slot15, slot16 in ipairs(slot9:getActiveEquipments()) do
			slot17, slot18 = nil
			slot19 = 0

			if not slot16 then
				slot17 = slot11.default_equip_list[slot15]
			else
				slot17 = slot16.configId
				slot19 = slot16.skinId
			end

			if slot17 then
				slot20 = slot1_0.GetWeaponDataFromID(slot17).weapon_id

				if #slot20 > 0 then
					for slot24, slot25 in ipairs(slot20) do
						for slot29, slot30 in pairs(slot5_0.GetWeaponResource(slot25, slot19)) do
							table.insert(slot2, slot30)
						end
					end
				else
					slot24 = slot1

					for slot24, slot25 in pairs(slot5_0.GetEquipResource(slot17, slot19, slot24)) do
						table.insert(slot2, slot25)
					end
				end
			end
		end

		slot12 = {}

		for slot16, slot17 in ipairs(slot11.depth_charge_list) do
			for slot22, slot23 in ipairs(slot1_0.GetWeaponDataFromID(slot17).weapon_id) do
				table.insert(slot12, slot23)
			end
		end

		for slot16, slot17 in ipairs(slot11.fix_equip_list) do
			for slot22, slot23 in ipairs(slot1_0.GetWeaponDataFromID(slot17).weapon_id) do
				table.insert(slot12, slot23)
			end
		end

		for slot16, slot17 in ipairs(slot12) do
			for slot21, slot22 in pairs(slot5_0.GetWeaponResource(slot17)) do
				table.insert(slot2, slot22)
			end
		end

		slot13 = slot9.GetSpWeapon
		slot13 = slot13 and slot9:GetSpWeapon()

		if slot13 then
			for slot17, slot18 in pairs(slot5_0.GetSpWeaponResource(slot13:GetConfigID(), slot1)) do
				table.insert(slot2, slot18)
			end
		end

		slot17 = slot1
		slot18 = slot9.skinId

		for slot17, slot18 in pairs(slot1_0.GetBuffBulletRes(slot10, slot9.skills, slot17, slot18, slot13)) do
			table.insert(slot2, slot18)
		end

		if slot9.buffs then
			slot17 = slot9.skinId

			for slot17, slot18 in pairs(slot1_0.GetBuffListRes(slot9.buffs, slot1, slot17)) do
				table.insert(slot2, slot18)
			end
		end
	end

	return slot2, slot3
end

slot5_0.GetEnemyResource = function(slot0)
	local slot3, slot4, slot5, slot1_1, slot6_1, slot7_1
	slot1_1 = {}
	slot3 = slot0.bossData ~= nil
	slot4 = slot0.buffList or {}
	slot5 = slot0.phase or {}
	slot6_1 = slot1_0.GetMonsterTmpDataFromID(slot0.monsterTemplateID)
	slot1_1[#slot1_1 + 1] = slot5_0.GetCharacterPath(slot6_1.prefab)
	slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot6_1.wave_fx)

	if slot6_1.fog_fx then
		slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot6_1.fog_fx)
	end

	for slot10, slot11 in ipairs(slot6_1.appear_fx) do
		slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot11)
	end

	for slot10, slot11 in ipairs(slot6_1.smoke) do
		for slot16, slot17 in ipairs(slot11[2]) do
			slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot17[1])
		end
	end

	if slot0.deadFX then
		slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot0.deadFX)
	end

	slot7_1 = type(slot6_1.bubble_fx)

	if slot7_1 == "table" then
		slot7_1 = #slot1_1 + 1
		slot1_1[slot7_1] = slot5_0.GetFXPath(slot6_1.bubble_fx[1])
	end

	slot7_1 = function(slot0)
		local slot7, slot8, slot9
		for slot5, slot6 in pairs(slot0_0.Battle.BattleDataFunction.GetBuffTemplate(slot0, 1).effect_list) do
			slot7 = slot6.arg_list.skill_id

			if slot7 then
				slot9 = slot0_0.Battle.BattleDataFunction.GetSkillTemplate(slot7).painting

				if slot9 == 1 then
					slot1_1[#slot1_1 + 1] = slot5_0.GetHrzIcon(slot6_1.icon)
					slot1_1[#slot1_1 + 1] = slot5_0.GetSquareIcon(slot6_1.icon)
				elseif type(slot9) == "string" then
					slot1_1[#slot1_1 + 1] = slot5_0.GetHrzIcon(slot9)
					slot1_1[#slot1_1 + 1] = slot5_0.GetSquareIcon(slot9)
				end
			end

			slot8 = slot6.arg_list.buff_id

			if slot8 then
				slot7_1(slot8)
			end
		end
	end

	for slot11, slot12 in ipairs(slot4) do
		slot7_1(slot12)
	end

	for slot11, slot12 in ipairs(slot5) do
		if slot12.addBuff then
			for slot16, slot17 in ipairs(slot12.addBuff) do
				slot7_1(slot17)
			end
		end
	end

	if slot3 then
		slot1_1[#slot1_1 + 1] = slot5_0.GetSquareIcon(slot6_1.icon)
	end

	return slot1_1
end

slot5_0.GetWeaponResource = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = {}

	if slot0 == -1 then
		return slot3
	end

	slot4 = slot1_0.GetWeaponPropertyDataFromID(slot0)

	if slot4.type == slot2_0.EquipmentType.MAIN_CANNON or slot4.type == slot2_0.EquipmentType.SUB_CANNON or slot4.type == slot2_0.EquipmentType.TORPEDO or slot4.type == slot2_0.EquipmentType.ANTI_AIR or slot4.type == slot2_0.EquipmentType.ANTI_SEA or slot4.type == slot2_0.EquipmentType.POINT_HIT_AND_LOCK or slot4.type == slot2_0.EquipmentType.MANUAL_METEOR or slot4.type == slot2_0.EquipmentType.BOMBER_PRE_CAST_ALERT or slot4.type == slot2_0.EquipmentType.DEPTH_CHARGE or slot4.type == slot2_0.EquipmentType.MANUAL_TORPEDO or slot4.type == slot2_0.EquipmentType.DISPOSABLE_TORPEDO or slot4.type == slot2_0.EquipmentType.MANUAL_AAMISSILE or slot4.type == slot2_0.EquipmentType.BEAM or slot4.type == slot2_0.EquipmentType.SPACE_LASER or slot4.type == slot2_0.EquipmentType.FLEET_RANGE_ANTI_AIR or slot4.type == slot2_0.EquipmentType.MANUAL_MISSILE or slot4.type == slot2_0.EquipmentType.AUTO_MISSILE or slot4.type == slot2_0.EquipmentType.MISSILE then
		for slot8, slot9 in ipairs(slot4.bullet_ID) do
			for slot14, slot15 in ipairs(slot5_0.GetBulletResource(slot9, slot1, slot2)) do
				slot3[#slot3 + 1] = slot15
			end
		end
	elseif slot4.type == slot2_0.EquipmentType.INTERCEPT_AIRCRAFT or slot4.type == slot2_0.EquipmentType.STRIKE_AIRCRAFT then
		slot3 = slot5_0.GetAircraftResource(slot0, nil, slot1, nil, slot2)
	elseif slot4.type == slot2_0.EquipmentType.PREVIEW_ARICRAFT then
		for slot8, slot9 in ipairs(slot4.bullet_ID) do
			slot3 = slot5_0.GetAircraftResource(slot9, nil, slot1, nil, slot2)
		end
	end

	if slot4.type == slot2_0.EquipmentType.FLEET_RANGE_ANTI_AIR then
		for slot9, slot10 in ipairs(slot5_0.GetBulletResource(slot3_0.AntiAirConfig.RangeBulletID, nil, slot2)) do
			slot3[#slot3 + 1] = slot10
		end
	end

	slot5 = nil

	if slot1 and slot1 ~= 0 then
		slot5 = slot0_0.Battle.BattleDataFunction.GetEquipSkinDataFromID(slot1)
	end

	if slot5 and slot5.fire_fx_name ~= "" then
		slot3[#slot3 + 1] = slot5_0.GetFXPath(slot5.fire_fx_name)
	else
		slot3[#slot3 + 1] = slot5_0.GetFXPath(slot4.fire_fx)
	end

	if slot4.precast_param.fx then
		slot3[#slot3 + 1] = slot5_0.GetFXPath(slot4.precast_param.fx)
	end

	if slot5 then
		slot6 = slot5.orbit_combat

		if slot6 ~= "" then
			slot3[#slot3 + 1] = slot5_0.GetOrbitPath(slot6)
		end
	end

	return slot3
end

slot5_0.GetEquipResource = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot12, slot13
	slot3 = {}

	if slot1 ~= 0 then
		slot4 = slot0_0.Battle.BattleDataFunction.GetEquipSkinDataFromID(slot1)
		slot5 = slot4.ship_skin_id

		if slot5 ~= 0 then
			slot3[#slot3 + 1] = slot5_0.GetCharacterPath(slot0_0.Battle.BattleDataFunction.GetPlayerShipSkinDataFromID(slot5).prefab)
		end

		slot6 = slot4.orbit_combat

		if slot6 ~= "" then
			slot3[#slot3 + 1] = slot5_0.GetOrbitPath(slot6)
		end
	end

	slot4 = slot0_0.Battle.BattleDataFunction.GetWeaponDataFromID(slot0)

	for slot9, slot10 in ipairs(slot4.weapon_id) do
		for slot15, slot16 in ipairs(slot5_0.GetWeaponResource(slot10)) do
			slot3[#slot3 + 1] = slot16
		end
	end

	for slot10, slot11 in ipairs(slot4.skill_id) do
		slot12 = slot2 and slot0_0.Battle.BattleDataFunction.SkillTranform(slot2, slot11[1]) or slot11[1]
		slot13 = slot11[2] or 1

		for slot18, slot19 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot12, slot13, {})) do
			slot3[#slot3 + 1] = slot19
		end
	end

	return slot3
end

slot5_0.GetBulletResource = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot3 = {}
	slot2 = slot2 or {}
	slot4 = nil

	if slot1 ~= nil and slot1 ~= 0 then
		slot4 = slot1_0.GetEquipSkinDataFromID(slot1)
	end

	slot5 = slot1_0.GetBulletTmpDataFromID(slot0)
	slot6 = nil

	if slot4 then
		slot6 = slot4.bullet_name

		if slot4.mirror == 1 then
			slot3[#slot3 + 1] = slot5_0.GetBulletPath(slot6 .. slot0_0.Battle.BattleBulletUnit.MIRROR_RES)
		end
	else
		slot6 = slot5.modle_ID
	end

	if slot5.type == slot2_0.BulletType.BEAM or slot5.type == slot2_0.BulletType.SPACE_LASER or slot5.type == slot2_0.BulletType.MISSILE or slot5.type == slot2_0.BulletType.ELECTRIC_ARC then
		slot3[#slot3 + 1] = slot5_0.GetFXPath(slot5.modle_ID)
	else
		slot3[#slot3 + 1] = slot5_0.GetBulletPath(slot6)
	end

	if slot5.extra_param.mirror then
		slot3[#slot3 + 1] = slot5_0.GetBulletPath(slot6 .. slot0_0.Battle.BattleBulletUnit.MIRROR_RES)
	end

	slot7 = nil
	slot3[#slot3 + 1] = slot5_0.GetFXPath((not slot4 or slot4.hit_fx_name == "" or slot4.hit_fx_name) and slot5.hit_fx)
	slot3[#slot3 + 1] = slot5_0.GetFXPath(slot5.miss_fx)
	slot3[#slot3 + 1] = slot5_0.GetFXPath(slot5.alert_fx)

	if slot5.extra_param.area_FX then
		slot3[#slot3 + 1] = slot5_0.GetFXPath(slot5.extra_param.area_FX)
	end

	if slot5.extra_param.shrapnel then
		for slot11, slot12 in ipairs(slot5.extra_param.shrapnel) do
			for slot17, slot18 in ipairs(slot5_0.GetBulletResource(slot12.bullet_ID, nil, slot2)) do
				slot3[#slot3 + 1] = slot18
			end
		end
	end

	for slot11, slot12 in ipairs(slot5.attach_buff) do
		if slot12.effect_id then
			slot3[#slot3 + 1] = slot5_0.GetFXPath(slot12.effect_id)
		end

		if slot12.buff_id then
			for slot17, slot18 in ipairs(slot1_0.GetResFromBuff(slot12.buff_id, 1, slot2)) do
				slot3[#slot3 + 1] = slot18
			end
		end
	end

	slot8 = slot5.extra_param.buff_id

	if slot8 then
		slot9 = slot1_0.GetResFromBuff
		slot10 = slot8
		slot11 = slot5.extra_param.buff_level or 1

		for slot13, slot14 in ipairs(slot9(slot10, slot11, slot2)) do
			slot3[#slot3 + 1] = slot14
		end
	end

	return slot3
end

slot5_0.GetAircraftResource = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot12, slot13, slot14, slot15, slot16
	slot5 = {}
	slot2 = slot2 or 0
	slot6 = slot1_0.GetAircraftTmpDataFromID(slot0)

	if slot2 ~= 0 then
		for slot10, slot11 in ipairs(slot1_0.GetEquipSkinGroupList(slot2)) do
			slot12 = slot1_0.GetEquipSkinDataFromID(slot11)
			slot13, slot14, slot15, slot16 = slot1_0.GetEquipSkin(slot11)

			if slot14 ~= "" then
				slot5[#slot5 + 1] = slot5_0.GetBulletPath(slot14)
			end

			if slot15 ~= "" then
				slot5[#slot5 + 1] = slot5_0.GetBulletPath(slot15)
			end

			if slot16 ~= "" then
				slot5[#slot5 + 1] = slot5_0.GetBulletPath(slot16)
			end

			if slot12.fire_fx_name ~= "" then
				slot5[#slot5 + 1] = slot5_0.GetFXPath(slot12.fire_fx_name)
			end

			if slot12.hit_fx_name ~= "" then
				slot5[#slot5 + 1] = slot5_0.GetFXPath(slot12.hit_fx_name)
			end

			slot5[#slot5 + 1] = slot5_0.GetCharacterGoPath(slot13)
		end
	else
		slot7 = #slot5 + 1
		slot5[slot7] = slot5_0.GetCharacterGoPath(slot6.model_ID)
	end

	if slot3 then
		slot7 = #slot5 + 1
		slot5[slot7] = slot5_0.GetAircraftIconPath(slot6.model_ID)
	end

	slot7 = slot1 or slot6.weapon_ID

	if type(slot7) == "table" then
		for slot11, slot12 in ipairs(slot7) do
			for slot17, slot18 in ipairs(slot5_0.GetWeaponResource(slot12, nil, slot4)) do
				slot5[#slot5 + 1] = slot18
			end
		end
	else
		for slot12, slot13 in ipairs(slot5_0.GetWeaponResource(slot7, nil, slot4)) do
			slot5[#slot5 + 1] = slot13
		end
	end

	return slot5
end

slot5_0.GetCommanderBuffRes = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		for slot11, slot12 in ipairs(slot5_0.GetCommanderResource(slot6)) do
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot5_0.GetCommanderResource = function(slot0)
	local slot1, slot2, slot3
	slot1 = {}
	slot2 = slot0[1]
	slot1[#slot1 + 1] = slot5_0.GetCommanderHrzIconPath(slot2:getPainting())
	slot1[#slot1 + 1] = slot5_0.GetCommanderIconPath(slot2:getPainting())
	slot3 = slot2:getSkills()[1]:getLevel()

	for slot7, slot8 in ipairs(slot0[2]) do
		for slot13, slot14 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot8, slot3, {})) do
			slot1[#slot1 + 1] = slot14
		end
	end

	return slot1
end

slot5_0.GetResFromBuffIDList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		for slot11, slot12 in ipairs(slot1_0.GetResFromBuff(slot6, 1, {})) do
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot5_0.GetResFromBuffList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		for slot11, slot12 in ipairs(slot1_0.GetResFromBuff(slot6.id, slot6.level, {})) do
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot5_0.GetStageResource = function(slot0)
	local slot14, slot15, slot16, slot17, slot23, slot2_1, slot3_1
	slot2_1 = {}
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0_0.Battle.BattleDataFunction.GetDungeonTmpDataByID(slot0).stages) do
		if slot8.stageBuff then
			for slot12, slot13 in ipairs(slot8.stageBuff) do
				for slot18, slot19 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot13.id, slot13.level, {})) do
					slot2_1[#slot2_1 + 1] = slot19
				end
			end
		end

		for slot12, slot13 in ipairs(slot8.waves) do
			if slot13.triggerType == slot0_0.Battle.BattleConst.WaveTriggerType.NORMAL then
				for slot17, slot18 in ipairs(slot13.spawn) do
					for slot23, slot24 in ipairs(slot5_0.GetMonsterRes(slot18)) do
						table.insert(slot2_1, slot24)
					end
				end

				if slot13.reinforcement then
					for slot17, slot18 in ipairs(slot13.reinforcement) do
						for slot23, slot24 in ipairs(slot5_0.GetMonsterRes(slot18)) do
							table.insert(slot2_1, slot24)
						end
					end
				end
			elseif slot13.triggerType == slot0_0.Battle.BattleConst.WaveTriggerType.AID then
				slot14 = slot13.triggerParams.vanguard_unitList
				slot15 = slot13.triggerParams.main_unitList
				slot16 = slot13.triggerParams.sub_unitList

				slot17 = function(slot0)
					for slot5, slot6 in ipairs(slot5_0.GetAidUnitsRes(slot0)) do
						table.insert(slot2_1, slot6)
					end

					for slot5, slot6 in ipairs(slot0) do
						slot3_1[#slot3_1 + 1] = slot6.skinId
					end
				end

				if slot14 then
					slot17(slot14)
				end

				if slot15 then
					slot17(slot15)
				end

				if slot16 then
					slot17(slot16)
				end
			elseif slot13.triggerType == slot0_0.Battle.BattleConst.WaveTriggerType.ENVIRONMENT then
				for slot17, slot18 in ipairs(slot13.spawn) do
					slot5_0.GetEnvironmentRes(slot2_1, slot18)
				end
			elseif slot13.triggerType == slot0_0.Battle.BattleConst.WaveTriggerType.CARD_PUZZLE then
				for slot18, slot19 in ipairs(slot0_0.Battle.BattleDataFunction.GetCardRes(slot13.triggerParams.card_id)) do
					table.insert(slot2_1, slot19)
				end
			end

			if slot13.airFighter ~= nil then
				for slot17, slot18 in pairs(slot13.airFighter) do
					slot23 = true

					for slot23, slot24 in ipairs(slot5_0.GetAircraftResource(slot18.templateID, slot18.weaponID, nil, slot23)) do
						slot2_1[#slot2_1 + 1] = slot24
					end
				end
			end
		end
	end

	return slot2_1, slot3_1
end

slot5_0.GetStageBGM = function(slot0)
	local slot2, slot13
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_0.Battle.BattleDataFunction.GetDungeonTmpDataByID(slot0).stages) do
		for slot11, slot12 in ipairs(slot7.waves) do
			if slot12.triggerType == slot0_0.Battle.BattleConst.WaveTriggerType.BGM then
				slot13 = slot12.triggerParams.bgm

				if slot13 then
					table.insert(slot2, "cue/bgm-" .. slot13 .. ".b")
				end
			end
		end
	end

	return slot2
end

slot5_0.GetEnvironmentRes = function(slot0, slot1)
	local slot9, slot10, slot11
	table.insert(slot0, slot1.prefab and slot5_0.GetFXPath(slot1.prefab))

	for slot7, slot8 in ipairs(slot0_0.Battle.BattleDataFunction.GetEnvironmentBehaviour(slot1.behaviours).behaviour_list) do
		slot9 = slot8.type

		if slot9 == slot0_0.Battle.BattleConst.EnviroumentBehaviour.BUFF then
			for slot14, slot15 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot8.buff_id, 1, {})) do
				slot0[#slot0 + 1] = slot15
			end
		elseif slot9 == slot0_0.Battle.BattleConst.EnviroumentBehaviour.SPAWN then
			slot10 = slot8.content
			slot10 = slot10 and slot8.content.alert and slot8.content.alert.alert_fx

			table.insert(slot0, slot10 and slot5_0.GetFXPath(slot10))

			slot11 = slot8.content
			slot11 = slot11 and slot8.content.child_prefab

			if slot11 then
				slot5_0.GetEnvironmentRes(slot0, slot11)
			end
		elseif slot9 == slot0_0.Battle.BattleConst.EnviroumentBehaviour.PLAY_FX then
			slot0[#slot0 + 1] = slot5_0.GetFXPath(slot8.FX_ID)
		end
	end
end

slot5_0.GetMonsterRes = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot19
	slot1 = {}

	for slot6, slot7 in ipairs(slot5_0.GetEnemyResource(slot0)) do
		slot1[#slot1 + 1] = slot7
	end

	slot3 = slot0_0.Battle.BattleDataFunction.GetMonsterTmpDataFromID(slot0.monsterTemplateID)
	slot4 = Clone(slot3.equipment_list)
	slot5 = slot3.buff_list
	slot6 = Clone(slot0.buffList)
	slot6 = slot6 or {}

	if slot0.phase then
		for slot10, slot11 in ipairs(slot0.phase) do
			if slot11.addWeapon then
				for slot15, slot16 in ipairs(slot11.addWeapon) do
					slot4[#slot4 + 1] = slot16
				end
			end

			if slot11.addRandomWeapon then
				for slot15, slot16 in ipairs(slot11.addRandomWeapon) do
					for slot20, slot21 in ipairs(slot16) do
						slot4[#slot4 + 1] = slot21
					end
				end
			end

			if slot11.addBuff then
				for slot15, slot16 in ipairs(slot11.addBuff) do
					slot6[#slot6 + 1] = slot16
				end
			end
		end
	end

	for slot10, slot11 in ipairs(slot5) do
		for slot16, slot17 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot11.ID, slot11.LV, {})) do
			slot1[#slot1 + 1] = slot17
		end
	end

	for slot10, slot11 in ipairs(slot6) do
		for slot16, slot17 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot11, 1, {})) do
			slot1[#slot1 + 1] = slot17
		end

		for slot17, slot18 in pairs(slot0_0.Battle.BattleDataFunction.GetBuffTemplate(slot11, 1).effect_list) do
			slot19 = slot18.arg_list.skill_id

			if slot19 and slot0_0.Battle.BattleDataFunction.NeedSkillPainting(slot19) then
				slot1[#slot1 + 1] = slot5_0.GetPaintingPath(slot1_0.GetMonsterTmpDataFromID(slot0.monsterTemplateID).icon)

				break
			end
		end
	end

	for slot10, slot11 in ipairs(slot4) do
		for slot16, slot17 in ipairs(slot5_0.GetWeaponResource(slot11)) do
			slot1[#slot1 + 1] = slot17
		end
	end

	return slot1
end

slot5_0.GetEquipSkinPreviewRes = function(slot0)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot1_1, slot2_1
	slot1_1 = {}
	slot2_1 = slot1_0.GetEquipSkinDataFromID(slot0)

	for slot6, slot7 in ipairs(slot2_1.weapon_ids) do
		for slot12, slot13 in ipairs(slot5_0.GetWeaponResource(slot7)) do
			slot1_1[#slot1_1 + 1] = slot13
		end
	end

	slot3 = function(slot0)
		if slot0 ~= "" then
			slot1_1[#slot1_1 + 1] = slot5_0.GetBulletPath(slot0)
		end
	end

	slot4, slot5, slot6, slot7, slot8, slot9 = slot1_0.GetEquipSkin(slot0)

	if _.any(EquipType.AirProtoEquipTypes, function (slot0)
		return table.contains(slot2_1.equip_type, slot0)
	end) then
		slot1_1[#slot1_1 + 1] = slot5_0.GetCharacterGoPath(slot4)
	else
		slot1_1[#slot1_1 + 1] = slot5_0.GetBulletPath(slot4)
	end

	slot3(slot5)
	slot3(slot6)
	slot3(slot7)

	if slot8 and slot8 ~= "" then
		slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot8)
	end

	if slot9 and slot9 ~= "" then
		slot1_1[#slot1_1 + 1] = slot5_0.GetFXPath(slot9)
	end

	return slot1_1
end

slot5_0.GetEquipSkinBulletRes = function(slot0)
	local slot2, slot8, slot9, slot10, slot11, slot12, slot13, slot1_1
	slot1_1 = {}

	slot2 = function(slot0)
		if slot0 ~= "" then
			slot1_1[#slot1_1 + 1] = slot5_0.GetBulletPath(slot0)
		end
	end

	for slot6, slot7 in ipairs(slot1_0.GetEquipSkinGroupList(slot0)) do
		slot8, slot9, slot10, slot11 = slot1_0.GetEquipSkin(slot7)
		slot12 = slot1_0.GetEquipSkinDataFromID(slot7)
		slot13 = false

		for slot17, slot18 in ipairs(slot12.equip_type) do
			if table.contains(EquipType.AircraftSkinType, slot18) then
				slot13 = true
			end
		end

		if slot13 then
			if slot8 ~= "" then
				slot1_1[#slot1_1 + 1] = slot5_0.GetCharacterGoPath(slot8)
			end
		else
			slot2(slot8)

			if slot12.mirror == 1 then
				slot1_1[#slot1_1 + 1] = slot5_0.GetBulletPath(slot8 .. slot0_0.Battle.BattleBulletUnit.MIRROR_RES)
			end
		end

		slot2(slot9)
		slot2(slot10)
		slot2(slot11)
	end

	return slot1_1
end

slot5_0.GetAidUnitsRes = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		slot7 = slot5_0.GetShipResource(slot6.tmpID, nil, true)

		for slot11, slot12 in ipairs(slot6.equipment) do
			if slot12 ~= 0 then
				if slot11 <= Ship.WEAPON_COUNT then
					for slot17, slot18 in ipairs(slot1_0.GetWeaponDataFromID(slot12).weapon_id) do
						for slot23, slot24 in ipairs(slot5_0.GetWeaponResource(slot18)) do
							table.insert(slot7, slot24)
						end
					end
				else
					for slot17, slot18 in ipairs(slot5_0.GetEquipResource(slot12)) do
						table.insert(slot7, slot18)
					end
				end
			end
		end

		for slot11, slot12 in ipairs(slot7) do
			table.insert(slot1, slot12)
		end
	end

	return slot1
end

slot5_0.GetSpWeaponResource = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot4 = slot0_0.Battle.BattleDataFunction.GetSpWeaponDataFromID(slot0).effect_id

	if slot4 ~= 0 then
		if slot1 then
			slot4 = slot0_0.Battle.BattleDataFunction.SkillTranform(slot1, slot4) or slot4
		end

		for slot9, slot10 in ipairs(slot0_0.Battle.BattleDataFunction.GetResFromBuff(slot4, 1, {})) do
			slot2[#slot2 + 1] = slot10
		end
	end

	return slot2
end
