package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.VelocityListener;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.entity.EmitterCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.ConfettiBlast;
   import game.systems.motion.VelocityListenerSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class BirthdayHat extends SpecialAbility
   {
      
      public var _partType:String;
      
      private var partEntity:Entity;
      
      private var partClip:MovieClip;
      
      private var activeobj:Entity;
      
      private var timeline:Timeline;
      
      private var timelineMC:MovieClip;
      
      private var isOpen:Boolean = false;
      
      private var _emitter:Object;
      
      private var _emitterEntity:Entity;
      
      public function BirthdayHat()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var velocityListener:* = null;
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(_partType && !super.data.isActive)
         {
            if(isOpen)
            {
               doClose();
            }
            else
            {
               doOpen();
               addParticles();
            }
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         node.entity.remove(VelocityListener);
      }
      
      private function doOpen() : void
      {
         super.setActive(true);
         timeline.gotoAndPlay("open");
         timeline.handleLabel("close",openComplete);
      }
      
      private function openComplete() : void
      {
         timeline.stop();
         isOpen = true;
         super.setActive(false);
      }
      
      private function doClose() : void
      {
         super.setActive(true);
         timeline.gotoAndPlay("close");
         timeline.handleLabel("ending",closeComplete);
      }
      
      private function closeComplete() : void
      {
         timeline.stop();
         isOpen = false;
         super.setActive(false);
      }
      
      private function addParticles() : void
      {
         _emitter = new ConfettiBlast();
         _emitter.init();
         var container:DisplayObjectContainer = super.entity.get(Display).container;
         var charspatial:Spatial = super.entity.get(Spatial);
         var xPos:Number = charspatial.x;
         var yPos:Number = charspatial.y - 130;
         _emitterEntity = EmitterCreator.create(group,container,_emitter as Emitter2D,xPos,yPos);
      }
      
      public function velocityUpdate(velocityPoint:Point) : void
      {
         if(velocityPoint.x > 0)
         {
            activeobj.get(TimelineClip).mc.scaleX = -1;
         }
         else if(velocityPoint.x < 0)
         {
            activeobj.get(TimelineClip).mc.scaleX = 1;
         }
      }
   }
}

