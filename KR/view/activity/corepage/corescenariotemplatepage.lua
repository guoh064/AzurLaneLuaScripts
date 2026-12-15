local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("CoreScenarioTemplatePage", import("view.base.BaseSubView"))
slot1_0 = import("Mgr/Pool/PoolPlural")
slot0_0.LINE_COLOR = {
	"43536c",
	"dbe7ea",
	"db6587"
}
slot0_0.TITLE_COLOR = nil
slot0_0.TITLE_ALPHA = {
	0.5,
	1,
	1
}

slot0_0.getUIName = function(slot0)
	return "AEBCSScenarioPage"
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_1.storyLayer = slot0_1._tf:Find("Story")
	slot0_1.top = slot0_1._tf:Find("TopPage")
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.storyHolder = slot0_1._tf:Find("Story/Nodes")
	slot0_1.storyContainer = slot0_1.storyHolder:Find("Viewport/Content")
	slot0_1.nodes = {}
	slot0_1.progressText = slot0_1._tf:Find("TopPage/Desc/Text")
	slot0_1.storyAward = slot0_1._tf:Find("TopPage/Award")
	slot0_1.storyNodeTpl = slot0_1._tf:Find("Story/NodeTemplate")
	slot0_1.oneLineTpl = slot0_1._tf:Find("Story/OneLine")
	slot0_1.branchHeadTpl = slot0_1._tf:Find("Story/BranchHead")
	slot0_1.branchCenterTpl = slot0_1._tf:Find("Story/BranchCenter")
	slot0_1.branchUpTpl = slot0_1._tf:Find("Story/BranchUp")
	slot0_1.branchDownTpl = slot0_1._tf:Find("Story/BranchDown")
	slot0_1.unionTailTpl = slot0_1._tf:Find("Story/UnionTail")
	slot0_1.unionCenterTpl = slot0_1._tf:Find("Story/UnionCenter")
	slot0_1.unionUpTpl = slot0_1._tf:Find("Story/UnionUp")
	slot0_1.unionDownTpl = slot0_1._tf:Find("Story/UnionDown")
	slot1 = slot0_1._tf
	slot0_1.unreleasedNodeTpl = slot1:Find("Story/UnreleasedNode")

	setActive(slot0_1.storyNodeTpl, false)
	setActive(slot0_1.oneLineTpl, false)
	setActive(slot0_1.branchHeadTpl, false)
	setActive(slot0_1.branchCenterTpl, false)
	setActive(slot0_1.branchUpTpl, false)
	setActive(slot0_1.branchDownTpl, false)
	setActive(slot0_1.unionTailTpl, false)
	setActive(slot0_1.unionCenterTpl, false)
	setActive(slot0_1.unionUpTpl, false)
	setActive(slot0_1.unionDownTpl, false)
	setActive(slot0_1.unreleasedNodeTpl, false)

	slot0_1.pools = {
		[slot0_1.storyNodeTpl] = slot1_0.New(go(slot0_1.storyNodeTpl), 0),
		[slot0_1.oneLineTpl] = slot1_0.New(go(slot0_1.oneLineTpl), 0),
		[slot0_1.branchHeadTpl] = slot1_0.New(go(slot0_1.branchHeadTpl), 0),
		[slot0_1.branchCenterTpl] = slot1_0.New(go(slot0_1.branchCenterTpl), 0),
		[slot0_1.branchUpTpl] = slot1_0.New(go(slot0_1.branchUpTpl), 0),
		[slot0_1.branchDownTpl] = slot1_0.New(go(slot0_1.branchDownTpl), 0),
		[slot0_1.unionTailTpl] = slot1_0.New(go(slot0_1.unionTailTpl), 0),
		[slot0_1.unionCenterTpl] = slot1_0.New(go(slot0_1.unionCenterTpl), 0),
		[slot0_1.unionUpTpl] = slot1_0.New(go(slot0_1.unionUpTpl), 0),
		[slot0_1.unionDownTpl] = slot1_0.New(go(slot0_1.unionDownTpl), 0),
		[slot0_1.unreleasedNodeTpl] = slot1_0.New(go(slot0_1.unreleasedNodeTpl), 0)
	}
	slot0_1.nodeTplWidth = slot0_1.storyNodeTpl.rect.width
	slot0_1.oneLineWidth = slot0_1.oneLineTpl.rect.width
	slot0_1.oneLineHeight = slot0_1.oneLineTpl.rect.height
	slot0_1.branchHeadWidth = slot0_1.branchHeadTpl.rect.width
	slot0_1.branchUpWidth = slot0_1.branchUpTpl.rect.width
	slot0_1.branchUpHeight = slot0_1.branchUpTpl.rect.height
	slot0_1.UnionTailWidth = slot0_1.unionTailTpl.rect.width
	slot0_1.activeItems = {}
	slot0_1.displayChapterIDs = {}
	slot0_1.chapterTFsById = {}
	slot0_1.storyNodeTFsById = {}
	slot0_1.topPage = slot0_1._tf:Find("TopPage")
	slot0_1.backBtn = slot0_1._tf:Find("TopPage/top/btn_back")
	slot0_1.homeBtn = slot0_1._tf:Find("TopPage/top/btn_home")

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1.event:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("TopPage/Desc/Desc"), i18n("series_enemy_storyreward"))

	slot0_1.mapGroup = {}
	slot0_1.currentBG = nil
	slot0_1.loader = AutoLoader.New()
end

slot0_0.SetCoreStoryPage = function(slot0, slot1)
	slot0.coreStoryPage = slot1
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0:BuildStoryTree()
end

slot0_0.BuildStoryTree = function(slot0_1)
	local slot1
	slot1 = slot0_1.activity
	slot0_1.spStoryIDs = slot1:getConfig("config_client").storys
	slot0_1.spStoryNodes = {}

	_.each(slot0_1.spStoryIDs, function (slot0)
		table.insert(slot0_1.spStoryNodes, ActivitySpStoryNode.New({
			configId = slot0
		}))
	end)

	slot0_1.nodeChildDict = {}
	slot0_1.nodeRootList = {}

	_.each(slot0_1.spStoryNodes, function (slot0_2)
		local slot1
		slot1 = slot0_2:GetPreNodes()

		if #slot1 == 0 then
			table.insert(slot0_1.nodeRootList, slot0_2)
		else
			_.each(slot1, function (slot0)
				slot0_1.nodeChildDict[slot0] = slot0_1.nodeChildDict[slot0] or {}

				table.insert(slot0_1.nodeChildDict[slot0], slot0_2)
			end)
		end
	end)
end

slot0_0.IsShowRed = function(slot0, slot1)
	slot0:SetActivity(slot1)
	slot0:UpdateStoryNodeStatus()

	slot2 = false

	for slot6 = 1, #slot0.spStoryNodes do
		slot0:checkRequireBlock(slot0.spStoryNodes[slot6])

		if slot0.spStoryUnlockNode then
			slot2 = true

			break
		end
	end

	slot0.spStoryUnlockNode = nil
	slot0.spStoryUnreleasedNode = nil

	return slot2
end

slot0_0.UpdateView = function(slot0, slot1)
	slot0:UpdateStoryNodeStatus()
	slot0:UpdateStory(slot1)
	slot0:Move2UnlockStory()
	slot0:SwitchStoryMapAndBGM()
	setActive(slot0.storyLayer, true)
	slot0:TrySubmitTask()
end

slot0_0.RecyclePools = function(slot0)
	local slot5
	for slot4 = #slot0.activeItems, 1, -1 do
		slot5 = slot0.activeItems[slot4]
		slot6 = slot0.pools[slot5.template]

		if slot5.template == slot0.oneLineTpl then
			setSizeDelta(slot5.active, {
				x = slot0.oneLineWidth,
				y = slot0.oneLineHeight
			})
		end

		slot6:Enqueue(slot5.active)
	end

	table.clean(slot0.activeItems)

	slot0.storyNodeTFsById = {}
end

slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0_0.UpdateStoryNodeStatus = function(slot0)
	local slot1, slot2, slot3, slot6, slot13, slot15, slot16, slot17, slot4_1, slot5_1
	slot1 = 0
	slot2 = 0
	slot3 = pg.NewStoryMgr.GetInstance()
	slot4_1 = getProxy(TaskProxy)
	slot5_1 = {}

	table.Foreach(slot0.spStoryIDs, function (slot0, slot1)
		slot5_1[slot1] = {}
	end)

	slot6 = slot0.spStoryNodes

	for slot10 = 1, #slot6 do
		local slot11_1, slot12_1, slot14_1
		slot11_1 = slot6[slot10]
		slot12_1 = slot11_1:GetConfigID()
		slot13 = slot11_1:GetPreEvent()
		slot14_1 = true
		slot15 = slot2_0
		slot16 = slot11_1:GetStoryName()
		slot17 = false

		if slot16 and slot16 ~= "" then
			slot1 = slot1 + (slot3:IsPlayed(slot16) and 1 or 0)
			slot2 = slot2 + 1
		end

		if not slot17 then
			local slot18_1
			slot18_1 = {}

			_.each(slot11_1:GetUnlockConditions(), function (slot0)
				local slot1, slot2, slot3, slot4, slot5
				slot1 = true

				if slot0[1] == ActivitySpStoryNode.CONDITION.TIME then
					slot1 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0[2]) <= pg.TimeMgr.GetInstance():GetServerTime()
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.PASSCHAPTER then
					slot1 = _.all(slot0[2], function (slot0)
						return getProxy(ChapterProxy):getChapterById(slot0, true):isClear()
					end)
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.PT then
					slot2 = slot0[2][1]
					slot3 = slot0[2][2]
					slot4 = slot0[2][3]
					slot5 = 0

					if slot2 == DROP_TYPE_RESOURCE then
						slot5 = getProxy(PlayerProxy):getRawData():getResource(slot0[2][2])
					elseif slot2 == DROP_TYPE_ITEM then
						slot5 = getProxy(BagProxy):getItemCountById(slot3)
					end

					slot1 = slot4 <= slot5
					slot5_1[slot12_1].reuqire = slot4
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.PRE_PASSED then
					slot1 = slot5_1[slot11_1:GetPreEvent()].status == slot4_0
				elseif slot0[1] == ActivitySpStoryNode.CONDITION.TASK_FINISHED then
					slot2 = slot4_1:getFinishTaskById(slot0[2]) ~= nil
					slot1 = slot2
					slot5_1[slot12_1].hasTaskCondition = true
					slot5_1[slot12_1].taskConditionFinished = slot2

					if not slot2 and slot0[3] and slot0[3] ~= "" then
						slot5_1[slot12_1].taskConditionTextKey = slot0[3]
					end
				end

				table.insert(slot18_1, slot1)

				slot2 = slot14_1
				slot14_1 = slot2 and slot1
			end)

			slot5_1[slot12_1].conditionFinishedList = slot18_1
		end

		if slot17 then
			slot15 = slot4_0
		elseif slot14_1 then
			slot15 = slot3_0
		end

		slot5_1[slot12_1].status = slot15
	end

	slot0.storyNodeStatus = slot5_1
	slot0.storyReadMax = slot2
	slot0.storyReadCount = slot1
end

slot0_0.checkRequireBlock = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetConfigID()
	slot3 = slot0.storyNodeStatus[slot2]

	if slot3.reuqire and slot3.status ~= slot4_0 and slot1:GetCleanAnimator() then
		if slot3.status == slot2_0 then
			slot0.spStoryUnreleasedNode = slot1

			return false
		elseif slot3.status == slot3_0 and PlayerPrefs.GetInt("player_" .. getProxy(PlayerProxy):getRawData().id .. "_activity_spStoryNodeID_" .. slot2 .. "_unlock", 0) == 0 then
			slot0.spStoryUnlockNode = slot1

			return false
		end
	end

	return true
end

slot0_0.UpdateStory = function(slot0_1, slot1_1)
	local slot3, slot4, slot16, slot17, slot18, slot19, slot20, slot22, slot23, slot25, slot26, slot27, slot28, slot29, slot30, slot31, slot32, slot33, slot34, slot35, slot2_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1
	slot0_1:RecyclePools()

	slot2_1 = slot0_1.LINE_COLOR
	slot3 = 0
	slot4 = 150
	slot5_1 = 150
	slot6_1 = slot0_1.nodeTplWidth
	slot7_1 = slot0_1.oneLineWidth
	slot8_1 = slot0_1.branchHeadWidth
	slot9_1 = slot0_1.branchUpWidth
	slot10_1 = slot0_1.branchUpHeight
	slot11_1 = slot0_1.UnionTailWidth
	slot12_1 = slot0_1.NODE_SPACING
	slot12_1 = slot12_1 or 95
	slot13_1 = slot0_1.TAIL_SPACING
	slot13_1 = slot13_1 or 82
	slot14_1 = 20
	slot15_1 = 0
	slot16 = pg.NewStoryMgr.GetInstance()

	for slot20, slot21 in ipairs(slot0_1.nodeRootList) do
		local slot22_1
		slot22_1 = {
			{
				node = slot21,
				nodePos = Vector2.New(slot4, (slot20 - 1) * 400)
			}
		}

		slot23 = function()
			local slot1, slot6, slot7, slot8, slot10, slot0_2, slot3_2, slot5_2
			slot0_2 = table.remove(slot22_1, 1)
			slot1 = slot0_2.node

			if not slot0_1:checkRequireBlock(slot1) then
				slot15_1 = slot0_2.nodePos.x + slot5_1

				return false
			end

			slot3_2 = slot1:GetConfigID();

			(function ()
				local slot0
				slot0 = slot0_1:DequeItem(slot0_1.storyNodeTpl, slot1_1)
				slot0.name = slot3_2

				setAnchoredPosition(slot0, slot0_2.nodePos)

				slot0_1.storyNodeTFsById[slot3_2] = {
					nodeTF = tf(slot0)
				}
			end)()

			slot5_2 = slot0_1.nodeChildDict[slot3_2]
			slot5_2 = slot5_2 or {}

			if #slot5_2 == 0 then
				slot15_1 = slot0_2.nodePos.x + slot6_1 + slot5_1
			elseif #slot5_2 == 1 then
				local slot9_2
				slot6 = slot5_2[1]
				slot7 = slot6:GetConfigID()
				slot8 = slot0_1
				slot8 = slot8:DequeItem(slot0_1.oneLineTpl, slot1_1)
				slot8.name = string.format("Line%s_%s", slot3_2, slot7)

				setAnchoredPosition(slot8, slot0_2.nodePos + Vector2.New(slot6_1 + slot14_1, 0))

				nextPos = tf(slot8).anchoredPosition + Vector2.New(slot7_1 + slot12_1, 0)
				slot9_2 = slot0_1.storyNodeStatus[slot7].status
				slot10 = tf(slot8)

				eachChild(slot10:Find("mask/Lines"), function (slot0)
					setImageColor(slot0, Color.NewHex(slot2_1[slot9_2]))
				end)
				table.insert(slot22_1, {
					node = slot6,
					nodePos = nextPos
				})
			elseif #slot5_2 > 1 then
				local slot6_2, slot7_2, slot8_2, slot9_2_1, slot10_2, slot12_2
				slot6_2 = {}
				slot7_2 = nil

				table.Ipairs(slot5_2, function (slot0, slot1)
					local slot4, slot2_3, slot3_3
					slot2_3 = 0
					slot3_3 = slot1

					slot4 = function()
						local slot0, slot1
						slot2_3 = slot2_3 + 1
						slot0 = slot0_1.nodeChildDict[slot3_3:GetConfigID()]

						assert(#slot0 <= 1)

						slot1 = slot0[1]

						if slot1 and #slot1:GetPreNodes() == 1 then
							slot3_3 = slot1

							return true
						else
							slot7_2 = slot1
						end
					end

					while slot4() do
					end

					slot6_2[slot0] = slot2_3
				end)

				slot8_2 = _.max(slot6_2)
				slot9_2_1 = slot8_2 * (slot6_1 + slot12_1 + slot14_1) + (slot8_2 - 1) * slot7_1
				slot10_2 = slot0_2.nodePos + Vector2.New(slot6_1 + slot14_1, 0);

				(function ()
					local slot0, slot2, slot1_3
					slot0 = slot0_1
					slot0 = slot0:DequeItem(slot0_1.branchHeadTpl, slot1_1)

					setAnchoredPosition(slot0, slot10_2)

					slot10_2 = slot10_2 + Vector2.New(slot8_1, 0)
					slot2 = slot5_2[1]
					slot1_3 = slot0_1.storyNodeStatus[slot2:GetConfigID()].status
					slot2 = tf(slot0)

					eachChild(slot2:Find("mask/Lines"), function (slot0)
						setImageColor(slot0, Color.NewHex(slot2_1[slot1_3]))
					end)
				end)()

				slot12_2 = nil

				table.Ipairs(slot5_2, function (slot0_3, slot1)
					local slot7, slot10, slot11, slot13, slot15, slot2_3, slot3_3, slot4_3, slot8_3, slot9_3
					slot2_3 = slot7_1

					if slot6_2[slot0_3] < slot8_2 then
						slot3_3 = slot6_2[slot0_3]
						slot2_3 = (slot9_2_1 - slot3_3 * (slot6_1 + slot12_1 + slot14_1)) / (slot3_3 + 1)
					end

					slot3_3 = slot1:GetConfigID()
					slot4_3 = slot10_2;

					(function ()
						local slot0, slot1_4
						slot0 = nil

						if slot0_3 == 1 then
							slot0 = slot0_1:DequeItem(slot0_1.branchUpTpl, slot1_1)

							setAnchoredPosition(slot0, slot4_3)

							slot4_3 = slot4_3 + Vector2.New(slot9_1, slot10_1)

							if slot6_2[slot0_3] < slot8_2 then
								setSizeDelta(slot0, {
									x = slot9_1 + slot2_3,
									y = slot10_1
								})

								slot1_4 = tf(slot0):Find("Line_1").sizeDelta
								slot1_4.x = slot1_4.x + slot2_3

								setSizeDelta(tf(slot0):Find("Line_1"), slot1_4)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						elseif slot0_3 == 3 or slot0_3 == 2 and #slot5_2 == 2 then
							slot0 = slot0_1:DequeItem(slot0_1.branchDownTpl, slot1_1)

							setAnchoredPosition(slot0, slot4_3)

							slot4_3 = slot4_3 + Vector2.New(slot9_1, -slot10_1)

							if slot6_2[slot0_3] < slot8_2 then
								setSizeDelta(slot0, {
									x = slot9_1 + slot2_3,
									y = slot10_1
								})

								slot1_4 = tf(slot0):Find("Line_1").sizeDelta
								slot1_4.x = slot1_4.x + slot2_3

								setSizeDelta(tf(slot0):Find("Line_1"), slot1_4)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						else
							slot0 = slot0_1:DequeItem(slot0_1.branchCenterTpl, slot1_1)

							setAnchoredPosition(slot0, slot4_3)

							slot4_3 = slot4_3 + Vector2.New(slot9_1, 0)

							if slot6_2[slot0_3] < slot8_2 then
								slot1_4 = tf(slot0).sizeDelta
								slot1_4.x = slot1_4.x + slot2_3

								setSizeDelta(slot0, slot1_4)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						end

						slot0.name = string.format("Branch%s_%s", slot3_2, slot3_3)
						slot1_4 = slot0_1.storyNodeStatus[slot3_3].status

						eachChild(tf(slot0):Find("mask/Lines"), function (slot0)
							setImageColor(slot0, Color.NewHex(slot2_1[slot1_4]))
						end)
					end)()

					slot4_3 = slot4_3 + Vector2.New(slot12_1, 0)

					if not slot0_1:checkRequireBlock(slot1) then
						slot15_1 = slot4_3.x
						slot12_2 = true

						return
					end

					slot7 = slot0_1
					slot7 = slot7:DequeItem(slot0_1.storyNodeTpl, slot1_1)
					slot7.name = slot3_3

					setAnchoredPosition(slot7, slot4_3)

					slot0_1.storyNodeTFsById[slot3_3] = {
						nodeTF = tf(slot7)
					}
					slot4_3 = slot4_3 + Vector2.New(slot6_1 + slot14_1, 0)
					slot8_3 = slot0_1.nodeChildDict[slot3_3][1]
					slot9_3 = slot1

					slot10 = function()
						local slot0, slot3, slot4, slot6, slot1_4
						if not slot8_3 or slot8_3 == slot7_2 then
							return
						end

						slot0 = slot0_1:DequeItem(slot0_1.oneLineTpl, slot1_1)
						slot3 = slot9_3
						slot0.name = string.format("Line%s_%s", slot3:GetConfigID(), slot8_3:GetConfigID())

						setAnchoredPosition(slot0, slot4_3)

						slot4_3 = slot4_3 + Vector2.New(slot2_3 + slot12_1, 0)

						setSizeDelta(slot0, {
							x = slot2_3,
							y = slot0_1.oneLineHeight
						})

						slot1_4 = slot0_1.storyNodeStatus[slot8_3:GetConfigID()].status

						eachChild(tf(slot0):Find("mask/Lines"), function (slot0)
							setImageColor(slot0, Color.NewHex(slot2_1[slot1_4]))
						end)

						if not slot0_1:checkRequireBlock(slot8_3) then
							slot15_1 = slot4_3.x
							slot12_2 = true

							return
						end

						slot4 = slot0_1:DequeItem(slot0_1.storyNodeTpl, slot1_1)
						slot4.name = slot8_3:GetConfigID()

						setAnchoredPosition(slot4, slot4_3)

						slot6 = slot8_3:GetConfigID()
						slot0_1.storyNodeTFsById[slot6] = {
							nodeTF = tf(slot4)
						}
						slot4_3 = slot4_3 + Vector2.New(slot6_1 + slot14_1, 0)
						slot9_3 = slot8_3
						slot8_3 = slot0_1.nodeChildDict[slot8_3:GetConfigID()][1]

						return true
					end

					while slot10() do
					end

					if slot7_2 then
						local slot12_3
						slot11 = nil

						if slot0_3 == 1 then
							slot11 = slot0_1:DequeItem(slot0_1.unionUpTpl, slot1_1)

							setAnchoredPosition(slot11, slot4_3)

							if slot6_2[slot0_3] < slot8_2 then
								setSizeDelta(slot11, {
									x = slot9_1 + slot2_3,
									y = slot10_1
								})

								slot12_3 = tf(slot11):Find("Line_1").sizeDelta
								slot12_3.x = slot12_3.x + slot2_3

								setSizeDelta(tf(slot11):Find("Line_1"), slot12_3)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						elseif slot0_3 == 3 or slot0_3 == 2 and #slot5_2 == 2 then
							slot11 = slot0_1:DequeItem(slot0_1.unionDownTpl, slot1_1)

							setAnchoredPosition(slot11, slot4_3)

							if slot6_2[slot0_3] < slot8_2 then
								setSizeDelta(slot11, {
									x = slot9_1 + slot2_3,
									y = slot10_1
								})

								slot12_3 = tf(slot11):Find("Line_1").sizeDelta
								slot12_3.x = slot12_3.x + slot2_3

								setSizeDelta(tf(slot11):Find("Line_1"), slot12_3)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						else
							slot11 = slot0_1:DequeItem(slot0_1.unionCenterTpl, slot1_1)

							setAnchoredPosition(slot11, slot4_3)

							if slot6_2[slot0_3] < slot8_2 then
								slot12_3 = tf(slot11).sizeDelta
								slot12_3.x = slot12_3.x + slot2_3

								setSizeDelta(slot11, slot12_3)

								slot4_3 = slot4_3 + Vector2.New(slot2_3, 0)
							end
						end

						slot15 = slot7_2
						slot11.name = string.format("Union%s_%s", slot9_3:GetConfigID(), slot15:GetConfigID())
						slot13 = slot7_2
						slot12_3 = slot0_1.storyNodeStatus[slot13:GetConfigID()].status
						slot13 = tf(slot11)

						eachChild(slot13:Find("mask/Lines"), function (slot0)
							setImageColor(slot0, Color.NewHex(slot2_1[slot12_3]))
						end)
					end
				end)

				if slot12_2 then
					return false
				end

				slot10_2 = slot10_2 + Vector2.New(slot9_2_1 + slot9_1, 0)

				if slot7_2 then
					(function ()
						local slot0, slot2, slot1_3
						slot10_2 = slot10_2 + Vector2.New(slot9_1, 0)
						slot0 = slot0_1
						slot0 = slot0:DequeItem(slot0_1.unionTailTpl, slot1_1)

						setAnchoredPosition(slot0, slot10_2)

						slot10_2 = slot10_2 + Vector2.New(slot11_1 + slot13_1, 0)
						slot2 = slot7_2
						slot1_3 = slot0_1.storyNodeStatus[slot2:GetConfigID()].status
						slot2 = tf(slot0)

						eachChild(slot2:Find("mask/Lines"), function (slot0)
							setImageColor(slot0, Color.NewHex(slot2_1[slot1_3]))
						end)
					end)()
					table.insert(slot22_1, {
						node = slot7_2,
						nodePos = slot10_2
					})
				else
					slot15_1 = slot10_2 + slot5_1
				end
			end

			return next(slot22_1)
		end

		while slot23() do
		end

		slot3 = math.max(slot3, slot15_1)
	end

	setSizeDelta(slot0_1.storyContainer, {
		x = slot3
	})

	if slot0_1.spStoryUnreleasedNode or slot0_1.spStoryUnlockNode then
		local slot17_1
		slot17_1 = tf(slot0_1:DequeItem(slot0_1.unreleasedNodeTpl), slot1_1)

		setAnchoredPosition(slot17_1, {
			y = 0,
			x = slot15_1
		})

		slot18 = nil

		if slot0_1.spStoryUnreleasedNode then
			setText(slot17_1:Find("text"), i18n("scenario_unlock_pt_require", slot0_1.storyNodeStatus[slot0_1.spStoryUnreleasedNode:GetConfigID()].reuqire))

			slot18 = slot0_1.spStoryUnreleasedNode:GetCleanAnimator()
		elseif slot0_1.spStoryUnlockNode then
			local slot19_1
			setText(slot17_1:Find("text"), i18n("scenario_unlock"))

			slot19_1 = slot0_1.spStoryUnlockNode:GetConfigID()

			onButton(slot0_1, slot17_1:Find("btn_unlock"), function ()
				PlayerPrefs.SetInt("player_" .. getProxy(PlayerProxy):getRawData().id .. "_activity_spStoryNodeID_" .. slot19_1 .. "_unlock", 1)
				slot0_1:UpdateView(true)
				slot0_1:Move2UnlockStory()
			end)

			slot18 = slot0_1.spStoryUnlockNode:GetCleanAnimator()
		end

		slot19 = ResourceMgr.Inst

		slot19:getAssetAsync("ui/" .. slot18, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1
			slot1 = Instantiate(slot0)
			tf(slot1).localPosition = Vector3.New(-525, 0, 0)

			setParent(slot1, slot17_1)
			WorldConst.ArrayEffectOrder(slot17_1, 200)
		end), true, true)
	end

	slot0_1.spStoryUnreleasedNode = nil
	slot0_1.spStoryUnlockNode = nil
	slot17 = slot0_1.spStoryNodes

	for slot21_1 = 1, #slot17 do
		local slot22_1_1
		slot22_1_1 = slot17[slot21_1]
		slot23 = slot22_1_1:GetConfigID()

		if slot0_1.storyNodeTFsById[slot23] then
			local slot24_1
			slot24_1 = slot0_1.storyNodeStatus[slot23].status
			slot25 = slot0_1.storyNodeTFsById[slot23].nodeTF
			slot26 = slot25:Find("info/bk/title_form/title")
			slot27 = slot0_1.TITLE_COLOR
			slot28 = slot0_1.TITLE_ALPHA
			slot28 = slot28 or {
				0.5,
				1,
				1
			}

			if slot27 and slot27[slot24_1] then
				setTextColor(slot26, Color.NewHex(slot27[slot24_1]))
			end

			if slot24_1 == slot2_0 then
				slot29 = slot22_1_1:GetUnlockDesc()
				slot30 = ""

				if type(slot29) == "table" then
					slot31 = slot0_1.storyNodeStatus[slot23].conditionFinishedList or {}
					slot30 = slot29[1] or ""

					for slot35, slot36 in ipairs(slot29) do
						if not slot31[slot35] then
							slot30 = slot36 or ""

							break
						end
					end
				else
					slot30 = slot29 or ""
				end

				slot0_1:RefreshUnlockDesc(slot25, HXSet.hxLan(slot22_1_1:GetDisplayName()), HXSet.hxLan(slot30))
				setTextAlpha(slot26, slot28[slot24_1] or 0.5)
			else
				slot0_1:RefreshNodeTitle(slot25, HXSet.hxLan(slot22_1_1:GetDisplayName()))
				setTextAlpha(slot26, slot28[slot24_1] or 1)
			end

			slot29 = slot22_1_1:GetType()

			setActive(slot25:Find("circle/lock"), slot24_1 == slot2_0)

			if slot24_1 == slot2_0 then
				setActive(slot25:Find("circle/Story"), false)
				setActive(slot25:Find("circle/Battle"), false)
				setText(slot25:Find(""))
			elseif slot29 == ActivitySpStoryNode.NODE_TYPE.STORY then
				setActive(slot25:Find("circle/Story"), slot29 == ActivitySpStoryNode.NODE_TYPE.STORY)
				setActive(slot25:Find("circle/Battle"), slot29 == ActivitySpStoryNode.NODE_TYPE.BATTLE)
				setActive(slot25:Find("circle/Story/Done"), slot24_1 == slot4_0)
			elseif slot29 == ActivitySpStoryNode.NODE_TYPE.BATTLE then
				setActive(slot25:Find("circle/Story"), slot29 == ActivitySpStoryNode.NODE_TYPE.STORY)
				setActive(slot25:Find("circle/Battle"), slot29 == ActivitySpStoryNode.NODE_TYPE.BATTLE)
				setActive(slot25:Find("circle/Battle/Done"), slot24_1 == slot4_0)
			end

			setActive(slot25:Find("circle/bk/Inactive"), slot24_1 == slot2_0)
			setActive(slot25:Find("circle/bk/Active"), slot24_1 == slot3_0)
			setActive(slot25:Find("circle/bk/Readed"), slot24_1 == slot4_0)
			setActive(slot25:Find("info/bk/BG/Inactive"), slot24_1 == slot2_0)
			setActive(slot25:Find("info/bk/BG/Active"), slot24_1 ~= slot2_0)

			slot30 = slot25:Find("condition")

			if slot30 then
				slot31 = slot0_1.storyNodeStatus[slot23]
				slot32 = slot31.hasTaskCondition and not slot31.taskConditionFinished

				setActive(slot30, slot32)

				if slot32 then
					slot33 = slot31.taskConditionTextKey
					slot34 = slot33 and i18n(slot33)
					slot34 = slot34 or ""
					slot35 = slot30:Find("Text")
					slot35 = slot35 or slot30:Find("text")

					if slot35 then
						setText(slot35, slot34)
					else
						setText(slot30, slot34)
					end
				end
			end

			onButton(slot0_1, slot25, function ()
				local slot0, slot1
				if slot24_1 == slot2_0 then
					return
				end

				slot0 = slot22_1_1
				slot1 = slot0_1

				slot1:PlayStory(slot0:GetStoryName(), function ()
					slot0_1:UpdateView(true)
					slot0_1:Move2UnlockStory()
				end, true)
			end)
		end
	end

	setText(slot0_1.progressText, slot0_1.storyReadCount .. "/" .. slot0_1.storyReadMax)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot21_1
		slot20 = slot0_1.storyTask:getConfig("award_display")
		slot21_1 = Drop.New({
			type = slot20[1][1],
			id = slot20[1][2],
			count = slot20[1][3]
		})

		updateDrop(slot0_1.storyAward:Find("IconTpl"), slot21_1)

		slot22 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot22 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot22 == 2)
		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1.coreStoryPage:emit(BaseUI.ON_DROP, slot21_1)
		end)
	end
end

slot0_0.DequeItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.pools[slot1]:Dequeue()

	table.insert(slot0.activeItems, {
		template = slot1,
		active = slot3
	})
	setActive(slot3, true)
	setParent(slot3, slot0.storyContainer)

	slot4 = slot3:GetComponent(typeof(Animation))

	if slot4 then
		slot4.enabled = not slot2
	end

	return slot3
end

slot0_0.Move2UnlockStory = function(slot0)
	local slot1, slot2, slot7, slot8, slot9
	slot1 = slot0.spStoryNodes
	slot2 = nil

	for slot6 = #slot1, 1, -1 do
		slot7 = slot1[slot6]
		slot8 = slot7:GetConfigID()
		slot9 = slot0.storyNodeStatus[slot8]

		if slot2_0 < slot9.status and (not slot9.reuqire or not slot7:GetCleanAnimator()) then
			slot2 = slot8

			break
		end
	end

	if not slot2 then
		for slot6 = 1, #slot1 do
			slot7 = slot1[slot6]:GetConfigID()

			if slot0.storyNodeTFsById[slot7] then
				slot2 = slot7

				break
			end
		end
	end

	if not slot2 then
		setAnchoredPosition(slot0.storyContainer, {
			x = 0
		})

		return
	end

	setAnchoredPosition(slot0.storyContainer, {
		x = -math.clamp(slot0.storyNodeTFsById[slot2].nodeTF.anchoredPosition.x + slot0.storyNodeTpl.rect.width * 0.5 - slot0.storyContainer.parent.rect.width * 0.5, 0, math.max(0, slot0.storyContainer.rect.width - slot0.storyContainer.parent.rect.width))
	})
end

slot0_0.SwitchStoryMapAndBGM = function(slot0)
	local slot1, slot2, slot3, slot4, slot9
	slot1 = slot0.activity:getConfig("config_client").default_background
	slot2 = slot0.activity:getConfig("config_client").default_bgm
	slot3 = nil
	slot4 = slot0.spStoryNodes

	for slot8 = 1, #slot4 do
		slot9 = slot4[slot8]

		if slot0.storyNodeStatus[slot9:GetConfigID()].status == slot4_0 then
			slot3 = slot9:GetCleanAnimator()

			if slot9:GetCleanBG() ~= "" then
				slot1 = slot9:GetCleanBG() or slot1
			end

			if slot9:GetCleanBGM() ~= "" then
				slot2 = slot9:GetCleanBGM() or slot2
			end
		else
			break
		end
	end

	if slot1 ~= nil and slot1 ~= "" then
		slot0:SwitchBG({
			{
				BG = slot1
			}
		})
	end

	if slot2 ~= nil and slot2 ~= "" then
		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
	end
end

slot0_0.SwitchBG = function(slot0_1, slot1, slot2, slot3)
	local slot4
	if not slot1 or #slot1 <= 0 then
		existCall(slot2)

		return
	elseif slot3 then
		-- Nothing
	elseif table.equal(slot0_1.currentBG, slot1) then
		return
	end

	slot0_1.currentBG = slot1

	for slot7, slot8 in ipairs(slot0_1.mapGroup) do
		slot0_1.loader:ClearRequest(slot8)
	end

	table.clear(slot0_1.mapGroup)

	slot4 = slot0_1.loader

	table.insert(slot0_1.mapGroup, slot4:GetSpriteDirect("bg/" .. slot1[1].BG, "", function (slot0)
		setImageSprite(slot0_1.bg, slot0)
		SetActive(slot0_1.bg, true)
	end))
end

slot0_0.TrySubmitTask = function(slot0)
	local slot1, slot7
	slot1 = true

	for slot5, slot6 in ipairs(slot0.spStoryNodes) do
		slot7 = slot6:GetStoryName()

		if slot7 and slot7 ~= "" then
			slot1 = slot1 and pg.NewStoryMgr.GetInstance():IsPlayed(slot7)
		end

		if not slot1 then
			break
		end
	end

	slot0:UpdateStoryTask()

	if slot1 and slot0.storyTask and slot0.storyTask:getTaskStatus() == 1 then
		slot0.coreStoryPage:emit(ActivityMediator.ON_TASK_SUBMIT, slot0.storyTask)

		return
	end
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	if not slot1_1 then
		return existCall(slot2_1)
	end

	slot4_1 = pg.NewStoryMgr.GetInstance()
	slot5_1 = slot4_1:IsPlayed(slot1_1)

	seriesAsync({
		function (slot0)
			local slot1
			if slot5_1 and not slot3_1 then
				return slot0()
			end

			slot1 = tonumber(slot1_1)

			if slot1 and slot1 > 0 then
				slot0_1.coreStoryPage:emit(ActivityMediator.GO_PERFORM_COMBAT, {
					stageId = slot1,
					exitCallback = slot2_1
				})
			else
				slot4_1:Play(slot1_1, slot0, slot3_1)
			end
		end,
		function (slot0, ...)
			existCall(slot2_1, ...)
		end
	})
end

slot0_0.UpdateStoryTask = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.activity:getConfig("config_client").task_id
	slot2 = getProxy(TaskProxy)
	slot3 = slot2
	slot2 = slot2.getTaskVO(slot3, slot1)

	if not slot2 then
		errorMsg("Missing Activity Task ID : " .. slot1)
	end

	slot0.storyTask = slot2 or Task.New({
		id = slot1
	})
end

slot0_0.OnSubmitTaskDone = function(slot0)
	slot0:UpdateView()
end

slot0_0.RefreshNodeTitle = function(slot0, slot1, slot2)
	setScrollText(slot1:Find("info/bk/title_form/title"), slot2)
end

slot0_0.RefreshUnlockDesc = function(slot0, slot1, slot2, slot3)
	setScrollText(slot1:Find("info/bk/title_form/title"), slot3)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:OverlayPanel(slot0._tf)
	slot0:OverlayPanel(slot0.topPage, {
		stopTop = true
	})
end

slot0_0.Hide = function(slot0)
	slot0:UnOverlayPanel(slot0.topPage, slot0._tf)
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:RecyclePools()

	for slot4, slot5 in pairs(slot0.pools) do
		slot5:Clear()
	end
end

return slot0_0
