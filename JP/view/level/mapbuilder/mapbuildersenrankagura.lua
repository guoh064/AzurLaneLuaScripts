local slot0_0
slot0_0 = class("MapBuilderSenrankagura", import(".MapBuilderNormal"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESENRANKAGURA
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setImageSprite(slot0.sceneParent.actEliteBtn, GetSpriteFromAtlas("ui/levelmainscene_atlas", "btn_challenge"), true)
end

slot0_0.OnHide = function(slot0)
	setImageSprite(slot0.sceneParent.actEliteBtn, GetSpriteFromAtlas("ui/levelmainscene_atlas", "btn_elite"), true)
	slot0_0.super.OnHide(slot0)
end

return slot0_0
