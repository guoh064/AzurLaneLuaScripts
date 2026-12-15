local slot0_0
HXSet = {}
slot0_0 = HXSet
slot0_0.codeModeKey = "hx_code_mode"

if PLATFORM_CODE == PLATFORM_CH then
	slot0_0.codeMode = false
	slot0_0.antiSkinMode = true
else
	slot0_0.codeMode = true
	slot0_0.antiSkinMode = true
end

slot0_0.nameCodeMap = {}
slot0_0.nameEquipCodeMap = {}
slot0_0.nameCodeMap_EN = {
	IJN = "IJN"
}

slot0_0.init = function()
	local slot0, slot1, slot2, slot5, slot6
	for slot3, slot4 in ipairs(pg.name_code.all) do
		slot5 = pg.name_code[slot4]
		slot6 = nil

		if slot5.type == 1 then
			slot6 = slot0_0.nameCodeMap
		elseif slot5.type == 2 then
			slot6 = slot0_0.nameEquipCodeMap
		else
			assert(false)
		end

		slot6[slot5.name] = slot5.code
	end

	if pg.gameset.code_switch.key_value == 1 and PlayerPrefs.HasKey(slot0_0.codeModeKey) then
		slot0_0.codeMode = PlayerPrefs.GetInt(slot0_0.codeModeKey) == 1
	end

	if PLATFORM_CODE == PLATFORM_CH then
		slot0 = nil
		slot0 = (not IsUnityEditor or PathMgr.getAssetBundle("../localization.txt")) and Application.persistentDataPath .. "/localization.txt"

		if PathMgr.FileExists(slot0) then
			slot1 = PathMgr.ReadAllLines(slot0)

			if string.gsub(slot1[0], "%w+%s*=%s*", "") == "true" then
				slot0_0.codeMode = true
			end

			slot2 = "Localization_skin = false"

			if slot1.Length <= 1 then
				System.IO.File.WriteAllLines(slot0, {
					slot1[0],
					slot2
				})
			else
				slot2 = slot1[1]
			end

			if string.gsub(slot2, "[_%w]+%s*=%s*", "") == "true" then
				slot0_0.antiSkinMode = true
			end
		else
			System.IO.File.WriteAllText(slot0, "Localization = false\nLocalization_skin = false")
		end
	end

	slot0_0.update()
end

slot0_0.calcLocalizationUse = function()
	local slot0, slot1, slot2, slot3, slot4, slot5, slot6
	if PLATFORM_CODE == PLATFORM_CH then
		slot0 = "localization_use"

		if PlayerPrefs.HasKey(slot0) then
			PlayerPrefs.DeleteKey(slot0)
		end

		slot1 = pg.TimeMgr.GetInstance()
		slot2 = getProxy(PlayerProxy):getData().id
		slot3 = "localization_time_1_" .. slot2
		slot4 = PlayerPrefs.GetInt(slot3, 0)

		if slot0_0.codeMode and not slot1:IsSameDay(slot4, slot1:GetServerTime()) then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = CC_TYPE_99
			})
			PlayerPrefs.SetInt(slot3, slot1:GetServerTime())
		end

		slot5 = "localization_time_2_" .. slot2
		slot6 = PlayerPrefs.GetInt(slot5, 0)

		if slot0_0.antiSkinMode and not slot1:IsSameDay(slot6, slot1:GetServerTime()) then
			pg.m02:sendNotification(GAME.CHEATER_MARK, {
				reason = CC_TYPE_100
			})
			PlayerPrefs.SetInt(slot5, slot1:GetServerTime())
		end
	end
end

slot0_0.switchCodeMode = function()
	if pg.gameset.code_switch.key_value == 1 or slot0_0.codeMode then
		slot0_0.codeMode = not slot0_0.codeMode

		PlayerPrefs.SetInt(slot0_0.codeModeKey, slot0_0.codeMode and 1 or 0)
		PlayerPrefs.Save()
		slot0_0.update()
		originalPrint("anti hx mode: " .. (slot0_0.codeMode and "on" or "off"))
	end
end

slot0_0.isHXNation = function(slot0)
	slot0_0.nationHX = slot0_0.nationHX or {
		[Nation.US] = true,
		[Nation.JP] = true,
		[Nation.DE] = true,
		[Nation.CN] = true,
		[Nation.ITA] = true,
		[Nation.SN] = true,
		[Nation.MNF] = true,
		[Nation.META] = true
	}

	return slot0_0.nationHX[slot0]
end

slot0_0.update = function()
	local slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	if slot0_0.codeMode then
		slot0_1 = {}

		if not slot0_1 then
			slot0_1 = slot0_0.nameCodeMap
		end
	end

	if slot0_0.codeMode then
		slot1_1 = {}

		if not slot1_1 then
			slot1_1 = slot0_0.nameEquipCodeMap
		end
	end

	if slot0_0.codeMode then
		slot2_1 = {}

		if not slot2_1 then
			slot2_1 = slot0_0.nameCodeMap_EN
		end
	end

	slot3_1 = pg.ship_data_statistics
	pg._ship_data_statistics = slot3_1
	pg.ship_data_statistics = setmetatable({}, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = slot3_1[slot1]

			if slot2 == nil then
				return slot2
			elseif slot2.name == nil then
				slot0[slot1] = slot2

				return slot0[slot1]
			end

			slot0[slot1] = {}

			if slot0_0.isHXNation(slot2.nationality) and slot0_1[slot2.name] then
				slot0[slot1].name = slot0_1[slot2.name]
			end

			if slot2.english_name and #slot2.english_name > 0 then
				slot0[slot1].english_name = slot2.english_name

				for slot6, slot7 in pairs(slot2_1) do
					slot0[slot1].english_name = string.gsub(slot0[slot1].english_name or "", slot6, slot7)
				end
			end

			setmetatable(slot0[slot1], {
				__index = slot2
			})

			return slot0[slot1]
		end
	})
	slot4_1 = pg.fleet_tech_ship_class
	pg.fleet_tech_ship_class = setmetatable({}, {
		__index = function (slot0, slot1)
			local slot2, slot3, slot4
			slot2 = slot4_1[slot1]

			if slot2 == nil then
				return slot2
			elseif slot2.name == nil then
				slot0[slot1] = slot2

				return slot0[slot1]
			end

			slot3, slot4 = string.gsub(slot2.name, "级", "")

			if slot0_0.isHXNation(slot2.nation) and slot0_1[slot3] then
				slot0[slot1] = setmetatable({
					name = slot0_1[slot3] .. (slot4 > 0 and "级" or "")
				}, {
					__index = slot2
				})
			else
				slot0[slot1] = slot2
			end

			return slot0[slot1]
		end
	})
	slot5_1 = pg.enemy_data_statistics
	pg.enemy_data_statistics = setmetatable({}, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = slot5_1[slot1]

			if slot2 == nil then
				return slot2
			elseif slot2.name == nil then
				slot0[slot1] = slot2

				return slot0[slot1]
			end

			if slot0_0.isHXNation(slot2.nationality) and slot0_1[slot2.name] then
				slot0[slot1] = setmetatable({
					name = slot0_1[slot2.name]
				}, {
					__index = slot2
				})
			else
				slot0[slot1] = slot2
			end

			return slot0[slot1]
		end
	})
	slot6_1 = pg.equip_data_statistics
	pg._equip_data_statistics = slot6_1
	pg.equip_data_statistics = setmetatable({}, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = slot6_1[slot1]

			if slot2 == nil then
				return slot2
			elseif slot2.name == nil then
				slot0[slot1] = slot2

				return slot0[slot1]
			end

			if slot1_1[slot2.name] then
				slot0[slot1] = setmetatable({
					name = slot1_1[slot2.name]
				}, {
					__index = slot2
				})
			else
				slot0[slot1] = slot2
			end

			return slot0[slot1]
		end
	})
	slot7_1 = pg.island_unit_character
	pg.island_unit_character = setmetatable({}, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = slot7_1[slot1]

			if slot2 == nil then
				return slot2
			elseif slot2.name == nil then
				slot0[slot1] = slot2

				return slot0[slot1]
			end

			slot0[slot1] = {}

			if slot0_1[slot2.name] then
				slot0[slot1].name = slot0_1[slot2.name]
			end

			setmetatable(slot0[slot1], {
				__index = slot2
			})

			return slot0[slot1]
		end
	})
end

slot0_0.hxLan = function(slot0, slot1_1)
	return string.gsub(slot0 or "", "{namecode:(%d+).-}", function (slot0)
		local slot1, slot2
		slot2 = tonumber(slot0)
		slot1 = pg.name_code[slot2]

		if slot1 then
			if slot0_0.codeMode or slot1_1 then
				slot2 = slot1.name

				if not slot2 then
					slot2 = slot1.code
				end
			end
		end

		return slot2
	end)
end

slot0_0.isHx = function()
	return not slot0_0.codeMode
end

slot0_0.isHxSkin = function()
	return not slot0_0.antiSkinMode
end

slot0_0.isHxPropose = function()
	return not slot0_0.codeMode and PLATFORM_CODE == PLATFORM_CH and LOCK_PROPOSE_SHIP
end

slot0_0.HxPath = function(slot0)
	local slot2
	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		slot2 = slot0 .. "_hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

		return checkABExist(slot2) and slot2 or slot0
	else
		return slot0
	end
end

slot0_0.hxPathList = {
	"live2d",
	"painting",
	"shipYardIcon",
	"paintingface",
	"char",
	"shipmodels",
	"technologycard",
	"shipdesignicon",
	"herohrzicon",
	"skinunlockanim",
	"spinePainting",
	"dorm3dins/",
	"dorm3dbanner/",
	"livingareacover/",
	"dorm3dicon/",
	"dorm3dselect/"
}
slot0_0.folderBundle = {
	"paintingface"
}

slot0_0.needShift = function(slot0)
	for slot4, slot5 in ipairs(slot0_0.hxPathList) do
		if string.find(slot0, slot5) then
			return true
		end
	end

	return false
end

slot0_0.isFolderBundle = function(slot0)
	for slot4, slot5 in ipairs(slot0_0.folderBundle) do
		if string.find(slot0, slot5) then
			return true
		end
	end

	return false
end

slot0_0.autoHxShift = function(slot0, slot1)
	if slot0_0.isHx() then
		if string.find(slot0, "live2d") then
			if checkABExist(slot0 .. slot1 .. "_hx") then
				return slot0, slot1 .. "_hx"
			elseif pg.l2dhx[slot1] then
				return slot0, slot1 .. "_hx"
			end
		end

		if slot0_0.needShift(slot0) and checkABExist(slot0 .. slot1 .. "_hx") then
			return slot0, slot1 .. "_hx"
		end
	end

	return slot0, slot1
end

slot0_0.autoHxShiftPath = function(slot0, slot1, slot2)
	if slot0_0.isHx() then
		if string.find(slot0, "live2d") then
			if slot2 then
				if pg.l2dhx[string.gsub(slot0, "live2d/", "")] then
					return slot0 .. "_hx"
				end
			elseif checkABExist(slot0 .. "_hx") then
				return slot0 .. "_hx"
			elseif pg.l2dhx[string.gsub(slot0, "live2d/", "")] then
				return slot0 .. "_hx"
			end
		end

		if slot0_0.needShift(slot0) and checkABExist(slot0 .. "_hx") then
			if slot0_0.isFolderBundle(slot0) then
				return slot0 .. "_hx", slot1
			elseif slot1 and #slot1 > 0 then
				return slot0 .. "_hx", slot1 .. "_hx"
			else
				return slot0 .. "_hx", slot1
			end
		end
	end

	return slot0, slot1
end

slot0_0.init()
