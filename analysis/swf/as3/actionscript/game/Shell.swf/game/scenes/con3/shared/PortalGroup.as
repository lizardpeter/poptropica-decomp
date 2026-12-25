package game.scenes.con3.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.scene.template.AudioGroup;
   import game.scenes.con3.Con3Events;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   
   public class PortalGroup extends Group
   {
      
      public static const GROUP_ID:String = "portalGroup";
      
      public var portal:Entity;
      
      public var lightOverlay:Entity;
      
      private var _transitionInHandler:Function;
      
      private var _transitionOutHandler:Function;
      
      private var _closePortalEvent:String;
      
      private var _audioGroup:AudioGroup;
      
      private var _container:DisplayObjectContainer;
      
      private var _events:Con3Events;
      
      private var _group:Scene;
      
      private const FLASH:String = "flash";
      
      public function PortalGroup()
      {
         super();
         super.id = "portalGroup";
      }
      
      public function createPortal(group:Scene, container:DisplayObjectContainer) : void
      {
         _audioGroup = group.getGroupById("audioGroup") as AudioGroup;
         _container = container;
         _group = group;
         _events = new Con3Events();
         var clip:MovieClip = _container["portal"];
         portal = EntityUtils.createMovingTimelineEntity(this,clip);
         portal.add(new Id("portal"));
         var display:Display = portal.get(Display);
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(display.displayObject.ring);
         }
         var lightOverlaySprite:Sprite = new Sprite();
         lightOverlaySprite.mouseEnabled = false;
         lightOverlaySprite.mouseChildren = false;
         lightOverlaySprite.graphics.clear();
         lightOverlaySprite.graphics.beginFill(16777215,1);
         lightOverlaySprite.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         _group.overlayContainer.addChild(lightOverlaySprite);
         display = new Display(lightOverlaySprite);
         display.isStatic = true;
         display.alpha = 0;
         lightOverlay = new Entity();
         lightOverlay.add(new Spatial());
         lightOverlay.add(display);
         lightOverlay.add(new Sleep(true,true));
         lightOverlay.add(new Id("lightOverlay"));
         _group.addEntity(lightOverlay);
      }
      
      public function portalTransitionIn(transitionInHandler:Function, transitionOutHandler:Function, closePortalEvent:String) : void
      {
         _transitionInHandler = transitionInHandler;
         _transitionOutHandler = transitionOutHandler;
         _closePortalEvent = closePortalEvent;
         var timeline:Timeline = portal.get(Timeline);
         Sleep(lightOverlay.get(Sleep)).sleeping = false;
         AudioUtils.play(_group,"effects/electric_zap_03.mp3",1,false);
         AudioUtils.play(_group,"effects/electric_zap_05.mp3",1,false);
         timeline.play();
         timeline.labelReached.add(portalHandler);
      }
      
      private function portalHandler(label:String) : void
      {
         var timeline:Timeline = portal.get(Timeline);
         var tween:Tween = lightOverlay.get(Tween);
         if(!tween)
         {
            tween = new Tween();
            lightOverlay.add(tween);
         }
         var display:Display = lightOverlay.get(Display);
         if(PerformanceUtils.qualityLevel > 60 && label.indexOf("flash") > -1)
         {
            tween.to(display,0.25,{
               "alpha":1,
               "onComplete":overlayOut
            });
         }
         if(label == "start_pull")
         {
            AudioUtils.play(_group,"effects/energy_hum_02_loop.mp3",1,true);
            if(Boolean(_transitionInHandler))
            {
               _transitionInHandler();
            }
         }
         if(label == "check_loop")
         {
            if(!shellApi.checkEvent(_closePortalEvent))
            {
               timeline.gotoAndPlay("loop");
            }
         }
         if(label == "ending")
         {
            timeline.stop();
            AudioUtils.stop(_group,"effects/energy_hum_02_loop.mp3");
            AudioUtils.stop(_group,"effects/electric_zap_03.mp3");
            AudioUtils.stop(_group,"effects/electric_zap_05.mp3");
            if(Boolean(_transitionOutHandler))
            {
               _transitionOutHandler();
            }
         }
      }
      
      private function overlayOut() : void
      {
         var tween:Tween = lightOverlay.get(Tween);
         var display:Display = lightOverlay.get(Display);
         tween.to(display,0.25,{"alpha":0});
      }
      
      private function closePortal() : void
      {
         shellApi.completeEvent("player_through_portal");
      }
   }
}

