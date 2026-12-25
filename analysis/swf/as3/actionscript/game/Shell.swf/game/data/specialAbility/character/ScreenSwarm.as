package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.data.display.SharedBitmapData;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import game.components.specialAbility.ObjectSwarmComponent;
   import game.data.TimedEvent;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.ObjectSwarmSystem;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class ScreenSwarm extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _offsetX:Number = 0;
      
      public var _offsetY:Number = 0;
      
      public var _numObjects:Number = 1;
      
      public var _time:Number = 5;
      
      private var _objects:Array = [];
      
      private var _swarmSystem:ObjectSwarmSystem;
      
      public function ScreenSwarm()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         SceneUtil.lockInput(super.group,true);
         super.loadAsset(_swfPath,loadComplete);
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         var data:SharedBitmapData = null;
         var i:Number = NaN;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         var swarm:ObjectSwarmComponent = null;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(clip);
         var objectEntity:Entity = new Entity();
         var quality:Number = 1;
         _objects = [];
         for(i = 0; i < _numObjects; )
         {
            if(!data)
            {
               data = BitmapUtils.createBitmapData(clip,quality);
            }
            objectEntity = EntityUtils.createSpatialEntity(super.group,BitmapUtils.createBitmapSprite(clip,quality,null,true,0,data),super.entity.get(Display).container);
            xPos = Number(super.entity.get(Spatial).x);
            yPos = Number(super.entity.get(Spatial).y);
            objectEntity.get(Spatial).x = xPos + 500 + _offsetX * i;
            objectEntity.get(Spatial).y = yPos + _offsetY;
            swarm = new ObjectSwarmComponent();
            if(Math.floor(Math.random() * 100 + 1) > 50)
            {
               swarm.isJumper = true;
               swarm.speedY = -Math.floor(Math.random() * 20 + 1);
               swarm.startingY = yPos;
            }
            objectEntity.add(swarm);
            _objects.push(objectEntity);
            i++;
         }
         data = null;
         _swarmSystem = new ObjectSwarmSystem();
         super.group.addSystem(_swarmSystem,2);
         super.setActive(true);
         var timedEvent:TimedEvent = new TimedEvent(_time,1,endSwarm);
         SceneUtil.addTimedEvent(super.group,timedEvent);
      }
      
      private function endSwarm() : void
      {
         var i:Number = NaN;
         SceneUtil.lockInput(super.group,false);
         for(i = 0; i != _numObjects; )
         {
            super.group.removeEntity(_objects[i]);
            i++;
         }
         _objects = null;
         super.group.removeSystem(_swarmSystem);
         super.setActive(false);
      }
   }
}

