package game.scenes.myth.shared
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import game.components.render.Light;
   import game.components.render.LightOverlay;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.data.TimedEvent;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.myth.MythEvents;
   import game.scenes.myth.shared.abilities.Electrify;
   import game.scenes.myth.shared.abilities.Grow;
   import game.systems.render.LightSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class MythScene extends PlatformerGameScene
   {
      
      protected var _flashing:Boolean = false;
      
      protected var _audioGroup:AudioGroup;
      
      protected var _events:MythEvents;
      
      public function MythScene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         _events = super.events as MythEvents;
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         removeIslandParts();
         super.loaded();
      }
      
      public function removeIslandParts() : void
      {
         var specialAbilityData:SpecialAbilityData = null;
         var lookAspectData:LookAspectData = null;
         var lookData:LookData = null;
         var requireSave:Boolean = false;
         var specialAbilityControl:SpecialAbilityControl = super.player.get(SpecialAbilityControl);
         if(specialAbilityControl)
         {
            requireSave = false;
            for each(specialAbilityData in specialAbilityControl.specials)
            {
               if(specialAbilityData.id == "Grow" && !shellApi.checkEvent("gotItem_" + "hadesCrown"))
               {
                  lookAspectData = SkinUtils.getLookAspect(player,"hair");
                  lookData = new LookData();
                  lookData.applyAspect(lookAspectData);
                  specialAbilityControl.removeSpecialByClass(Grow);
                  SkinUtils.setSkinPart(player,"hair","hades2");
                  requireSave = true;
               }
               else if(specialAbilityData.id == "Electrify" && !shellApi.checkEvent("gotItem_" + "poseidonTrident"))
               {
                  lookAspectData = SkinUtils.getLookAspect(player,"item");
                  lookData = new LookData();
                  lookData.applyAspect(lookAspectData);
                  specialAbilityControl.removeSpecialByClass(Electrify);
                  SkinUtils.removeLook(player,lookData);
                  requireSave = true;
               }
            }
            if(requireSave)
            {
               super.shellApi.saveLook();
            }
         }
      }
      
      protected function createLightningCover() : void
      {
         var bitmapData:BitmapData = new BitmapData(shellApi.viewportWidth,shellApi.viewportHeight,false,4294967295);
         var bitmap:Bitmap = new Bitmap(bitmapData);
         var sprite:Sprite = new Sprite();
         sprite.addChild(bitmap);
         var entity:Entity = EntityUtils.createSpatialEntity(this,sprite,super.overlayContainer);
         var tween:Tween = new Tween();
         entity.add(tween).add(new Id("zeusFlash"));
         _audioGroup.addAudioToEntity(entity);
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("enter");
         var display:Display = entity.get(Display);
         display.alpha = 0;
         _flashing = true;
         startFlash(entity);
      }
      
      private function temperFlash(entity:Entity, handler:Function) : void
      {
         if(_flashing)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 2 + 2,1,Command.create(handler,entity)));
         }
         else
         {
            removeEntity(entity);
         }
      }
      
      protected function addLight(entity:Entity, radius:Number = 400, darkAlpha:Number = 0.9, gradient:Boolean = true) : void
      {
         var lightOverlay:Sprite = null;
         var display:Display = null;
         var lightOverlayEntity:Entity = super.getEntityById("lightOverlay");
         if(lightOverlayEntity == null)
         {
            super.addSystem(new LightSystem());
            lightOverlay = new Sprite();
            super.overlayContainer.addChildAt(lightOverlay,0);
            lightOverlay.mouseEnabled = false;
            lightOverlay.mouseChildren = false;
            lightOverlay.graphics.clear();
            lightOverlay.graphics.beginFill(0,darkAlpha);
            lightOverlay.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            display = new Display(lightOverlay);
            display.isStatic = true;
            lightOverlayEntity = new Entity();
            lightOverlayEntity.add(new Spatial());
            lightOverlayEntity.add(display);
            lightOverlayEntity.add(new Id("lightOverlay"));
            lightOverlayEntity.add(new LightOverlay(darkAlpha));
            super.addEntity(lightOverlayEntity);
         }
         entity.add(new Light(radius,darkAlpha,0,gradient));
      }
      
      private function startFlash(entity:Entity) : void
      {
         var audio:Audio = entity.get(Audio);
         var display:Display = entity.get(Display);
         var path:String = "random";
         var tween:Tween = entity.get(Tween);
         switch(Math.floor(Math.random() * 2))
         {
            case 0:
               break;
            case 1:
               path += "1";
               break;
            case 2:
               path += "2";
         }
         trace(path);
         audio.playCurrentAction(path);
         tween.to(display,Math.random() * 0.4,{
            "alpha":1,
            "onComplete":fadeFlash,
            "onCompleteParams":[entity]
         });
      }
      
      private function fadeFlash(entity:Entity) : void
      {
         var tween:Tween = entity.get(Tween);
         var display:Display = entity.get(Display);
         tween.to(display,Math.random() * 0.4,{
            "alpha":0,
            "onComplete":temperFlash,
            "onCompleteParams":[entity,startFlash]
         });
      }
   }
}

