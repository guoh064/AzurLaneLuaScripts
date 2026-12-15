local slot0_0
slot0_0 = class("IdolPTPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.RefreshTime = 300

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.lableList = slot0.bg:Find("list")
	slot0.lableItems = {}

	for slot4 = 0, slot0.lableList.childCount - 1 do
		table.insert(slot0.lableItems, slot0.lableList:GetChild(slot4))
	end

	slot0.linkBtn = slot0.bg:Find("btn_link")
end

slot0_0.OnDataSetting = function(slot0)
	return slot0_0.super.OnDataSetting(slot0)
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.displayBtn, function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			type = slot0_1.ptData.type,
			dropList = slot0_1.ptData.dropList,
			targets = slot0_1.ptData.targets,
			level = slot0_1.ptData.level,
			count = slot0_1.ptData.count,
			resDrop = slot0_1.ptData:GetRes()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.linkBtn, function ()
		slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
			viewComponent = InstagramLayer,
			mediator = InstagramMediator,
			data = {
				id = ActivityConst.IDOL_INS_ID
			}
		}))
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot8, slot10
	slot0_0.super.OnUpdateFlush(slot0)

	slot1 = slot0.linkAct

	if slot1 and not slot1:isEnd() then
		slot2 = {}
		slot3 = math.floor(#slot1.data1_list / 2)

		for slot7 = 1, slot3 do
			slot8 = slot1.data1_list[2 * slot7 - 1]
			slot2[slot8] = (slot2[slot8] or 0) + (slot1.data1_list[2 * slot7] or 0)
		end

		slot4 = {}

		for slot8, slot9 in pairs(slot2) do
			table.insert(slot4, {
				name = slot8,
				count = slot9
			})
		end

		table.sort(slot4, function (slot0, slot1)
			if slot0.count == slot1.count then
				return slot0.name < slot1.name
			else
				return slot1.count < slot0.count
			end
		end)

		slot5 = math.min(#slot4, #slot0.lableItems)

		for slot9 = 1, slot5 do
			slot10 = slot0.lableItems[slot9]

			setText(slot10:Find("name"), "#" .. tostring(ShipGroup.getDefaultShipNameByGroupID(slot4[slot9].name)) .. "#")
			setText(slot10:Find("Text"), slot0:TransFormat(slot4[slot9].count))
		end

		for slot9 = slot5 + 1, #slot0.lableItems do
			slot10 = slot0.lableItems[slot9]

			setText(slot10:Find("name"), "")
			setText(slot10:Find("Text"), "0")
		end
	end

	slot0:GetWorldRank(slot0.RefreshTime)
end

slot0_0.TransFormat = function(slot0, slot1)
	local slot2, slot3
	slot1 = tonumber(slot1) or 0
	slot2 = math.floor(slot1 / 1000)
	slot3 = slot1 % 10

	if slot2 >= 1 then
		return slot2 .. (slot3 > 0 and "." .. slot3 or "") .. "K"
	else
		return slot1
	end
end

slot0_0.GetWorldRank = function(slot0, slot1)
	local slot2
	if not slot0.linkAct or slot0.linkAct:isEnd() then
		return
	end

	slot2 = slot0.linkAct.id

	if slot1 <= pg.TimeMgr.GetInstance():GetServerTime() - (getProxy(ActivityProxy).requestTime[slot2] or 0) then
		slot0:emit(ActivityMediator.FETCH_INSTARGRAM, {
			activity_id = slot2
		})
	end
end

slot0_0.NeedTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.IDOL_PT_ID)

	if slot0 and not slot0:isEnd() then
		return slot0:readyToAchieve()
	end
end

return slot0_0
