slot0 = class("CarWashBaseSystem", import("view.dorm3d.Core.BaseSystem"))

slot0.WrapContext = function(slot0, slot1_1)
	return {
		_raw = slot1_1,
		GetMainCameraTF = function ()
			return slot1_1.mainCameraTF
		end,
		GetMainCamera = function ()
			return slot1_1.mainCamera
		end,
		GetCameraRoot = function ()
			return slot1_1.cameraRoot
		end,
		GetRaycaster = function ()
			return slot1_1.sceneRaycaster
		end,
		GetLadyGO = function ()
			return slot1_1.ladyGO
		end,
		GetExtraProps = function ()
			return slot1_1.extraProps
		end,
		GetGameConfig = function ()
			return slot1_1.contextData.gameConfig
		end,
		GetContextData = function ()
			return slot1_1.contextData
		end,
		GetLoader = function ()
			return slot1_1.dormLoader
		end,
		GetHxHelper = function ()
			return slot1_1.hxHelper
		end,
		GetHolyLightRoot = function ()
			return slot1_1.holyLightRoot
		end
	}
end

slot0.GetMainCameraTF = function(slot0)
	return slot0.context:GetMainCameraTF()
end

slot0.GetMainCamera = function(slot0)
	return slot0.context:GetMainCamera()
end

slot0.GetCameraRoot = function(slot0)
	return slot0.context:GetCameraRoot()
end

slot0.GetRaycaster = function(slot0)
	return slot0.context:GetRaycaster()
end

slot0.GetLadyGO = function(slot0)
	return slot0.context:GetLadyGO()
end

slot0.GetExtraProps = function(slot0)
	return slot0.context:GetExtraProps()
end

slot0.GetGameConfig = function(slot0)
	return slot0.context:GetGameConfig()
end

slot0.GetContextData = function(slot0)
	return slot0.context:GetContextData()
end

slot0.GetLoader = function(slot0)
	return slot0.context:GetLoader()
end

slot0.GetHxHelper = function(slot0)
	return slot0.context:GetHxHelper()
end

slot0.GetHolyLightRoot = function(slot0)
	return slot0.context:GetHolyLightRoot()
end

return slot0
