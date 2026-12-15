local slot6, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0
slot0_0 = class("BackYardThemeTempalteUtil")
slot1_0 = false
slot2_0 = true
slot3_0 = 1920
slot4_0 = 1080
slot0_0.TakeScale = 0.86
slot0_0.HideGos = {}
slot0_0.ScaleGos = {}
slot0_0.loader = {}
slot5_0 = 7
slot0_0.caches = {}

slot6 = function(...)
	if slot1_0 then
		print(...)
	end
end

slot7_0 = function()
	return Application.persistentDataPath .. "/screen_scratch"
end

slot8_0 = function(slot0)
	return Application.persistentDataPath .. "/screen_scratch/" .. slot0 .. ".png"
end

slot9_0 = function(slot0)
	return slot0 .. ".png"
end

slot10_0 = function(slot0)
	if PathMgr.FileExists(slot0) then
		return HashUtil.HashFile(slot0)
	else
		return ""
	end
end

slot11_0 = function(slot0, slot1, slot2_1)
	local slot5
	if not slot0_0.FileExists(slot0) then
		slot2_1()

		return
	end

	slot5 = pg.OSSMgr.GetInstance()

	slot5:GetTexture2D(slot9_0(slot0), slot8_0(slot0), false, slot3_0, slot4_0, function (slot0, slot1)
		if slot0 and slot1 then
			slot2_1(slot1)
		else
			slot2_1()
		end
	end)
end

slot12_0 = function(slot0, slot1_1, slot2_1)
	local slot5, slot3_1
	if not slot2_0 then
		slot2_1()

		return
	end

	slot3_1 = slot8_0(slot0)
	slot5 = pg.OSSMgr.GetInstance()

	slot5:GetTexture2D(slot9_0(slot0), slot3_1, true, slot3_0, slot4_0, function (slot0, slot1)
		if slot0 and slot1 and slot1_1 == slot10_0(slot3_1) then
			slot2_1(slot1)
		else
			slot2_1()
		end
	end)
end

slot13_0 = function(slot0, slot1)
	local slot2
	if not slot2_0 then
		slot1()

		return
	end

	slot2 = slot8_0(slot0)

	pg.OSSMgr.GetInstance():DeleteObject(slot9_0(slot0), slot1)
end

slot14_0 = function(slot0, slot1)
	if not slot2_0 then
		slot1()

		return
	end

	pg.OSSMgr.GetInstance():AsynUpdateLoad(slot9_0(slot0), slot8_0(slot0), slot1)
end

slot0_0.FileExists = function(slot0)
	return PathMgr.FileExists(slot8_0(slot0))
end

slot0_0.TakePreview = function(slot0, slot1)
	slot0_0.TakePhoto(slot0, slot1)
end

slot0_0.TakeIcon = function(slot0, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = 426
	slot3_1 = 320

	slot0_0.TakePhoto(slot0, function (slot0)
		local slot4
		if slot0.width < slot2_1 or slot0.height < slot3_1 then
			slot1_1(slot0)

			return
		end

		slot4 = UnityEngine.Texture2D.New(slot2_1, slot3_1)

		slot4:SetPixels(slot0:GetPixels(slot0.width * 0.5 - slot2_1 * 0.5, slot0.height * 0.5 - slot3_1 * 0.5, slot2_1, slot3_1))
		slot4:Apply()
		slot1_1(slot4)
	end)
end

slot0_0.TakePhoto = function(slot0, slot1)
	BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(slot0, slot1)
end

slot0_0.SavePhoto = function(slot0_1, slot1_1, slot2_1, slot3_1)
	seriesAsync({
		function (slot0)
			ScreenShooter.SaveTextureToLocal(slot8_0(slot0_1 .. "_icon"), slot2_1, true)
			slot0()
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			ScreenShooter.SaveTextureToLocal(slot8_0(slot0_1), slot1_1, true)
			slot0()
		end
	}, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot15_0 = function(slot0_1)
	return _.detect(slot0_0.caches, function (slot0)
		return slot0.name == slot0_1
	end)
end

slot16_0 = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = function(slot0)
		if slot0 then
			slot0_0.CheckCache()
			table.insert(slot0_0.caches, {
				name = slot0_1,
				asset = slot0
			})
		end

		slot2_1(slot0)
	end

	if not slot1 or slot1 == "" then
		slot3(nil)
	elseif slot0_0.FileExists(slot0_1) and slot1 == slot10_0(slot8_0(slot0_1)) then
		slot11_0(slot0_1, slot1, slot3)
	else
		slot12_0(slot0_1, slot1, slot3)
	end
end

slot0_0.GetTexture = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot15_0(slot0)

	if slot3 then
		slot2(slot3.asset)

		return
	end

	slot16_0(slot0, slot1, slot2)
end

slot0_0.GetNonCacheTexture = function(slot0, slot1, slot2)
	if not slot1 or slot1 == "" then
		slot2(nil)
	elseif slot0_0.FileExists(slot0) and slot1 == slot10_0(slot8_0(slot0)) then
		slot11_0(slot0, slot1, slot2)
	else
		slot12_0(slot0, slot1, slot2)
	end
end

slot0_0.UploadTexture = function(slot0, slot1)
	slot14_0(slot0, slot1)
end

slot0_0.DeleteTexture = function(slot0, slot1)
	slot13_0(slot0, slot1)
end

slot0_0.GetMd5 = function(slot0)
	return slot10_0(slot8_0(slot0))
end

slot0_0.GetIconMd5 = function(slot0)
	return slot0_0.GetMd5(slot0 .. "_icon")
end

slot0_0.CheckCache = function()
	if slot5_0 <= #slot0_0.caches then
		slot0_0.ClearCache(1)
		gcAll(false)
	end
end

slot0_0.CheckSaveDirectory = function()
	local slot0
	slot0 = slot7_0()

	if not System.IO.Directory.Exists(slot0) then
		System.IO.Directory.CreateDirectory(slot0)
	end
end

slot0_0.ClearCaches = function(slot0)
	if not slot0_0.caches or #slot0_0.caches == 0 then
		return
	end

	for slot4, slot5 in ipairs(slot0) do
		for slot9 = #slot0_0.caches, 1, -1 do
			if slot0_0.caches[slot9].name == slot5 then
				slot0_0.ClearCache(slot9, destroy)
			end
		end
	end
end

slot0_0.ClearCache = function(slot0, slot1)
	local slot2
	slot2 = table.remove(slot0_0.caches, slot0)

	if slot1 and not IsNil(slot2.asset) then
		Object.Destroy(slot2.asset)
	end
end

slot0_0.ClearAllCacheAsyn = function()
	for slot3, slot4 in pairs(slot0_0.caches) do
		if not IsNil(slot4.asset) then
			Object.Destroy(slot4.asset)
		end
	end

	slot0_0.caches = {}

	gcAll(false)
end

slot0_0.ClearAllCache = function()
	slot0_0.loader = {}

	slot0_0.ClearAllCacheAsyn()
end

return slot0_0
