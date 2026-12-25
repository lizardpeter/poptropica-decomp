package game.scenes.carnival.ridesNight
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.scenes.carnival.shared.ferrisWheel.FerrisWheelGroup;
   import game.scenes.carnival.shared.ferrisWheel.components.StickToEntity;
   import game.scenes.virusHunter.condoInterior.components.SimpleUpdater;
   import game.scenes.virusHunter.condoInterior.systems.SimpleUpdateSystem;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class ImpGroup extends Group
   {
      
      public const FAST_BEGIN:String = "fast_begin";
      
      public const FAST_END:String = "fast_end";
      
      public const RIDE_SLOWS_BEGIN:String = "ride_slows_begin";
      
      public const RIDE_SLOWS_END:String = "ride_slows_end";
      
      public const SLOW_BEGIN:String = "slow_begin";
      
      public const SLOW_END:String = "slow_end";
      
      public const DUCK_BEGIN:String = "duck_begin";
      
      public const DUCK_END:String = "duck_end";
      
      public const POPUP_BEGIN:String = "popup_begin";
      
      public const POPUP_END:String = "popup_end";
      
      public const PEEKING_BEGIN:String = "peeking_begin";
      
      public const PEEKING_END:String = "peeking_end";
      
      public const POPDOWN_BEGIN:String = "popdown_begin";
      
      public const POPDOWN_END:String = "popdown_end";
      
      public const FALLING_BEGIN:String = "falling_begin";
      
      public const FALLING_END:String = "falling_end";
      
      public const HIT_BEGIN:String = "hit_begin";
      
      public const GROUND_BEGIN:String = "ground_begin";
      
      public const GROUND_END:String = "ground_end";
      
      private const RIDING_STATE:int = 1;
      
      private const DUCKING_STATE:int = 2;
      
      private const PEEKING_STATE:int = 3;
      
      private const POPPING_STATE:int = 4;
      
      private var curState:int;
      
      private var cars:Vector.<Entity>;
      
      private var imp:Entity;
      
      private var impTimeline:Timeline;
      
      private var impSpatial:Spatial;
      
      private var curFerrisIndex:int = 0;
      
      private var ferrisGroup:FerrisWheelGroup;
      
      private var hitContainer:MovieClip;
      
      public var onHitGround:Signal;
      
      private var groundY:Number = 1700;
      
      private var player:Entity;
      
      private var pSpatial:Spatial;
      
      public function ImpGroup()
      {
         super();
         this.onHitGround = new Signal(Entity);
      }
      
      public function init(impClip:MovieClip) : void
      {
         this.ferrisGroup = this.parent.getGroupById("ferrisGroup") as FerrisWheelGroup;
         this.hitContainer = impClip;
         this.player = this.parent.getEntityById("player");
         this.pSpatial = this.player.get(Spatial);
         this.addSystem(new SimpleUpdateSystem(),2);
         this.createImp();
         if(this.ferrisGroup.getRotationVelocity() > 25)
         {
            this.impTimeline.gotoAndPlay("fast_begin");
         }
         else
         {
            this.impTimeline.gotoAndPlay("slow_begin");
         }
         this.curState = 1;
      }
      
      private function createImp() : void
      {
         this.cars = this.ferrisGroup.getSwings();
         var mc:MovieClip = this.hitContainer["imp"];
         this.hitContainer.setChildIndex(mc,mc.parent.numChildren - 1);
         var e:Entity = this.imp = TimelineUtils.convertClip(mc,this,null,null,false);
         this.impTimeline = e.get(Timeline) as Timeline;
         this.impTimeline.labelReached.add(this.onLabel);
         var carSpatial:Spatial = this.cars[0].get(Spatial) as Spatial;
         this.impSpatial = new Spatial(mc.x,mc.y);
         e.add(new Display(mc),Display);
         e.add(this.impSpatial,Spatial);
         e.add(new Sleep(false,true),Sleep);
         e.add(new StickToEntity(this.cars[0],mc.x - carSpatial.x,mc.y - carSpatial.y),StickToEntity);
         e.add(new SimpleUpdater(this.checkPlayer),SimpleUpdater);
         this.curFerrisIndex = 0;
      }
      
      private function checkPlayer(time:Number) : void
      {
         if(this.curState != 1 && this.curState != 3)
         {
            return;
         }
         if(Math.abs(this.pSpatial.x - this.impSpatial.x) > 100)
         {
            return;
         }
         if(Math.abs(this.pSpatial.y - this.impSpatial.y) > 144)
         {
            return;
         }
         if(this.curState == 1)
         {
            this.impTimeline.gotoAndPlay("duck_begin");
            this.curState = 2;
         }
         else if(this.curState == 3)
         {
            this.impTimeline.gotoAndPlay("popdown_begin");
            this.curState = 4;
         }
      }
      
      public function dropImp(onGroundHit:Function = null, baseGround:Number = 1758) : void
      {
         this.impTimeline.gotoAndPlay("falling_begin");
         var motion:Motion = new Motion();
         motion.velocity.y = -50;
         motion.acceleration.y = 800;
         this.imp.add(motion,Motion);
         this.imp.remove(StickToEntity);
         var updater:SimpleUpdater = this.imp.get(SimpleUpdater);
         updater.update = this.checkHitGround;
         if(Boolean(onGroundHit))
         {
            this.onHitGround.addOnce(onGroundHit);
         }
         this.groundY = baseGround - 30;
      }
      
      private function checkHitGround(time:Number) : void
      {
         var spatial:Spatial = this.imp.get(Spatial);
         if(spatial.y > this.groundY)
         {
            this.imp.remove(SimpleUpdater);
            this.imp.remove(Motion);
            this.removeSystemByClass(SimpleUpdateSystem,true);
            this.impTimeline.gotoAndPlay("hit_begin");
         }
      }
      
      private function onLabel(label:String) : void
      {
         if(label == "fast_end")
         {
            this.impTimeline.gotoAndPlay("fast_begin");
         }
         else if(label == "slow_end")
         {
            this.impTimeline.gotoAndPlay("slow_begin");
         }
         else if(label == "falling_end")
         {
            this.impTimeline.gotoAndPlay("falling_begin");
         }
         else if(label == "peeking_end")
         {
            this.impTimeline.gotoAndPlay("popdown_begin");
         }
         else if(label == "duck_end")
         {
            this.impTimeline.gotoAndPlay("popup_begin");
            this.curState = 4;
            this.changeCars();
         }
         else if(label == "popdown_end")
         {
            this.impTimeline.gotoAndPlay("popup_begin");
            this.curState = 4;
            this.changeCars();
         }
         else if(label == "popup_end")
         {
            this.impTimeline.gotoAndPlay("peeking_begin");
            this.curState = 3;
         }
         else if(label == "ride_slows_end")
         {
            this.impTimeline.gotoAndPlay("slow_begin");
         }
         else if(label == "ground_end")
         {
            this.impTimeline.stop();
            this.impTimeline.lock = true;
            this.onHitGround.dispatch(this.imp);
         }
      }
      
      public function changeCars() : void
      {
         if(Math.random() < 0.5)
         {
            if(--this.curFerrisIndex < 0)
            {
               this.curFerrisIndex = this.cars.length - 1;
            }
         }
         else
         {
            this.curFerrisIndex = (this.curFerrisIndex + 1) % this.cars.length;
         }
         var stick:StickToEntity = this.imp.get(StickToEntity);
         stick.entity = this.cars[this.curFerrisIndex];
         stick.entitySpatial = this.cars[this.curFerrisIndex].get(Spatial);
      }
      
      public function slowDown() : void
      {
         this.impTimeline.gotoAndPlay("ride_slows_begin");
         this.curState = 1;
      }
      
      public function popdownImp() : void
      {
         this.impTimeline.gotoAndPlay("popdown_begin");
         this.curState = 4;
      }
      
      public function popupImp() : void
      {
         this.impTimeline.gotoAndPlay("popup_begin");
         this.curState = 4;
      }
      
      public function duckImp() : void
      {
         this.impTimeline.gotoAndPlay("duck_begin");
         this.curState = 2;
      }
      
      public function getImp() : Entity
      {
         return this.imp;
      }
      
      public function setImpCar(i:int) : void
      {
         this.curFerrisIndex = i;
         var stick:StickToEntity = this.imp.get(StickToEntity);
         stick.setEntity(this.cars[i]);
         this.impTimeline.gotoAndPlay("popup_begin");
         this.curState = 4;
      }
   }
}

