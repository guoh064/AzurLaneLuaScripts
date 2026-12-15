local slot0_0
PermissionHelper = {}
slot0_0 = PermissionHelper

slot0_0.IsAndroid = function()
	return PLATFORM == PLATFORM_ANDROID and not IsUnityEditor
end

slot0_0.IsIOS = function()
	return PLATFORM == PLATFORM_IPHONEPLAYER and not IsUnityEditor
end

slot0_0.Android10SDKLevel = 29
slot0_0.StateGranted = 0

slot0_0.RequestCamera = function(slot0_1, slot1_1)
	local slot2
	if slot0_0.IsAndroid() or slot0_0.IsIOS() then
		slot2 = {
			YSNormalTool.PermissionTool.Camera,
			YSNormalTool.PermissionTool.MIC
		}

		if slot0_0.IsAndroid() and YSNormalTool.OtherTool.GetAndroidBuildVersion() < slot0_0.Android10SDKLevel then
			table.insert(slot2, YSNormalTool.PermissionTool.Photo)
		end

		YSNormalTool.PermissionTool.RequestMultiPermission(slot2, function (slot0, slot1)
			if underscore.all(slot1:ToTable(), function (slot0)
				return slot0 == slot0_0.StateGranted
			end) then
				if slot0_1 then
					slot0_1()
				end
			elseif slot1_1 then
				slot1_1()
			end
		end)
	elseif slot0_1 then
		slot0_1()
	end
end

slot0_0.Request3DDorm = function(slot0_1, slot1_1)
	local slot2
	if slot0_0.IsAndroid() or slot0_0.IsIOS() then
		slot2 = {
			YSNormalTool.PermissionTool.MIC
		}

		if slot0_0.IsAndroid() and YSNormalTool.OtherTool.GetAndroidBuildVersion() < slot0_0.Android10SDKLevel then
			table.insert(slot2, YSNormalTool.PermissionTool.Photo)
		end

		YSNormalTool.PermissionTool.RequestMultiPermission(slot2, function (slot0, slot1)
			if underscore.all(slot1:ToTable(), function (slot0)
				return slot0 == slot0_0.StateGranted
			end) then
				if slot0_1 then
					slot0_1()
				end
			elseif slot1_1 then
				slot1_1()
			end
		end)
	elseif slot0_1 then
		slot0_1()
	end
end
