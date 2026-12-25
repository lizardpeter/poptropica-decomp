package game.scenes.mocktropica.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import flash.display.BitmapData;
   import game.components.entity.Children;
   import game.components.scene.SceneInteraction;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.shared.components.AdvertisementComponent;
   import game.scenes.mocktropica.shared.nodes.AdvertisementNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class AdvertisementSystem extends GameSystem
   {
      
      private static const BUTTON:String = "button_01.mp3";
      
      private static const BUZZER:String = "buzzer_02.mp3";
      
      private static const CLOSE:String = "click_crab_01.mp3";
      
      private static const TORCH:String = "torch_fire_01_L.mp3";
      
      public var removeAd:Signal = new Signal(Entity);
      
      private var _playerMotion:Motion;
      
      private var _playerDisplay:Display;
      
      private var _playerSpatial:Spatial;
      
      private var _hitArea:BitmapData;
      
      private var _hitAreaScale:Number;
      
      private var _events:MocktropicaEvents;
      
      private var _hitBitmapOffsetX:Number = 0;
      
      private var _hitBitmapOffsetY:Number = 0;
      
      public function AdvertisementSystem(hitArea:BitmapData, hitAreaScale:Number, hitBitmapOffsetX:Number, hitBitmapOffsetY:Number)
      {
         super(AdvertisementNode,updateNode);
         _hitArea = hitArea;
         _hitAreaScale = hitAreaScale;
         _hitBitmapOffsetX = hitBitmapOffsetX;
         _hitBitmapOffsetY = hitBitmapOffsetY;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _events = group.shellApi.islandEvents as MocktropicaEvents;
         _playerMotion = group.shellApi.player.get(Motion);
         _playerDisplay = group.shellApi.player.get(Display);
         _playerSpatial = group.shellApi.player.get(Spatial);
         super.addToEngine(systemManager);
      }
      
      private function updateNode(node:AdvertisementNode, time:Number) : void
      {
         var entity:Entity = null;
         var targetX:Number = NaN;
         var targetY:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         var ad:AdvertisementComponent = node.ad;
         var spatial:Spatial = node.spatial;
         var motion:Motion = node.motion;
         var offsetX:Number = 0;
         var offsetY:Number = 0;
         switch(ad.state)
         {
            case "spawn":
               introTween(node);
               break;
            case "idle":
               break;
            case "seek":
               if(ad.level == 3)
               {
                  do
                  {
                     targetX = Math.random() * ad.camera.viewportWidth + ad.camera.viewport.left;
                  }
                  while(Math.abs(targetX - ad.target.x) < 100);
                  do
                  {
                     targetY = Math.random() * ad.camera.viewportHeight + ad.camera.viewport.top;
                  }
                  while(Math.abs(targetY - ad.target.y) < 100);
               }
               else
               {
                  do
                  {
                     targetX = Math.random() * group.shellApi.viewportWidth;
                  }
                  while(Math.abs(targetX - ad.target.x) < 100);
                  do
                  {
                     targetY = Math.random() * group.shellApi.viewportHeight;
                  }
                  while(Math.abs(targetY - ad.target.y) < 100);
               }
               ad.target.x = targetX;
               ad.target.y = targetY;
               ad.state = "moving";
               break;
            case "moving":
               dx = ad.target.x - spatial.x;
               dy = ad.target.y - spatial.y;
               angle = Math.atan2(dy,dx);
               motion.velocity.x = Math.cos(angle) * ad.speeds[ad.level - 1];
               motion.velocity.y = Math.sin(angle) * ad.speeds[ad.level - 1];
               if(ad.level == 2)
               {
                  tiltAd(spatial,angle);
                  tiltAd(ad.visual.get(Spatial),angle);
               }
               if(Math.abs(spatial.x - ad.target.x) < 10 && Math.abs(spatial.y - ad.target.y) < 10)
               {
                  ad.state = "seek";
                  checkHits(node,_hitArea,motion,motion.totalVelocity.x * time,motion.totalVelocity.y * time,offsetX,offsetY);
               }
               break;
            case "dead":
               entity = node.entity.get(Children).children[0];
               group.removeEntity(entity);
               node.entity.remove(Motion);
               node.entity.remove(SceneInteraction);
               node.entity.remove(Interaction);
               removeAd.dispatch(node.entity);
         }
         if(group.shellApi.checkEvent("bought_ads"))
         {
            ad.state = "dead";
         }
      }
      
      private function checkHits(node:AdvertisementNode, hitArea:BitmapData, motion:Motion, velocityX:Number, velocityY:Number, offsetX:Number = 0, offsetY:Number = 0) : void
      {
         var targetY:Number = NaN;
         var index:int = 0;
         var paddingY:uint = 5;
         var minimumRange:uint = 5 + paddingY;
         var originX:Number = motion.x + offsetX + velocityX;
         var originY:Number = motion.y + offsetY + velocityY + paddingY;
         var range:Number = minimumRange + (Math.abs(velocityX) + velocityY);
         var hitColor:uint = 0;
         for(index = range; index > -1; )
         {
            targetY = originY - index;
            hitColor = hitArea.getPixel(originX * _hitAreaScale + _hitBitmapOffsetX,targetY * _hitAreaScale + _hitBitmapOffsetY);
            if(hitColor != 0)
            {
               node.ad.state = "seek";
            }
            index--;
         }
      }
      
      private function introTween(node:AdvertisementNode) : void
      {
         var interaction:Interaction = null;
         var ad:AdvertisementComponent = node.ad;
         var tween:Tween = new Tween();
         var display:Display = ad.visual.get(Display);
         var spatial:Spatial = ad.visual.get(Spatial);
         tween.to(display,1,{"alpha":1},"alpha");
         tween.from(spatial,1,{"scale":0.25},"scale");
         ad.visual.add(tween);
         InteractionCreator.addToEntity(node.entity,["up","over","down","out","click"]);
         if(ad.level > 0)
         {
            interaction = node.entity.get(Interaction);
            interaction.down.add(adHit);
            if(ad.level == 1)
            {
               ad.clickPath = "button_01.mp3";
               ad.closePath = "click_crab_01.mp3";
            }
            else if(ad.level == 2)
            {
               ad.clickPath = "button_01.mp3";
               ad.closePath = "torch_fire_01_L.mp3";
            }
            else if(ad.level == 3)
            {
               ad.clickPath = "buzzer_02.mp3";
               ad.closePath = "buzzer_02.mp3";
            }
            ad.state = "seek";
         }
         else
         {
            interaction = node.entity.get(Interaction);
            interaction.down.add(normalAdHit);
            ad.state = "idle";
         }
      }
      
      private function tiltAd(spatial:Spatial, angle:Number) : void
      {
         var degrees:Number = angle * (180 / 3.141592653589793);
         var delta:Number = spatial.rotation - degrees;
         if(delta < -180)
         {
            spatial.rotation += 360;
            delta += 360;
         }
         else if(delta >= 180)
         {
            spatial.rotation -= 360;
            delta -= 360;
         }
         if(Math.abs(delta) < 0.2)
         {
            spatial.rotation = degrees;
         }
         else
         {
            spatial.rotation -= delta * 0.1;
         }
      }
      
      private function normalAdHit(hitEnt:Entity) : void
      {
         var ad:AdvertisementComponent = hitEnt.get(AdvertisementComponent);
         var audio:Audio = hitEnt.get(Audio);
         var soundPath:String = "button_01.mp3";
         audio.play("effects/" + "click_crab_01.mp3",false,"position");
         ad.state = "dead";
      }
      
      private function adHit(hitEnt:Entity) : void
      {
         var ad:AdvertisementComponent = hitEnt.get(AdvertisementComponent);
         var audio:Audio = hitEnt.get(Audio);
         ad.hits++;
         if(ad.hits > ad.maxHits && ad.level < 3)
         {
            ad.state = "dead";
            if(ad.level == 2)
            {
               audio.play("effects/" + ad.closePath,true,null,5);
            }
            else
            {
               audio.play("effects/" + ad.closePath,false);
            }
         }
         else
         {
            ad.state = "seek";
            audio.play("effects/" + ad.clickPath,false);
         }
      }
   }
}

