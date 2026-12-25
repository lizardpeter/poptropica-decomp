package game.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Id;
   import engine.managers.SoundManager;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import game.components.entity.Sleep;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   
   public class PerformanceMonitorSystem extends System
   {
      
      private var unmuteWhenActive:Boolean = false;
      
      private var _totalFrameChecks:int = 0;
      
      private var _totalFrameTime:Number = 0;
      
      private var _applicationActive:Boolean = true;
      
      private var _container:DisplayObjectContainer;
      
      private var _systemManager:Engine;
      
      public var showEntityCount:Boolean = false;
      
      public var showEntityDetails:Boolean = false;
      
      public var _lastEntityTotal:int = 0;
      
      [Inject]
      public var soundManager:SoundManager;
      
      public function PerformanceMonitorSystem(param1:DisplayObjectContainer)
      {
         super();
         _container = param1;
         _container.addEventListener("activate",handleActivate);
         _container.addEventListener("deactivate",handleDeactivate);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Entity = null;
         var _loc7_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc8_:uint = 0;
         if(_applicationActive)
         {
            _totalFrameChecks = _totalFrameChecks + 1;
            _totalFrameTime += param1;
         }
         if(this.showEntityCount)
         {
            if(_lastEntityTotal != _systemManager.entities.length)
            {
               _lastEntityTotal = _systemManager.entities.length;
               _loc2_ = 0;
               _loc5_ = 0;
               _loc7_ = [];
               _loc3_ = [];
               _loc4_ = [];
               _loc8_ = 0;
               while(_loc8_ < _systemManager.entities.length)
               {
                  _loc6_ = _systemManager.entities[_loc8_];
                  if(EntityUtils.sleeping(_loc6_))
                  {
                     _loc2_++;
                     if(_loc6_.get(Id))
                     {
                        _loc7_.push(_loc6_.get(Id).id);
                     }
                     else
                     {
                        _loc7_.push(_loc6_.name);
                     }
                  }
                  else
                  {
                     _loc5_++;
                     if(_loc6_.get(Id))
                     {
                        _loc3_.push(_loc6_.get(Id).id);
                     }
                     else
                     {
                        _loc3_.push(_loc6_.name);
                     }
                  }
                  if(_loc6_.get(Sleep))
                  {
                     if(_loc6_.get(Id))
                     {
                        _loc4_.push(_loc6_.get(Id).id);
                     }
                     else
                     {
                        _loc4_.push(_loc6_.name);
                     }
                  }
                  _loc8_++;
               }
               super.group.shellApi.log("total entities : " + _systemManager.entities.length + "\ntotal sleeping : " + _loc2_ + "\ntotal awake : " + _loc5_ + "\n\n*** entities sleeping ***\n" + _loc7_ + "\n\n*** entities awake ***\n" + _loc3_ + "\n\n*** entities with Sleep component ***\n" + _loc4_);
            }
         }
      }
      
      public function handleActivate(param1:Event = null) : void
      {
         trace("PerformanceMonitorSystem :: activate");
         _applicationActive = true;
         if(PlatformUtils.isMobileOS)
         {
            _container.stage.frameRate = 60;
            _container.stage.quality = "best";
            if(this.unmuteWhenActive)
            {
               this.unmuteWhenActive = false;
               this.soundManager.muteMixer(false);
            }
         }
      }
      
      private function handleDeactivate(param1:Event) : void
      {
         trace("PerformanceMonitorSystem :: deactivate");
         _applicationActive = false;
         if(PlatformUtils.isMobileOS)
         {
            _container.stage.quality = "low";
            _container.stage.frameRate = 1;
            if(this.soundManager.mixerVolume != 0)
            {
               this.unmuteWhenActive = true;
               this.soundManager.muteMixer(true);
            }
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _systemManager = param1;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _container.removeEventListener("activate",handleActivate);
         _container.removeEventListener("deactivate",handleDeactivate);
         super.removeFromEngine(param1);
      }
      
      public function get averageFrameRate() : Number
      {
         if(_totalFrameChecks != 0)
         {
            return 1 / (_totalFrameTime / _totalFrameChecks);
         }
         return 0;
      }
   }
}

