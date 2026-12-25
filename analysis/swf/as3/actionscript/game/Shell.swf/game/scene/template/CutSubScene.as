package game.scene.template
{
   import ash.core.Entity;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.TimelineUtils;
   
   public class CutSubScene extends DisplayGroup
   {
      
      protected var _sceneClip:MovieClip;
      
      protected var _charContainer:DisplayObjectContainer;
      
      protected var _destroyOnComplete:Boolean;
      
      protected var _autoBitmap:Boolean;
      
      protected var _subSceneEntity:Entity;
      
      protected var _nextSubScene:CutSubScene;
      
      protected var _completeHandler:Function;
      
      public function CutSubScene(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         setup(_sceneClip,_nextSubScene,_completeHandler,_destroyOnComplete,_autoBitmap);
         super.groupReady();
      }
      
      public function setup(param1:MovieClip, param2:CutSubScene = null, param3:Function = null, param4:Boolean = true, param5:Boolean = true) : void
      {
         _sceneClip = param1;
         _nextSubScene = param2;
         _completeHandler = param3;
         _destroyOnComplete = param4;
         _sceneClip.parent.removeChild(_sceneClip);
         _sceneClip.gotoAndStop(1);
         _subSceneEntity = setupTimelines(_sceneClip);
         _subSceneEntity.add(new Sleep(true,true));
         if(param5)
         {
            setupBitmapping(_sceneClip);
         }
      }
      
      protected function setupTimelines(param1:DisplayObjectContainer) : Entity
      {
         return TimelineUtils.convertAllClips(param1,null,this,false);
      }
      
      protected function setupBitmapping(param1:DisplayObjectContainer, param2:Number = NaN) : void
      {
         if(isNaN(param2))
         {
            param2 = PerformanceUtils.defaultBitmapQuality;
         }
         this.convertContainer(param1,param2);
      }
      
      public function setupCharacter(param1:Entity, param2:DisplayObjectContainer) : void
      {
         _charContainer = param2;
         DisplayUtils.removeAllChildren(_charContainer);
         EntityUtils.getDisplay(param1).setContainer(_charContainer);
      }
      
      public function start(param1:String = "") : void
      {
         (super.parent as DisplayGroup).groupContainer.addChild(_sceneClip);
         if(_subSceneEntity)
         {
            (_subSceneEntity.get(Sleep) as Sleep).sleeping = false;
         }
         var _loc2_:Timeline = _subSceneEntity.get(Timeline);
         _loc2_.handleLabel("ending",ending);
         TimelineUtils.playAll(_subSceneEntity);
      }
      
      protected function onLabelHandler() : void
      {
      }
      
      public function ending() : void
      {
         (super.parent as DisplayGroup).groupContainer.removeChild(_sceneClip);
         TimelineUtils.stopAll(_subSceneEntity);
         if(_charContainer)
         {
            DisplayUtils.removeAllChildren(_charContainer);
         }
         if(_completeHandler != null)
         {
            _completeHandler(this,_nextSubScene);
         }
         else if(_nextSubScene != null)
         {
            _nextSubScene.start();
         }
         if(_destroyOnComplete)
         {
            super.parent.removeGroup(this,true);
         }
         else
         {
            (_subSceneEntity.get(Sleep) as Sleep).sleeping = true;
         }
      }
      
      public function get subSceneEntity() : Entity
      {
         return _subSceneEntity;
      }
      
      public function get sceneClip() : MovieClip
      {
         return _sceneClip;
      }
      
      public function set destroyOnComplete(param1:Boolean) : void
      {
         _destroyOnComplete = param1;
      }
   }
}

