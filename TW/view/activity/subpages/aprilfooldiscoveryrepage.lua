local slot0_0, slot1_0
slot0_0 = class("AprilFoolDiscoveryRePage", import(".AprilFoolDiscoveryPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.bulin = slot0.bg:Find("bulin")
	slot0.bulinAnim = slot0.bulin:Find("bulin"):GetComponent("SpineAnimUI")

	setText(slot0.bulin:Find("Text"), i18n("super_bulin_tip"))
	setActive(slot0.bulin, false)

	slot0._funcsLink = {}
end

slot0_0.AddFunc = function(slot0, slot1)
	table.insert(slot0._funcsLink, slot1)

	if #slot0._funcsLink > 1 then
		return
	end

	slot0:PlayFuncsLink()
end

slot0_0.PlayFuncsLink = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = false
	slot2_1 = nil

	slot2_1 = function(...)
		local slot0
		if slot1_1 then
			table.remove(slot0_1._funcsLink, 1)
		end

		slot1_1 = true
		slot0 = slot0_1._funcsLink[1]

		if slot0 then
			slot0(slot2_1, ...)
		end
	end

	slot2_1()
end

slot0_0.OnDataSetting = function(slot0_1)
	return slot0_0.super.OnDataSetting(slot0_1) or (function ()
		if slot0_1.activity.data1 == 1 and slot0_1.activity.data3 == 1 then
			slot0_1.activity.data3 = 0

			pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
				cmd = 4,
				actId = slot0_1.activity.id
			})

			return true
		end
	end)()
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = pg.activity_event_picturepuzzle[slot0_1.activity.id]

	assert(slot1, "Can't Find activity_event_picturepuzzle 's ID : " .. slot0_1.activity.id)

	slot0_1.puzzleConfig = slot1
	slot0_1.keyList = Clone(slot1.pickup_picturepuzzle)

	table.insertto(slot0_1.keyList, slot1.drop_picturepuzzle)
	assert(#slot0_1.keyList == #slot0_1.items, string.format("keyList has {0}, but items has 9", #slot0_1.keyList))
	table.sort(slot0_1.keyList)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.bulin_help.tip
		})
	end, SFX_PANEL)

	slot2_1 = slot0_1.activity.id

	onButton(slot0_1, slot0_1.btnBattle, function ()
		if #slot0_1.activity.data2_list < #slot0_1.keyList then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))

			return
		end

		slot0_1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
			warnMsg = "bulin_tip_other3",
			stageId = slot0_1.puzzleConfig.chapter
		}, function ()
			local slot0, slot1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0:getActivityById(slot2_1)

			if slot1.data1 == 1 then
				return
			end

			slot1.data3 = 1

			slot0:updateActivity(slot1)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bulin, function ()
		if slot0_1.activity.data1 >= 1 then
			seriesAsync({
				function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("super_bulin"),
						onYes = slot0
					})
				end,
				function (slot0)
					slot0_1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
						warnMsg = "bulin_tip_other3",
						stageId = slot0_1:GetLinkStage()
					}, function ()
						local slot0, slot1
						slot0 = getProxy(ActivityProxy)
						slot1 = slot0:getActivityById(slot2_1)

						if slot1.data1 == 2 then
							return
						end

						slot1.data3 = 1

						slot0:updateActivity(slot1)
					end)
				end
			})
		end
	end)

	slot3_1 = slot0_1.activity:getConfig("config_client").guideName

	slot0_1:AddFunc(function (slot0)
		pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot3_1, nil, slot0)
	end)
end

slot1_0 = {
	"lock",
	"hint",
	"unlock"
}

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.activity.data1 >= 1
	slot2 = #slot0_1.activity.data2_list == #slot0_1.keyList
	slot3 = slot1 and "activity_bg_aprilfool_final" or "activity_bg_aprilfool_discovery"

	if slot3 ~= slot0_1.bgName then
		setImageSprite(slot0_1.bg, LoadSprite("ui/activityuipage/AprilFoolDiscoveryRePage_atlas", slot3))

		slot0_1.bg:GetComponent(typeof(Image)).enabled = true
		slot0_1.bgName = slot3
	end

	slot4 = slot0_1.activity.data2_list
	slot5 = slot0_1.activity.data3_list

	for slot9_1, slot10 in ipairs(slot0_1.items) do
		local slot11_1, slot12_1
		slot11_1 = slot0_1.keyList[slot9_1]
		slot12_1 = table.contains(slot4, slot11_1) and 3 or table.contains(slot5, slot11_1) and 2 or 1

		onButton(slot0_1, slot10, function ()
			local slot0
			if slot12_1 >= 3 then
				return
			end

			if slot12_1 == 2 then
				slot0_1.selectIndex = slot9_1

				slot0_1:UpdateSelection()

				return
			elseif slot12_1 == 1 then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot0_1.activity.data2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("bulin_tip_other2"))

					return
				end

				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("bulin_tip_other1"),
					onYes = function ()
						pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
							cmd = 3,
							actId = slot0_1.activity.id,
							id = slot11_1
						})

						slot0_1.selectIndex = slot9_1
					end
				})
			end
		end)
		slot0_1._loader:GetImageSprite("UI/ActivityUIPage/AprilFoolDiscoveryRePage_atlas", slot1_0[slot12_1], slot10:Find("state"))
		setActive(slot10:Find("character"), slot12_1 == 3)
	end

	setActive(slot0_1.btnBattle, slot2)
	setActive(slot0_1.btnIncomplete, not slot2)
	slot0_1:UpdateSelection()
	setActive(slot0_1.bulin, slot1)

	if slot0_1.activity.data1 == 1 then
		local slot6_1
		slot6_1 = slot0_1.activity
		slot6_1 = slot6_1:getConfig("config_client").popStory

		slot0_1:AddFunc(function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot6_1, slot0)
		end)
		slot0_1:AddFunc(function (slot0)
			local slot1
			slot1 = getProxy(PlayerProxy):getRawData()

			if PlayerPrefs.GetInt("SuperBurinPopUp_" .. slot1.id, 0) == 0 then
				LoadContextCommand.LoadLayerOnTopContext(Context.New({
					mediator = SuperBulinPopMediator,
					viewComponent = SuperBulinPopView,
					data = {
						stageId = slot0_1:GetLinkStage(),
						actId = slot0_1.activity.id,
						onRemoved = slot0
					}
				}))
				PlayerPrefs.SetInt("SuperBurinPopUp_" .. slot1.id, 1)
			end
		end)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
end

slot0_0.GetLinkStage = function(slot0)
	return slot0.activity:getConfig("config_client").lastChapter
end

return slot0_0
