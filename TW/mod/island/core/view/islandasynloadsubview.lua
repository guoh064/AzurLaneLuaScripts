local slot0_0
slot0_0 = class("IslandASynLoadSubView", import(".IslandBaseSubView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.__funcList = {}
	slot0.isloading = false
end

slot0_0.Init = function(slot0, ...)
	slot0.isloading = true

	slot0_0.super.Init(slot0, ...)
end

slot0_0.OnLoaded = function(slot0)
	slot0.isloading = false

	slot0:ExecuteFuncList()
end

slot0_0.ExecuteFuncList = function(slot0)
	if #slot0.__funcList <= 0 then
		return
	end

	for slot4, slot5 in ipairs(slot0.__funcList) do
		slot0[slot5.name](slot0, unpackEx(slot5.args))
	end

	slot0.__funcList = {}
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0:GetView().pageContianer
end

slot0_0.Show = function(slot0, ...)
	if slot0:IsEmpty() then
		slot0:Init(...)
	else
		slot0:ShowOrHideGameObject(slot0._go, true)
		slot0:Flush(...)
	end

	slot0:OnShow()
end

slot0_0.OnShow = function(slot0)
end

slot0_0.Hide = function(slot0)
	slot0:ShowOrHideGameObject(slot0._go, false)
	slot0:OnHide()
end

slot0_0.OnHide = function(slot0)
end

slot0_0.ShowOrHideGameObject = function(slot0, slot1, slot2)
	slot3 = GetOrAddComponent(slot1, typeof(CanvasGroup))
	slot3.alpha = slot2 and 1 or 0
	slot3.blocksRaycasts = slot2
end

slot0_0.Execute = function(slot0, slot1, ...)
	if slot0:IsLoaded() or not slot0:IsLoaded() and #slot0.__funcList == 0 and slot1 == "Show" then
		slot0[slot1](slot0, ...)
	elseif slot0.isloading then
		table.insert(slot0.__funcList, {
			name = slot1,
			args = packEx(...)
		})
	end
end

return slot0_0
