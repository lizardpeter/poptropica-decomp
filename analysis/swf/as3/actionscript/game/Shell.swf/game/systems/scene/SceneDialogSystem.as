package game.systems.scene
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.nodes.CameraNode;
   import game.components.entity.Dialog;
   import game.components.ui.WordBalloon;
   import game.nodes.scene.SceneDialogNode;
   import game.nodes.ui.WordBalloonNode;
   import game.systems.GameSystem;
   
   public class SceneDialogSystem extends GameSystem
   {
      
      public static const SPEAKER_MAX_VELX:int = 100;
      
      private var _speakerNodes:NodeList;
      
      private var _cameraNodes:NodeList;
      
      private var _cameraNode:CameraNode;
      
      private var _zoomIn:Boolean;
      
      private var _zoomChanged:Boolean = false;
      
      private var _zoomWait:Number = 0;
      
      private var _defaultZoomRate:Number;
      
      private var _defaultZoomTarget:Number;
      
      private var ZOOM_OUT_WAIT_TIME:Number = 1;
      
      private var ZOOM_IN_SCALE:Number = 1.5;
      
      public function SceneDialogSystem()
      {
         super(WordBalloonNode,updateNode,nodeAdded,nodeRemoved);
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _speakerNodes = param1.getNodeList(SceneDialogNode);
         _cameraNodes = param1.getNodeList(CameraNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         super.removeFromEngine(param1);
         param1.releaseNodeList(SceneDialogNode);
         _speakerNodes = null;
      }
      
      override public function update(param1:Number) : void
      {
         super.update(param1);
         if(_zoomChanged)
         {
            _zoomWait -= param1;
            if(_zoomWait <= 0)
            {
               doZoom();
            }
         }
      }
      
      private function updateNode(param1:WordBalloonNode, param2:Number) : void
      {
         var _loc5_:SceneDialogNode = null;
         var _loc3_:Entity = null;
         var _loc4_:Dialog = null;
         var _loc6_:WordBalloon = param1.wordBalloon;
         if(!_loc6_.speak && _loc6_.lifespan != 0)
         {
            _loc5_ = _speakerNodes.head;
            if(_loc5_)
            {
               if(Math.abs(_loc5_.motion.velocity.x) > 100)
               {
                  if(_loc6_.dialogData.type == "question")
                  {
                     _loc6_.suppressEventTrigger = true;
                     _loc6_.lifespan = 0;
                     _loc5_.dialog.speaking = false;
                     _loc5_.dialog.initiated = false;
                     if(_loc6_.answer)
                     {
                        _loc3_ = param1.entity.group.getEntityById(_loc6_.answer.entityID);
                        if(_loc3_)
                        {
                           _loc4_ = _loc3_.get(Dialog);
                           if(_loc4_)
                           {
                              _loc4_.initiated = false;
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function nodeAdded(param1:WordBalloonNode) : void
      {
      }
      
      private function nodeRemoved(param1:WordBalloonNode) : void
      {
      }
      
      private function doZoom() : void
      {
         _zoomChanged = false;
         _cameraNode = _cameraNodes.head;
         if(_cameraNode)
         {
            if(_zoomIn)
            {
               if(_cameraNode.camera.scaleTarget != ZOOM_IN_SCALE)
               {
                  _defaultZoomTarget = _cameraNode.camera.scaleTarget;
                  _cameraNode.camera.scaleTarget = ZOOM_IN_SCALE;
               }
            }
            else
            {
               _cameraNode.camera.scaleTarget = _defaultZoomTarget;
            }
         }
      }
   }
}

