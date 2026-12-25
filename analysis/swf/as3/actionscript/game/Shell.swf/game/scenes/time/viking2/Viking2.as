package game.scenes.time.viking2
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.part.SkinPart;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.viking.Viking;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   
   public class Viking2 extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var torchLightBlackness:Entity;
      
      private var torchLight:Entity;
      
      private var caveTimelimit:Number = 28;
      
      private var tEvents:TimeEvents;
      
      private var torch:Entity;
      
      public function Viking2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/viking2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         tEvents = super.events as TimeEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         setupTorchLight();
         setupEndingZones();
         placeTimeDeviceButton();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "resetTorch")
         {
            Tween(torchLightBlackness.get(Tween)).pauseAllTweens(true);
            torchLightBlackness.get(Display).alpha = 0;
            torchLight.get(Display).alpha = 0.4;
         }
         if(event == "killedTorch")
         {
            super.shellApi.loadScene(Viking,2431,725);
            CharUtils.lockControls(player,false,false);
         }
      }
      
      private function setupTorchLight() : void
      {
         torchLightBlackness = EntityUtils.createSpatialEntity(this,_hitContainer["blackness"]);
         torchLightBlackness.get(Display).alpha = 0;
         torchLight = EntityUtils.createSpatialEntity(this,_hitContainer["torchLight"]);
         torchLight.get(Display).alpha = 0.4;
         lightFollow(torchLight);
         _hitContainer.setChildIndex(Display(torchLightBlackness.get(Display)).displayObject,_hitContainer.numChildren - 1);
         _hitContainer.setChildIndex(Display(torchLight.get(Display)).displayObject,_hitContainer.numChildren - 1);
         _hitContainer.setChildIndex(_hitContainer["torch"],_hitContainer.numChildren - 1);
         SkinUtils.setSkinPart(player,"item","torch",false,startDarkening);
         torch = SkinUtils.getSkinPartEntity(player,"item");
      }
      
      private function lightFollow(entity:Entity) : void
      {
         var follow:FollowTarget = new FollowTarget(shellApi.player.get(Spatial),1);
         follow.properties = new <String>["x","y"];
         follow.offset = new Point(0,0);
         entity.add(follow);
      }
      
      private function startDarkening(part:SkinPart) : void
      {
         var flame:MovieClip = null;
         var tween:Tween = new Tween();
         torchLightBlackness.add(tween);
         tween.to(torchLightBlackness.get(Display),caveTimelimit,{
            "alpha":1,
            "ease":Quad.easeIn,
            "onComplete":outOfTime
         });
         tween.to(torchLight.get(Display),caveTimelimit,{
            "alpha":1,
            "ease":Quad.easeIn
         });
         if(torch)
         {
            flame = MovieClip(torch.get(Display).displayObject)["active_obj"]["flame"];
            flame.scaleX = flame.scaleY = 1.5;
            tween.to(flame,caveTimelimit * 1.2,{
               "scaleX":0,
               "scaleY":0,
               "ease":Quad.easeIn
            });
         }
      }
      
      private function outOfTime() : void
      {
         shellApi.triggerEvent("torch_burnout");
         Dialog(player.get(Dialog)).sayById("burnout");
         torchLightBlackness.get(Display).alpha = 1;
         torchLight.get(Display).alpha = 1;
         CharUtils.lockControls(player,true,true);
      }
      
      private function fellInWater(zoneId:String, characterId:String) : void
      {
         shellApi.triggerEvent("torch_wet");
         Dialog(player.get(Dialog)).sayById("wetTorch");
         Tween(torchLightBlackness.get(Tween)).pauseAllTweens(true);
         torchLightBlackness.get(Display).alpha = 1;
         torchLight.get(Display).alpha = 1;
         var torchResetZone:Zone = getEntityById("zone2").get(Zone);
         torchResetZone.entered.remove(stopDarkening);
         CharUtils.lockControls(player,true,true);
      }
      
      private function stopDarkening(zoneId:String, characterId:String) : void
      {
         shellApi.triggerEvent("resetTorch");
      }
      
      private function setupEndingZones() : void
      {
         var torchResetZone:Zone = getEntityById("zone2").get(Zone);
         torchResetZone.entered.add(stopDarkening);
         var torchDrownZone:Zone = getEntityById("zone1").get(Zone);
         torchDrownZone.entered.addOnce(fellInWater);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

