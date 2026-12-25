package game.systems.scene
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.data.display.BitmapWrapper;
   import game.nodes.scene.RainRandomClipsNode;
   import game.scene.template.GameScene;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   
   public class RainRandomClipsSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _scene:GameScene;
      
      private var _hitContainer:DisplayObjectContainer;
      
      private var _frequency:int = 10;
      
      private var _speed:int = 900;
      
      private var _counter:int = 0;
      
      private var _rainClips:Vector.<BitmapWrapper> = new Vector.<BitmapWrapper>();
      
      private var _fallingClips:Vector.<Entity> = new Vector.<Entity>();
      
      private var _fallingBitmaps:Vector.<BitmapWrapper> = new Vector.<BitmapWrapper>();
      
      private var _removeSceneClips:Boolean = true;
      
      public function RainRandomClipsSystem(scene:GameScene, frequency:int = 10, speed:int = 900, removeSceneClips:* = true)
      {
         var i:int = 0;
         var clip:DisplayObject = null;
         var bitmapWrapper:BitmapWrapper = null;
         super();
         super._defaultPriority = 114;
         _scene = scene;
         _hitContainer = _scene.hitContainer;
         if(frequency > 0)
         {
            _frequency = frequency;
         }
         if(speed > 0)
         {
            _speed = speed;
         }
         if(removeSceneClips == false)
         {
            _removeSceneClips = removeSceneClips;
         }
         for(i = _hitContainer.numChildren - 1; i != -1; )
         {
            clip = _hitContainer.getChildAt(i);
            if(clip.name.substr(0,4) == "rain")
            {
               bitmapWrapper = DisplayUtils.convertToBitmapSprite(clip);
               _rainClips.push(bitmapWrapper);
            }
            i--;
         }
      }
      
      override public function update(time:Number) : void
      {
         var node:* = null;
         var i:int = 0;
         var entity:Entity = null;
         var num:int = 0;
         var bitmapWrapper:BitmapWrapper = null;
         if(_fallingClips.length != 0)
         {
            for(i = _fallingClips.length - 1; i != -1; )
            {
               entity = _fallingClips[i];
               if(entity.get(Spatial).y >= _scene.shellApi.globalToScene(0,"y") + _scene.shellApi.viewportHeight)
               {
                  _scene.removeEntity(entity);
                  _fallingClips.splice(i,1);
                  _fallingBitmaps[i].destroy(false);
                  _fallingBitmaps.splice(i,1);
               }
               i--;
            }
         }
         _counter++;
         if(_counter == _frequency)
         {
            _counter = 0;
            num = Math.floor(_rainClips.length * Math.random());
            bitmapWrapper = _rainClips[num].duplicate();
            entity = EntityUtils.createMovingEntity(_scene,bitmapWrapper.sprite,_hitContainer);
            entity.get(Motion).velocity.y = _speed;
            entity.get(Spatial).x = _scene.shellApi.globalToScene(0,"x") + _scene.shellApi.viewportWidth * Math.random();
            entity.get(Spatial).y = _scene.shellApi.globalToScene(0,"y");
            _fallingClips.push(entity);
            _fallingBitmaps.push(bitmapWrapper);
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _nodes = systemManager.getNodeList(RainRandomClipsNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var i:int = 0;
         var entity:Entity = null;
         systemManager.releaseNodeList(RainRandomClipsNode);
         _nodes = null;
         if(_removeSceneClips)
         {
            for(i = _rainClips.length - 1; i != -1; )
            {
               _rainClips[i].destroy(true);
               _rainClips.splice(i,1);
               i--;
            }
            for(i = _fallingClips.length - 1; i != -1; )
            {
               _scene.removeEntity(_fallingClips[i]);
               _fallingClips.splice(i,1);
               _fallingBitmaps[i].destroy(true);
               _fallingBitmaps.splice(i,1);
               i--;
            }
         }
         else
         {
            for(i = _fallingClips.length - 1; i != -1; )
            {
               entity = _fallingClips[i];
               entity.get(Spatial).y = _scene.sceneData.cameraLimits.height + entity.get(Spatial).height * 2;
               i--;
            }
         }
      }
   }
}

