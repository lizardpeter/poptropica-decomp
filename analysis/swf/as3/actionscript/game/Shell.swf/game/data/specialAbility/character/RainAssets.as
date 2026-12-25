package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Scene;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ExternalImage;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.Rotate;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.RotateVelocity;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.PointZone;
   
   public class RainAssets extends SpecialAbility
   {
      
      public var required:Array = [["swfPath","swfPaths"],"particleClass"];
      
      public var _particleClass:Class;
      
      public var _swfPath:String;
      
      public var _swfPaths:Array;
      
      public var _speed:Number = 400;
      
      public var _scaleMin:Number = 1;
      
      public var _scaleMax:Number = 1;
      
      public var _doRotation:Boolean = false;
      
      public var _duration:Number = 0;
      
      private var _assetClips:Array;
      
      private var _emitters:Array;
      
      private var _reinitEmitters:Boolean = false;
      
      public function RainAssets()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive)
         {
            if(_swfPath)
            {
               _swfPaths = [_swfPath];
            }
            super.setActive(true);
            _reinitEmitters = false;
            _assetClips = [];
            _emitters = [];
            if(_duration != 0)
            {
               MotionUtils.zeroMotion(super.entity);
               CharUtils.stateDrivenOff(super.entity);
               SceneUtil.lockInput(super.group);
            }
            super.loadAssets(_swfPaths,loadComplete);
         }
      }
      
      private function loadComplete() : void
      {
         var i:Number = NaN;
         var rain:Object = null;
         var emitterEntity:Entity = null;
         var box:Rectangle = new Rectangle(0,-400,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         var startVelocity:Point = new Point(200,0);
         for(i = 0; i < _swfPaths.length; )
         {
            rain = new _particleClass();
            rain.init(box);
            rain.addInitializer(new ChooseInitializer([new ExternalImage(super.shellApi.assetPrefix + _swfPaths[i])]));
            rain.addInitializer(new Velocity(new PointZone(startVelocity)));
            rain.addInitializer(new ScaleImageInit(_scaleMin,_scaleMax));
            rain.addAction(new Move());
            rain.addAction(new Accelerate(0,_speed));
            rain.addPins(super.shellApi);
            if(_doRotation)
            {
               rain.addInitializer(new RotateVelocity(-5,-10));
               rain.addAction(new Rotate());
            }
            emitterEntity = EmitterCreator.create(super.group,Scene(super.group).overlayContainer,rain as Emitter2D);
            _emitters.push(emitterEntity);
            i++;
         }
         actionCall("now_actions");
         if(_duration != 0)
         {
            SceneUtil.addTimedEvent(super.group,new TimedEvent(_duration,1,endRain));
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var display:DisplayObject = null;
         var emit:Emitter = null;
         var i:int = 0;
         if(super.shellApi.sceneManager.currentScene.paused)
         {
            for(i = 0; i < _emitters.length; )
            {
               display = _emitters[i].get(Display).displayObject;
               display.alpha = 0;
               emit = _emitters[i].get(Emitter);
               emit.pause = true;
               i++;
            }
            _reinitEmitters = true;
         }
         else if(_reinitEmitters)
         {
            for(i = 0; i < _emitters.length; )
            {
               display = _emitters[i].get(Display).displayObject;
               display.alpha = 1;
               emit = _emitters[i].get(Emitter);
               emit.resume = true;
               i++;
            }
            _reinitEmitters = false;
         }
      }
      
      private function endRain() : void
      {
         super.setActive(false);
         if(_duration != 0)
         {
            SceneUtil.lockInput(super.group,false);
         }
         removeEntities();
      }
      
      private function removeEntities() : void
      {
         var i:Number = NaN;
         if(_emitters)
         {
            for(i = 0; i < _emitters.length; )
            {
               super.group.removeEntity(_emitters[i]);
               i++;
            }
         }
      }
      
      override public function removeSpecial(node:SpecialAbilityNode) : void
      {
         removeEntities();
         super.removeSpecial(node);
      }
   }
}

