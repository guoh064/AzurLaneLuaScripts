local slot0_0
slot0_0 = class("BeachPacketLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BeachPacketUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:updateUI()
end

slot0_0.willExit = function(slot0)
end

slot0_0.initData = function(slot0)
	local slot2, slot12
	slot0.activityProxy = getProxy(ActivityProxy)
	slot1 = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER)
	slot0.activityID = slot1.id
	slot0.awardList = {}
	slot0.awardListMap = {}
	slot2 = slot1:getConfig("config_client")

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot8 = slot7[1]
			slot9 = slot7[2][2]
			slot10 = slot7[2][1]
			slot11 = slot7[3]
			slot12 = slot7[4]

			if not slot0.awardListMap[slot12] then
				slot0.awardListMap[slot12] = {}
			end

			slot13 = {
				id = slot9,
				type = slot10,
				count = slot11,
				awardID = slot8
			}

			table.insert(slot0.awardListMap[slot12], slot13)

			slot0.awardList[slot8] = slot13
		end
	end

	slot0:updateActData()
end

slot0_0.findUI = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0_1._tf:Find("Adapt")
	slot0_1.backBtn = slot1:Find("BackBtn")
	slot0_1.homeBtn = slot1:Find("HomeBtn")
	slot0_1.helpBtn = slot1:Find("HelpBtn")
	slot2 = slot0_1._tf:Find("PacketPanel")
	slot0_1.countText = slot2:Find("Count/CountText")
	slot0_1.packetTFList = {}
	slot3 = slot2:Find("ContainerBehide")

	for slot7 = 1, 5 do
		table.insert(slot0_1.packetTFList, slot3:GetChild(slot7 - 1))
	end

	slot4 = slot2:Find("ContainerFront")

	for slot8 = 1, 5 do
		table.insert(slot0_1.packetTFList, slot4:GetChild(slot8 - 1))
	end

	slot5 = slot0_1._tf:Find("AwardPanel")
	slot0_1.awardTpl = slot5:Find("AwardTpl")
	slot0_1.iconTpl = slot0_1.awardTpl:Find("Icon/IconTpl")
	slot0_1.awardTFList = {}

	slot6 = function(slot0, slot1, slot2)
		for slot7, slot8 in ipairs(slot0_1:getAwardListByLevel(slot0)) do
			slot0_1.awardTFList[slot8.awardID] = cloneTplTo(slot1, slot2)
		end
	end

	slot6(1, slot0_1.awardTpl, slot5:Find("Container_1"))
	slot6(2, slot0_1.awardTpl, slot5:Find("Container_2"))
	slot6(3, slot0_1.awardTpl, slot5:Find("Container_3"))
	slot6(4, slot0_1.awardTpl, slot5:Find("Container_4"))

	slot0_1.aniPanel = slot0_1._tf:Find("AniPanel")
	slot0_1.aniTF = slot0_1.aniPanel:Find("Ani")
	slot0_1.aniSC = GetComponent(slot0_1.aniTF, "SpineAnimUI")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.tips_yuandanhuoyue2023.tip
		})
	end, SFX_PANEL)
end

slot0_0.updateActData = function(slot0)
	local slot1, slot4, slot5
	slot1 = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER)
	slot2 = pg.TimeMgr.GetInstance()
	slot4 = slot1.data2
	slot5 = slot2:GetServerTime()
	slot10 = slot4
	slot11 = slot5
	slot0.curCount = math.min(10, slot2:DiffDay(slot10, slot11) + 1) - slot1.data1
	slot0.gotIndexList = {}

	for slot10, slot11 in pairs(slot1.data2_list) do
		if not table.contains(slot0.gotIndexList, slot11) then
			table.insert(slot0.gotIndexList, slot11)
		end
	end

	slot0.gotIDList = {}

	for slot10, slot11 in pairs(slot1.data1_list) do
		if not table.contains(slot0.gotIDList, slot11) then
			table.insert(slot0.gotIDList, slot11)
		end
	end
end

slot0_0.updatePacketTpl = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot6_1
	slot3 = slot2:Find("Normal")
	slot5 = slot2:Find("Selected")
	slot6_1 = slot0_1:isPacketIndexGot(slot1_1)

	setActive(slot2:Find("Got"), slot6_1)
	setActive(slot3, not slot6_1)
	onButton(slot0_1, slot2, function ()
		if not slot6_1 and slot0_1.curCount > 0 then
			pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.activityID,
				arg1 = slot1_1
			})
		end
	end, SFX_PANEL)
end

slot0_0.updatePacketList = function(slot0)
	for slot4, slot5 in ipairs(slot0.packetTFList) do
		slot0:updatePacketTpl(slot4, slot5)
	end
end

slot0_0.updateAwardTpl = function(slot0, slot1, slot2)
	local slot3, slot4, slot5_1, slot6_1
	slot3 = slot0._tf
	slot4 = slot2:Find("Got")
	slot5_1 = slot0.awardList[slot1]

	updateDrop(slot3:Find("Icon/IconTpl(Clone)", slot2), slot5_1)

	slot6_1 = slot0:isAwardGot(slot1)

	setActive(slot4, slot6_1)
	onButton(slot0, slot2, function ()
		local slot0
		if not slot6_1 then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				drop = slot5_1
			})
		end
	end, SFX_PANEL)
end

slot0_0.updateAwardList = function(slot0)
	for slot4, slot5 in ipairs(slot0.awardTFList) do
		slot0:updateAwardTpl(slot4, slot5)
	end
end

slot0_0.updateUI = function(slot0)
	slot0:updatePacketList()
	slot0:updateAwardList()
	setText(slot0.countText, slot0.curCount)
end

slot0_0.playAni = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1.isPlaying = true

	setActive(slot0_1.aniPanel, true)
	slot0_1.aniSC:SetActionCallBack(nil)

	slot2_1 = 0

	slot0_1.aniSC:SetActionCallBack(function (slot0)
		if slot0 == "action" then
			slot2_1 = slot2_1 + 1

			if slot2_1 == 2 then
				slot0_1.aniSC:SetActionCallBack(nil)
				setActive(slot0_1.aniPanel, false)

				slot0_1.isPlaying = false

				if slot1_1 then
					slot1_1()
				end

				slot2_1 = 0
			end
		end
	end)
	slot0_1.aniSC:SetAction("4", 0)
end

slot0_0.isPacketIndexGot = function(slot0, slot1)
	return table.contains(slot0.gotIndexList, slot1)
end

slot0_0.isAwardGot = function(slot0, slot1)
	return table.contains(slot0.gotIDList, slot1)
end

slot0_0.getAwardCountByLevel = function(slot0, slot1)
	return #slot0:getAwardListByLevel(slot1)
end

slot0_0.getAwardListByLevel = function(slot0, slot1)
	return slot0.awardListMap[slot1]
end

slot0_0.onSubmitFinished = function(slot0)
	slot0:updateActData()
	slot0:updateUI()
end

slot0_0.isShowRedPoint = function()
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER)
	slot1 = pg.TimeMgr.GetInstance()
	slot3 = slot0.data2
	slot4 = slot1:GetServerTime()
	slot5 = slot1:DiffDay(slot3, slot4) + 1

	return math.min(10, slot1:DiffDay(slot3, slot4) + 1) - slot0.data1 > 0
end

return slot0_0
