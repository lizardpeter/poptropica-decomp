package game.scenes.mocktropica.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.particles.Flame;
   import game.data.TimedEvent;
   import game.scene.template.CollisionGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.shared.components.AdvertisementComponent;
   import game.scenes.mocktropica.shared.components.CreateRandomAdComponent;
   import game.scenes.mocktropica.shared.popups.MocktropicaAdvertisementPopup;
   import game.scenes.mocktropica.shared.systems.AdvertisementSystem;
   import game.scenes.mocktropica.shared.systems.CreateRandomAdSystem;
   import game.systems.particles.FlameSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class AdvertisementGroup extends DisplayGroup
   {
      
      public var _complete:Signal;
      
      public var randomAd:CreateRandomAdComponent;
      
      private var _events:MocktropicaEvents;
      
      private var _scene:PlatformerGameScene;
      
      public function AdvertisementGroup(scene:PlatformerGameScene, container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "mocktropicaAdvertisementGroup";
         _scene = scene;
         _complete = new Signal();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         var popup:MocktropicaAdvertisementPopup = null;
         var collisionGroup:CollisionGroup = null;
         var advertisementSystem:AdvertisementSystem = null;
         super.init(container);
         _events = super.shellApi.islandEvents as MocktropicaEvents;
         if(!super.shellApi.checkEvent("bought_ads"))
         {
            collisionGroup = super.getGroupById("collisionGroup") as CollisionGroup;
            advertisementSystem = new AdvertisementSystem(collisionGroup.hitBitmapData,collisionGroup.hitBitmapDataScale,collisionGroup.hitBitmapOffsetX,collisionGroup.hitBitmapOffsetY);
            advertisementSystem.removeAd.add(removeAd);
            _scene.addSystem(advertisementSystem,10);
            if(super.shellApi.checkEvent("new_ad_unit"))
            {
               randomAd = new CreateRandomAdComponent();
               randomAd.adSystem = this;
               super.shellApi.player.add(randomAd);
               super.addSystem(new CreateRandomAdSystem(),2);
            }
            if(super.shellApi.checkEvent("spoke_sales_manager_ad"))
            {
               popup = new MocktropicaAdvertisementPopup(3,_scene.hitContainer);
               _scene.addChildGroup(popup);
            }
         }
      }
      
      public function createAdvertisement(id:String, callback:Function = null) : void
      {
         var container:DisplayObjectContainer = null;
         var popup:MocktropicaAdvertisementPopup = null;
         var level:uint = 0;
         switch(id)
         {
            case "advertisement_boss_1":
               container = _scene.overlayContainer;
               level = 1;
               break;
            case "advertisement_boss_2":
               container = _scene.overlayContainer;
               level = 2;
               break;
            case "advertisement_boss_3":
               container = _scene.hitContainer;
               level = 3;
         }
         popup = new MocktropicaAdvertisementPopup(level,container);
         if(callback && level > 0)
         {
            _complete.add(callback);
         }
         _scene.addChildGroup(popup);
      }
      
      public function createRandomAds() : void
      {
         var popup:MocktropicaAdvertisementPopup = null;
         if(randomAd.count < randomAd.max)
         {
            popup = new MocktropicaAdvertisementPopup(0,_scene.hitContainer);
            _scene.addChildGroup(popup);
            randomAd.count++;
         }
      }
      
      private function removeAd(adEnt:Entity) : void
      {
         var entity:Entity = null;
         var tween:Tween = null;
         var flames:Array = null;
         var i:int = 0;
         var ad:AdvertisementComponent = adEnt.get(AdvertisementComponent);
         var display:Display = ad.visual.get(Display);
         var spatial:Spatial = ad.visual.get(Spatial);
         if(ad.level > 0)
         {
            if(ad.level == 2)
            {
               shellApi.triggerEvent("start_popup_burn",true);
               ad.flame.alpha = 1;
               flames = [ad.flame["flame1"],ad.flame["flame2"]];
               for(i = 0; i < flames.length; )
               {
                  entity = new Entity();
                  if(i == 0)
                  {
                     entity = EntityUtils.createSpatialEntity(this,ad.flame);
                     EntityUtils.getDisplay(entity).alpha = 0.65;
                     entity.add(new Id("flame"));
                     entity.add(new Flame(flames[i],true));
                  }
                  else
                  {
                     entity.add(new Flame(flames[i],false));
                     this.addEntity(entity);
                  }
                  i++;
               }
               this.addSystem(new FlameSystem(),114);
               tween = ad.visual.get(Tween);
               tween.to(display,1,{"alpha":0},"alpha");
               tween.to(spatial,0.5,{
                  "scale":0.25,
                  "onComplete":setBurn,
                  "onCompleteParams":[adEnt]
               },"scale");
               spatial = adEnt.get(Spatial);
               spatial.rotation = 0;
            }
            else
            {
               tween = ad.visual.get(Tween);
               tween.to(display,1,{"alpha":0},"alpha");
               tween.to(spatial,1,{
                  "scale":0.25,
                  "onComplete":close,
                  "onCompleteParams":[adEnt]
               },"scale");
            }
         }
         else
         {
            tween = ad.visual.get(Tween);
            tween.to(display,1,{"alpha":0},"alpha");
            tween.to(spatial,1,{
               "scale":0.25,
               "onComplete":normalClose,
               "onCompleteParams":[adEnt]
            },"scale");
            randomAd.count--;
         }
      }
      
      private function setBurn(adEnt:Entity) : void
      {
         var entity:Entity = super.getEntityById("flame");
         var spatial:Spatial = entity.get(Spatial);
         var tween:Tween = new Tween();
         spatial.rotation = 0;
         tween.to(spatial,0.5,{"scale":0.1});
         entity.add(tween);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(close,adEnt)));
      }
      
      private function close(adEnt:Entity) : void
      {
         var ad:AdvertisementComponent = adEnt.get(AdvertisementComponent);
         ad.popup.close();
         _complete.dispatch();
      }
      
      private function normalClose(adEnt:Entity) : void
      {
         var ad:AdvertisementComponent = adEnt.get(AdvertisementComponent);
         ad.popup.close();
      }
   }
}

