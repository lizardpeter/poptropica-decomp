package game.scenes.time.graff
{
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.motion.Threshold;
   import game.data.WaveMotionData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.graff.components.MovingHazard;
   import game.scenes.time.graff.systems.MovingHazardSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.MotionUtils;
   
   public class Graff extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var porcupineHit:Entity;
      
      private var porcupineHit2:Entity;
      
      private var _events:TimeEvents;
      
      public function Graff()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/graff/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         super.addSystem(new ThresholdSystem(),2);
         super.addSystem(new WaveMotionSystem());
         _events = super.events as TimeEvents;
         if(super.shellApi.checkItemUsedUp("declaration"))
         {
            hideNpc();
         }
         setupPorcupines();
         placeTimeDeviceButton();
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function hideNpc() : void
      {
         var char:Entity = super.getEntityById("char1");
         removeEntity(char);
      }
      
      private function setupPorcupines() : void
      {
         MovingHazardSystem(addSystem(new MovingHazardSystem(),2));
         porcupineHit = super.getEntityById("porcupineHit1");
         var movingHaz:MovingHazard = new MovingHazard();
         movingHaz.visible = super.getEntityById("porc1");
         movingHaz.leftThreshHold = 1700;
         movingHaz.rightThreshHold = 2400;
         porcupineHit.add(new Motion());
         porcupineHit.get(Motion).velocity = new Point(110,0);
         porcupineHit.add(new Threshold("x",">"));
         porcupineHit.add(movingHaz);
         MotionUtils.addWaveMotion(porcupineHit,new WaveMotionData("y",1.5,50),this);
         porcupineHit2 = super.getEntityById("porcupineHit2");
         var movingHaz2:MovingHazard = new MovingHazard();
         movingHaz2.visible = super.getEntityById("porc2");
         movingHaz2.leftThreshHold = 2900;
         movingHaz2.rightThreshHold = 3600;
         porcupineHit2.add(new Motion());
         porcupineHit2.get(Motion).velocity = new Point(110,0);
         porcupineHit2.add(new Threshold("x",">"));
         porcupineHit2.add(movingHaz2);
         MotionUtils.addWaveMotion(porcupineHit2,new WaveMotionData("y",1.5,50),this);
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

