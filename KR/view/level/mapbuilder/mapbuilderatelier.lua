local slot0_0
slot0_0 = class("MapBuilderAtelier", import(".MapBuilderNormal"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPEATELIER
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setImageSprite(slot0.sceneParent.actEliteBtn, GetSpriteFromAtlas("ui/levelmainscene_atlas", "btn_lianjin"), true)
end

slot0_0.OnHide = function(slot0)
	setImageSprite(slot0.sceneParent.actEliteBtn, GetSpriteFromAtlas("ui/levelmainscene_atlas", "btn_elite"), true)
	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateButtons = function(slot0)
	slot0_0.super.UpdateButtons(slot0)
	setActive(slot0.sceneParent.actAtelierBuffBtn, Map.ACTIVITY_EASY < slot0.data:getConfig("type"))
end

return slot0_0
