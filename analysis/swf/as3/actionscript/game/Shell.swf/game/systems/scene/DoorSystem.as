package game.systems.scene
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.components.Display;
   import game.components.hit.Door;
   import game.data.scene.DoorData;
   import game.nodes.entity.collider.PlayerCollisionNode;
   import game.nodes.scene.DoorNode;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   
   public class DoorSystem extends System
   {
      
      public static const PREVIOUS_SCENE:String = "previousScene";
      
      private var _nodes:NodeList;
      
      private var _colliders:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function DoorSystem()
      {
         super();
         super._defaultPriority = 114;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:DoorNode = null;
         var _loc4_:PlayerCollisionNode = null;
         var _loc3_:Display = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               if(!_loc2_.hit.opened)
               {
                  _loc4_ = _colliders.head;
                  if(_loc4_)
                  {
                     if(_loc2_.hit.data.openOnHit && !_loc2_.hit.hitOpened)
                     {
                        _loc3_ = _loc4_.display;
                        if(_loc3_.displayObject.hitTestObject(_loc2_.display.displayObject))
                        {
                           _loc2_.hit.open = true;
                        }
                     }
                  }
                  if(_loc2_.hit.open)
                  {
                     _loc2_.hit.open = false;
                     _loc2_.hit.opened = true;
                     openDoor(_loc2_.entity);
                     _loc4_.motionControl.lockInput = true;
                     _loc4_.motionControl.moveToTarget = false;
                     return;
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         var _loc2_:DoorNode = null;
         _nodes = param1.getNodeList(DoorNode);
         _colliders = param1.getNodeList(PlayerCollisionNode);
         _nodes.nodeAdded.add(nodeAdded);
         _nodes.nodeRemoved.add(nodeRemoved);
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            nodeAdded(_loc2_);
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(DoorNode);
         param1.releaseNodeList(PlayerCollisionNode);
         _nodes = null;
         _colliders = null;
      }
      
      private function nodeAdded(param1:DoorNode) : void
      {
         param1.sceneInteraction.reached.add(doorReached);
      }
      
      private function nodeRemoved(param1:DoorNode) : void
      {
         param1.sceneInteraction.reached.remove(doorReached);
      }
      
      protected function doorReached(param1:Entity, param2:Entity) : void
      {
         var _loc3_:Door = param2.get(Door);
         _loc3_.open = true;
      }
      
      public function openDoor(param1:Entity) : void
      {
         var _loc2_:Door = param1.get(Door);
         _loc2_.opening.dispatch(param1);
         var _loc4_:DoorData = _loc2_.data;
         var _loc3_:Audio = param1.get(Audio);
         if(_loc3_ != null)
         {
            _loc3_.playCurrentAction("doorOpened");
         }
         if(_loc4_.connectingSceneDoors)
         {
            _shellApi.sceneManager.connectingSceneDoors = _loc4_.connectingSceneDoors;
         }
         if(_loc4_.destinationScene != null)
         {
            loadNextScene(_loc4_);
         }
      }
      
      protected function loadNextScene(param1:DoorData) : void
      {
         var _loc5_:String = param1.destinationScene;
         var _loc3_:Number = param1.destinationSceneX;
         var _loc2_:Number = param1.destinationSceneY;
         var _loc6_:String = param1.destinationSceneDirection;
         if(_loc5_.indexOf("previousScene") > -1)
         {
            _loc5_ = _shellApi.sceneManager.previousScene;
            _loc3_ = _shellApi.sceneManager.previousSceneX;
            _loc2_ = _shellApi.sceneManager.previousSceneY;
            _loc6_ = _shellApi.sceneManager.previousSceneDirection;
         }
         var _loc4_:Class = ClassUtils.getClassByName(_loc5_);
         if(_loc4_ != null)
         {
            _shellApi.loadScene(ClassUtils.getClassByName(_loc5_),_loc3_,_loc2_,_loc6_);
         }
         else
         {
            trace(this,":: ERROR :: loadNextScene() : Class specified by destinationScene was not found.");
         }
      }
   }
}

