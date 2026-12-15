slot0 = class("SVDebugPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "SVDebugPanel"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot4_1, slot5_1
	slot1 = slot0_1._tf
	slot0_1.scrollRect = slot1:Find("scrollview"):GetComponent(typeof(ScrollRect))
	slot0_1.rtContent = slot1:Find("scrollview/viewport/content")
	slot0_1.rtText = slot0_1.rtContent:Find("text")
	slot0_1.btnX = slot1:Find("panel/x")

	onButton(slot0_1, slot0_1.btnX, function ()
		slot0_1:Hide()
	end)

	slot2 = slot1:Find("panel/buttons")
	slot3 = slot2:Find("button")

	setActive(slot0_1.rtText, false)
	setParent(slot0_1.rtText, slot1, false)

	slot4_1 = nowWorld()
	slot5_1 = {}
	slot5_1[1] = {
		name = "清理打印",
		func = function ()
			for slot3 = slot0_1.rtContent.childCount - 1, 0, -1 do
				Destroy(slot0_1.rtContent:GetChild(slot3))
			end
		end
	}
	slot5_1[2] = {
		name = "entity缓存",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("打印entity缓存信息：")

			slot0 = {}

			for slot4, slot5 in pairs(WPool.pools) do
				table.insert(slot0, slot4.__cname .. " : " .. #slot5)
			end

			table.sort(slot0)

			for slot4, slot5 in ipairs(slot0) do
				slot0_1:AppendText(slot5)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[3] = {
		name = "地图信息",
		func = function ()
			local slot0, slot1
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("当前大世界进度：")
			slot0_1:AppendText(tostring(slot4_1:GetProgress()))
			slot0_1:AppendText("")
			slot0_1:AppendText("当前所在入口信息：")

			slot0 = slot4_1:GetActiveEntrance()

			if slot0 then
				slot0_1:AppendText(slot0:DebugPrint())
			end

			slot0_1:AppendText("")
			slot0_1:AppendText("当前所在地图信息：")

			slot1 = slot4_1:GetActiveMap()

			if slot1 then
				slot0_1:AppendText(slot1:DebugPrint())
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[4] = {
		name = "任务信息",
		func = function ()
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("任务信息：")

			for slot5, slot6 in pairs(slot4_1:GetTaskProxy():getTasks()) do
				slot0_1:AppendText(slot6:DebugPrint())
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[5] = {
		name = "事件信息",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("事件信息：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindAttachments(WorldMapAttachment.TypeEvent), function (slot0)
					slot0_1:AppendText(slot0:DebugPrint())
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[6] = {
		name = "感染事件",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("感染事件：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindAttachments(WorldMapAttachment.TypeEvent), function (slot0)
					if slot0.config.infection_value > 0 then
						slot0_1:AppendText(slot0:DebugPrint())
					end
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[7] = {
		name = "路标事件",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("路标事件：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindAttachments(WorldMapAttachment.TypeEvent), function (slot0)
					if slot0:IsSign() then
						slot0_1:AppendText(slot0:DebugPrint())
					end
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[8] = {
		name = "舰队信息",
		func = function ()
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("打印舰队信息：")
			_.each(slot4_1:GetFleets(), function (slot0)
				slot0_1:AppendText(slot0:DebugPrint())
			end)
			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[9] = {
		name = "敌人信息",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("打印敌人信息：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindEnemys(), function (slot0)
					slot0_1:AppendText(slot0:DebugPrint())
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[10] = {
		name = "陷阱信息",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("打印陷阱信息：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindAttachments(WorldMapAttachment.TypeTrap), function (slot0)
					slot0_1:AppendText(slot0:DebugPrint())
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[11] = {
		name = "场景物件",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("当前所在地图场景物件信息：")

			slot0 = slot4_1:GetActiveMap()

			if slot0 then
				_.each(slot0:FindAttachments(WorldMapAttachment.TypeArtifact), function (slot0)
					slot0_1:AppendText(slot0:DebugPrint())
				end)
			end

			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot5_1[12] = {
		name = "一键压制",
		func = function ()
			local slot0
			slot0_1:AppendText("-------------------------------------------------------------------------")
			slot0_1:AppendText("当前地图压制啦")

			slot0 = slot4_1:GetAtlas()

			slot0:AddPressingMap(slot0.activeMapId)
			slot0_1:AppendText("-------------------------------------------------------------------------")
		end
	}
	slot6 = UIItemList.New(slot2, slot3)

	slot6:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), slot5_1[slot1].name)
			onButton(slot0_1, slot2, slot5_1[slot1].func)
		end
	end)
	slot6:align(#slot5_1)
end

slot0.OnDestroy = function(slot0)
	setParent(slot0.rtText, slot0.rtContent, false)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.Setup = function(slot0)
end

slot0.OnClickRichText = function(slot0, slot1, slot2)
	local slot4, slot12
	if slot1 == "ShipProperty" then
		slot3 = tonumber(slot2)
		slot4 = nowWorld():GetShipVO(slot3)

		assert(slot4, "ship not exist: " .. slot3)
		slot0:AppendText("-------------------------------------------------------------------------")
		slot0:AppendText("打印舰娘属性：")

		slot10 = slot4.id
		slot11 = slot4.configId

		slot0:AppendText(string.format("[%s] [id: %s] [config_id: %s]", slot4:getName(), slot10, slot11))

		slot6 = slot4:getProperties()

		for slot10, slot11 in ipairs({
			{
				AttributeType.Durability,
				"耐久"
			},
			{
				AttributeType.Cannon,
				"炮击"
			},
			{
				AttributeType.Torpedo,
				"雷击"
			},
			{
				AttributeType.AntiAircraft,
				"防空"
			},
			{
				AttributeType.AntiSub,
				"反潜"
			},
			{
				AttributeType.Air,
				"航空"
			},
			{
				AttributeType.Reload,
				"装填"
			},
			{
				AttributeType.CD,
				"射速"
			},
			{
				AttributeType.Armor,
				"装甲"
			},
			{
				AttributeType.Hit,
				"命中"
			},
			{
				AttributeType.Speed,
				"航速"
			},
			{
				AttributeType.Luck,
				"幸运"
			},
			{
				AttributeType.Dodge,
				"机动"
			},
			{
				AttributeType.Expend,
				"消耗"
			},
			{
				AttributeType.Damage,
				"伤害"
			},
			{
				AttributeType.Healthy,
				"治疗"
			},
			{
				AttributeType.Speciality,
				"特性"
			},
			{
				AttributeType.Range,
				"射程"
			},
			{
				AttributeType.Angle,
				"射角"
			},
			{
				AttributeType.Scatter,
				"散布"
			},
			{
				AttributeType.Ammo,
				"弹药"
			},
			{
				AttributeType.HuntingRange,
				"狩猎范围"
			},
			{
				AttributeType.OxyMax,
				"氧气最大含量"
			},
			{
				AttributeType.OxyCost,
				"氧气秒消耗"
			},
			{
				AttributeType.OxyRecovery,
				"氧气秒恢复"
			},
			{
				AttributeType.OxyAttackDuration,
				"水面攻击持续时长"
			},
			{
				AttributeType.OxyRaidDistance,
				"水下攻击持续时长"
			},
			{
				AttributeType.SonarRange,
				"声呐范围"
			},
			{
				AttributeType.SonarInterval,
				"声呐间隔"
			},
			{
				AttributeType.SonarDuration,
				"声呐效果持续时间"
			}
		}) do
			slot12 = nil
			slot12 = (slot11[1] ~= AttributeType.Armor or slot4:getShipArmorName()) and slot6[slot11[1]]

			if slot12 then
				slot0:AppendText(string.format("\t\t%s[%s] : <color=#A9F548>%s</color>", slot11[1], slot11[2], slot12))
			end
		end

		slot0:AppendText("-------------------------------------------------------------------------")
	end
end

slot0.AppendText = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = cloneTplTo(slot0_1.rtText, slot0_1.rtContent, false)
	slot3 = slot2:GetComponent("RichText")

	slot3:AddListener(function (slot0, slot1)
		slot0_1:OnClickRichText(slot0, slot1)
	end)
	setText(slot2, slot1)
	print(slot1)
end

return slot0
