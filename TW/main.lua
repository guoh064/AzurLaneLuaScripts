local slot0, slot3_0
ys = {}
pg = {}
cs = {}
pg._weak = setmetatable({}, {
	__mode = "k"
})
PLATFORM_CH = 1
PLATFORM_JP = 2
PLATFORM_KR = 3
PLATFORM_US = 4
PLATFORM_CHT = 5
PLATFORM_CODE = PLATFORM_CHT
IsUnityEditor = UnityEngine.Application.isEditor

require("Include")
require("tolua.reflection")
tolua.loadassembly("Assembly-CSharp")
tolua.loadassembly("UnityEngine.UI")
tolua.loadassembly("Live2D.Cubism")
tolua.loadassembly("spine-unity")
math.randomseed(os.time())

CSharpVersion = NetConst.GatewayState

originalPrint("C# Ver... " .. CSharpVersion)

PLATFORM = LuaHelper.GetPlatformInt()
CHANNEL_NAME = LuaHelper.GetSDKChannelName()
SDK_EXIT_CODE = 99

if not IsUnityEditor then
	assert = function()
	end
end

QualitySettings.vSyncCount = 0
QualitySettings.skinWeights = UnityEngine.SkinWeights.Unlimited
tf(GameObject.Find("EventSystem")):GetComponent(typeof(EventSystem)).sendNavigationEvents = false

if IsUnityEditor then
	luaIdeDebugFunc = function()
		breakInfoFun = require("LuaDebugjit")("localhost", 7003)
		time = Timer.New(breakInfoFun, 0.5, -1, 1)

		time:Start()
		print("luaIdeDebugFunc")
	end
end

if (PLATFORM_CODE == PLATFORM_CH and CSharpVersion < 48 or PLATFORM_CODE == PLATFORM_CHT) and PLATFORM == 8 then
	pg.SdkMgr.GetInstance():InitSDK()
end

if PLATFORM_CODE == PLATFORM_CH then
	BilibiliSdkMgr.checkSimulator = false
end

slot0 = pg.TimeMgr.GetInstance()

slot0:Init()

slot0 = pg.TimeMgr.GetInstance()

slot0:_SetServerTime_(VersionMgr.Inst.timestamp, VersionMgr.Inst.monday0oclockTimestamp, VersionMgr.Inst.realStartUpTimeWhenSetServerTime)

slot0 = pg.PushNotificationMgr.GetInstance()

slot0:Init()

OnApplicationPause = function(slot0)
	originalPrint("OnApplicationPause: " .. tostring(slot0))

	if not pg.m02 then
		return
	end

	if slot0 then
		pg.m02:sendNotification(GAME.PAUSE_BATTLE)
		pg.PushNotificationMgr.GetInstance():PushAll()
	else
		pg.SdkMgr.GetInstance():BindCPU()
	end

	pg.SdkMgr.GetInstance():OnAppPauseForSDK(slot0)
	pg.m02:sendNotification(GAME.ON_APPLICATION_PAUSE, slot0)
end

OnApplicationExit = function()
	local slot0, slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot16, slot17
	originalPrint("OnApplicationExit")

	if pg.GameTrackerMgr then
		pg.GameTrackerMgr.GetInstance():Synchronization()
	end

	if pg.FileDownloadMgr.GetInstance():IsRunning() then
		return
	end

	if pg.NewStoryMgr.GetInstance():IsRunning() then
		pg.NewStoryMgr.GetInstance():ForEscPress()

		return
	end

	if pg.NewGuideMgr.GetInstance():IsBusy() then
		return
	end

	if pg.PerformMgr.GetInstance():IsRunning() then
		return
	end

	slot0 = ys.Battle.BattleState.GetInstance()

	if slot0 and slot0:GetState() == slot0.BATTLE_STATE_FIGHT and not slot0:IsPause() then
		pg.m02:sendNotification(GAME.PAUSE_BATTLE)

		return
	end

	slot1 = pg.UIMgr.GetInstance()

	if not slot1._loadPanel or slot1:LoadingRetainCount() ~= 0 then
		return
	end

	slot2 = pg.SceneAnimMgr.GetInstance()
	slot4 = slot2

	if slot2.IsPlaying(slot4) then
		return
	end

	slot3 = pg.MsgboxMgr.GetInstance()
	slot4 = slot3 and slot3:getMsgBoxOb()
	slot5 = pg.NewStoryMgr.GetInstance()

	if slot5 and slot5:IsRunning() then
		if slot4 and slot4.activeSelf then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
			triggerButton(slot3._closeBtn)
		end

		return
	end

	slot6 = pg.m02

	if not slot6 then
		return
	end

	slot7 = slot6:retrieveProxy(ContextProxy.__cname)

	if not slot7 then
		return
	end

	slot8 = slot7:getCurrentContext()

	if not slot8 then
		return
	end

	slot9 = pg.ShareMgr.GetInstance()

	if slot9.go and isActive(slot9.go) then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot9.panel:Find("main/top/btnBack"))

		return
	end

	slot10 = slot6:retrieveMediator(slot8:retriveLastChild().mediator.__cname)

	if not slot10 or not slot10.viewComponent then
		return
	end

	slot11 = slot10.viewComponent
	slot12 = slot11._tf.parent
	slot13 = slot11._tf:GetSiblingIndex()
	slot14 = -1
	slot15 = nil

	if slot4 and slot4.activeSelf then
		slot15 = slot4.transform.parent
		slot14 = slot4.transform:GetSiblingIndex()
	end

	if pg.playerResUI:checkBackPressed() then
		return
	end

	if slot12 == slot15 and slot14 < slot13 then
		slot11:onBackPressed()

		return
	end

	if slot4 and slot4.activeSelf then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot3._closeBtn)

		return
	end

	slot16 = checkExist(pg.NewStyleMsgboxMgr.GetInstance(), {
		"_tf"
	})

	if slot16 and isActive(slot16) then
		pg.NewStyleMsgboxMgr.GetInstance():Hide()

		return
	end

	slot17 = nowWorld()

	if slot17 and slot17.staminaMgr:IsShowing() then
		slot17.staminaMgr:Hide()

		return
	end

	slot11:onBackPressed()
end

OnReceiveMemoryWarning = function()
end

PressBack = function()
	local slot0
	if not IsNil(pg.MsgboxMgr.GetInstance()._go) then
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("confirm_app_exit"),
			onYes = function ()
				Application.Quit()
			end
		})
	end
end

slot3_0 = os.clock()

seriesAsync({
	function (slot0_1)
		require("HybridCLRConst")
		Sandystar.HybridCLRTool.HybridCLRHelper.LoadPatchDLL(Application.streamingAssetsPath .. "/AssetBundles/hybridclr/patch/", HybridCLRConst.PatchDllList)
		Sandystar.HybridCLRTool.HybridCLRHelper.LoadHotfixDLL(Application.persistentDataPath .. "/AssetBundles/hybridclr/hotfix/", HybridCLRConst.HotfixDllList)
		Sandystar.HybridCLRTool.HybridCLRHelper.SetFinishCallback(function ()
			GraphicsInterface = BLHX.Rendering.GraphicsInterface

			GraphicSettingConst.ClearPlayerPrefs()
			GraphicSettingConst.InitDefautQuality()
			slot0_1()
		end)
	end,
	function (slot0)
		parallelAsync({
			function (slot0)
				pg.AutoLoaderMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.LayerWeightMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.UIMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.CriMgr.GetInstance():Init(slot0)
			end
		}, slot0)
	end,
	function (slot0)
		parallelAsync({
			function (slot0)
				pg.FontMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ShaderMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.PoolMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.TipsMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.MsgboxMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.NewStyleMsgboxMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.SystemOpenMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.SystemGuideMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.NewGuideMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ToastMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.WorldToastMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.SecondaryPWDMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ShipFlagMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.NewStoryMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.EasyRedDotMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.UserAgreementMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.BrightnessMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ConfigTablePreloadMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.CameraFixMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.BgmMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.SettingsGroupMgr.GetInstance():Init()

				if SplitPackHelper.Inst:IsSplitPackMode() then
					pg.SplitPackDownloadMgr.GetInstance():Init()
				end

				pg.FileDownloadMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.RepairResMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.NodeCanvasMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.SceneAnimMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.PerformMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ClickEffectMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.CameraRTMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.GameTrackerMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.GMTMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				pg.ChangeSkinMgr.GetInstance():Init(slot0)
			end,
			function (slot0)
				if LOCK_ISLAND_DISPLAY then
					slot0()
				else
					pg.IslandVisitorNotificationMgr.GetInstance():Init(slot0)
				end
			end
		}, slot0)
	end
}, function (slot0)
	local slot1, slot2
	pg.SdkMgr.GetInstance():QueryWithProduct()
	print("loading cost: " .. os.clock() - slot3_0)
	VersionMgr.Inst:DestroyUI()

	slot1 = GameObject.Find("OverlayCamera/Overlay/UIMain/ServerChoosePanel")

	if not IsNil(slot1) then
		Object.Destroy(slot1)
	end

	Screen.sleepTimeout = SleepTimeout.SystemSetting

	pg.UIMgr.GetInstance():displayLoadingBG(true)

	if slot0 then
		pg.UIMgr.GetInstance():Loading(slot0)
		error(slot0)

		return
	end

	slot2 = pg.SdkMgr.GetInstance()

	slot2:BindCPU()

	pg.m02 = pm.Facade.getInstance("m02")
	slot2 = pg.m02

	slot2:registerCommand(GAME.STARTUP, StartupCommand)

	slot2 = pg.m02

	slot2:sendNotification(GAME.STARTUP)

	pg.playerResUI = PlayerResUI.New()
	slot2 = pg.SdkMgr.GetInstance()

	slot2:GoSDkLoginScene()

	slot2 = pg.UIMgr.GetInstance()

	slot2:AddDebugButton("Device Info", function ()
		originalPrint("+++++++++++graphicsDeviceVendorID:" .. SystemInfo.graphicsDeviceVendorID)
		DevicePerformanceUtil.GetDevicePerformanceLevel()
		originalPrint("CPU核心:" .. SystemInfo.processorCount)
		originalPrint("显存:" .. SystemInfo.graphicsMemorySize)
		originalPrint("内存:" .. SystemInfo.systemMemorySize)
		originalPrint("主频:" .. SystemInfo.processorFrequency)
		originalPrint("+++++++++++")
	end)

	if not IsUnityEditor then
		pg.SplitPackDownloadMgr.GetInstance():StartMainDownload()
	end
end)
