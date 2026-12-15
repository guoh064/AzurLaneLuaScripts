local slot0, slot1_0, slot2_0
slot0 = class("HololiveMedalCollectionView", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "HololiveMedalCollectionUI"
end

slot0.init = function(slot0)
	slot0:InitData()
	slot0:FindUI()
	slot0:AddListener()
end

slot0.didEnter = function(slot0)
	slot0:UpdateView()
end

slot0.InitData = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.actMedal = slot1:getActivityById(ActivityConst.HOLOLIVE_MEDAL_COLLECTION)
	slot0.allIDList = slot0.actMedal:getConfig("config_data")
	slot0.taskGroup = pg.activity_template[ActivityConst.HOLOLIVE_MEDAL_COLLECTION_TASK].config_data
	slot0.activatableIDList = slot0.actMedal.data1_list
	slot0.activeIDList = slot0.actMedal.data2_list
end

slot1_0 = {
	"mio",
	"fubuki",
	"matsuri",
	"sora",
	"shion",
	"aqua",
	"ayame",
	"purer",
	"tnt"
}
slot2_0 = {
	1,
	2,
	3,
	6,
	9,
	8,
	7,
	4,
	5
}

slot0.FindUI = function(slot0)
	local slot4, slot5, slot6
	slot0.bg = slot0._tf:Find("bg")
	slot0.top = slot0._tf:Find("top")
	slot0.backBtn = slot0.top:Find("back")
	slot0.helpBtn = slot0.top:Find("help")
	slot0.progressText = slot0._tf:Find("middle/board/progress")
	slot0.taskScroll = slot0._tf:Find("middle/board/Scroll View")
	slot0.taskScrollBar = slot0._tf:Find("middle/board/Scrollbar")
	slot0.taskListItems = CustomIndexLayer.Clone2Full(slot0.taskScroll:Find("Content"), #slot0.taskGroup)
	slot0.medalListItems = CustomIndexLayer.Clone2Full(slot0._tf:Find("middle/console/grid"), 9)
	slot4 = Image
	slot0.medalImg = slot0._tf:Find("middle/console/slot"):GetComponent(typeof(slot4))
	slot0.medalGet = slot0._tf:Find("middle/console/get")
	slot0.medalGot = slot0._tf:Find("middle/console/got")

	for slot4 = 1, #slot0.taskGroup do
		slot5 = LoadSprite("ui/HololiveMedalCollectionUI_atlas", slot1_0[slot4])
		slot6 = slot0.taskListItems[slot4]:Find("icon"):GetComponent(typeof(Image))
		slot6.sprite = slot5
		slot6.enabled = true
		slot6 = slot0.medalListItems[slot2_0[slot4]]:Find("icon"):GetComponent(typeof(Image))
		slot6.sprite = slot5
		slot6.enabled = true
	end

	slot0.materialGray = LoadAny("ui/HololiveMedalCollectionUI_atlas", "gray.mat")
end

slot0.AddListener = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hololive_dalaozhang.tip
		})
	end, SFX_PANEL)

	slot1_1 = slot0_1._tf
	slot1_1 = slot1_1:Find("middle/board/arrow")

	onScroll(slot0_1, slot0_1.taskScroll, function (slot0)
		setActive(slot1_1, slot0.y > 0.001)
	end)
	onButton(slot0_1, slot0_1.medalGet, function ()
		slot0_1:GetFinal()
	end, SFX_PANEL)
end

slot0.DataSetting = function(slot0)
	local slot1, slot2, slot3
	if #slot0.activatableIDList > 0 then
		slot1 = 1
		slot2 = nil

		while #slot0.activatableIDList >= 1 do
			slot3 = slot0.activatableIDList[slot1]

			if not table.contains(slot0.activeIDList, slot3) then
				slot2 = slot3

				break
			end

			slot1 = slot1 + 1
		end

		if slot2 then
			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot2,
				actId = ActivityConst.HOLOLIVE_MEDAL_COLLECTION
			})

			return true
		end
	end
end

slot0.UpdateView = function(slot0_1)
	local slot1, slot2, slot3, slot8, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18
	slot0_1:InitData()

	if slot0_1:DataSetting() then
		return
	end

	slot1 = #slot0_1.activeIDList == #slot0_1.allIDList and slot0_1.actMedal.data1 ~= 1
	slot2 = slot0_1.actMedal.data1 == 1
	slot3 = 0

	for slot7 = 1, #slot0_1.taskGroup do
		local slot10_1
		slot8 = slot0_1.taskListItems[slot7]
		slot9 = slot0_1.taskGroup[slot7]
		slot10_1 = slot0_1.taskProxy:getTaskVO(slot9)
		slot11 = slot8:Find("btn_go")
		slot12 = slot8:Find("btn_get")
		slot13 = slot8:Find("btn_got")
		slot14 = table.contains(slot0_1.activeIDList, slot0_1.allIDList[slot7])
		slot15 = nil
		slot16 = 0

		if slot10_1 then
			setText(slot8:Find("desc"), string.gsub(string.gsub(slot10_1:getConfig("desc"), "$1", slot10_1:getProgress()), "$2", slot10_1:getConfig("target_num")))

			slot16 = slot10_1:getTaskStatus()
			slot15 = slot16 == 2 and slot0_1.materialGray or nil

			onButton(slot0_1, slot11, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot10_1)
			end, SFX_PANEL)
			onButton(slot0_1, slot12, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot10_1)
			end, SFX_PANEL)
		else
			slot17 = pg.task_data_template[slot9].target_num

			setText(slot8:Find("desc"), string.gsub(string.gsub(pg.task_data_template[slot9].desc, "$1", slot14 and slot17 or 0), "$2", slot17))

			slot16 = slot14 and 2 or 0
			slot15 = slot0_1.materialGray

			onButton(slot0_1, slot11, function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
			end, SFX_PANEL)
		end

		setActive(slot11, slot16 == 0)
		setActive(slot12, slot16 == 1)
		setActive(slot13, slot16 == 2)

		slot8:GetComponent(typeof(Image)).material = slot15
		slot8:Find("icon"):GetComponent(typeof(Image)).material = slot15
		slot18 = slot0_1.medalListItems[slot2_0[slot7]]:Find("icon"):GetComponent(typeof(Image))
		slot18.enabled = slot14
		slot18.material = slot2 and slot0_1.materialGray or nil
		slot3 = slot3 + (slot16 == 2 and 1 or 0)
	end

	setText(slot0_1.progressText, slot3 .. "/9")

	slot0_1.medalImg.material = not slot1 and not slot2 and slot0_1.materialGray

	setActive(slot0_1.medalGet, slot1)
	setActive(slot0_1.medalGot, slot2)
end

slot0.GetFinal = function(slot0)
	if #slot0.activeIDList == #slot0.allIDList and slot0.actMedal.data1 ~= 1 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = ActivityConst.HOLOLIVE_MEDAL_COLLECTION
		})
	end
end

slot0.PlayStory = function(slot0, slot1)
	local slot2
	slot2 = slot0.actMedal:getConfig("config_client").story

	if slot2 then
		pg.NewStoryMgr.GetInstance():Play(slot2, slot1)
	else
		slot1()
	end
end

slot0.IsTip = function()
	local slot2, slot4, slot6, slot13
	slot1 = getProxy(TaskProxy)
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.HOLOLIVE_MEDAL_COLLECTION)

	if slot2 and not slot2:isEnd() then
		slot3 = slot2:getConfig("config_data")
		slot4 = pg.activity_template[ActivityConst.HOLOLIVE_MEDAL_COLLECTION_TASK].config_data
		slot5 = slot2.data1_list
		slot6 = slot2.data2_list

		for slot10, slot11 in ipairs(slot4) do
			slot13 = slot1:getTaskVO(slot4[slot10])

			if slot13 and slot13:getTaskStatus() == 1 then
				return true
			end
		end

		for slot10, slot11 in ipairs(slot5) do
			if not table.contains(slot6, slot11) then
				return true
			end
		end

		if #slot6 == #slot3 and slot2.data1 ~= 1 then
			return true
		end
	end
end

return slot0
