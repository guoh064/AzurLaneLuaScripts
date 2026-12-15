local slot0_0
slot0_0 = class("IslandToast", import("view.base.BaseSubView"))
slot0_0.TYPE_COMMON = 1
slot0_0.TYPE_STATE = 2

slot0_0.getUIName = function(slot0)
	return "IslandToastUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.container = slot0._tf:Find("content")
	slot0.tpl = slot0._tf:Find("new")
	slot0.hideTime = 3
end

slot0_0.OnInit = function(slot0)
	slot0.tasks = {}
	slot0.pools = {}
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	table.insert(slot0.tasks, slot1)
	slot0:SetUp()
end

slot0_0.SetUp = function(slot0)
	if #slot0.tasks == 1 then
		slot0:NextOne()
	end
end

slot0_0.NewTpl = function(slot0)
	local slot1
	slot1 = nil

	if #slot0.pools == 0 then
		slot1 = cloneTplTo(slot0.tpl, slot0.container)
	else
		slot1 = table.remove(slot0.pools, #slot0.pools)

		setParent(slot1, slot0.container)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.ReturnTpl = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.pools, slot1)
end

slot0_0.NextOne = function(slot0)
	local slot1, slot2
	if #slot0.tasks <= 0 then
		slot0:Hide()

		return
	end

	slot1 = slot0.tasks[1]
	slot2 = slot0:NewTpl()

	setActive(slot2, true)
	setText(slot2:Find("Text"), slot1.content)

	slot2:Find("icon"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/IslandUI_atlas", "notice_icon_" .. (slot1.type or slot0_0.TYPE_COMMON))

	slot0:AddTimer(slot2)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1.timer:Stop()
		slot0_1:ReturnTpl(slot1_1)
		table.remove(slot0_1.tasks, 1)
		slot0_1:NextOne()
	end, slot0_1.hideTime, 1)

	slot0_1.timer:Start()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
