package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import flash.display.MovieClip;
   import game.nodes.entity.character.PlayerNode;
   import game.nodes.ui.NavigationArrowNode;
   import game.util.PlatformUtils;
   
   public class NavigationArrowSystem extends ListIteratingSystem
   {
      
      private var _playerNodeList:NodeList;
      
      private var _offset:Number;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function NavigationArrowSystem()
      {
         super(NavigationArrowNode,updateNode);
         super._defaultPriority = 69;
      }
      
      private function updateNode(param1:NavigationArrowNode, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:MovieClip = MovieClip(param1.display.displayObject);
         var _loc8_:PlayerNode = _playerNodeList.head;
         if(_loc4_ != null && _loc8_ != null)
         {
            _loc3_ = PlatformUtils.isMobileOS;
            if(_loc3_)
            {
               if(!(_loc8_.motionControl.moveToTarget && _loc8_.motionControl.inputActive && !_loc8_.motionControl.lockInput && (!_loc8_.characterMotionControl || !_loc8_.characterMotionControl.waitingForRelease)))
               {
                  if(param1.display.alpha > 0)
                  {
                     param1.display.alpha -= 0.2;
                  }
                  else
                  {
                     param1.display.alpha = 0;
                  }
                  return;
               }
               if(param1.display.alpha < 1)
               {
                  param1.display.alpha += 0.2;
               }
               else
               {
                  param1.display.alpha = 1;
               }
            }
            else if(param1.display.alpha == 0)
            {
               param1.cursor._invalidate = true;
            }
            _loc5_ = param1.spatial.x - _shellApi.sceneToGlobal(_loc8_.spatial.x,"x");
            _loc6_ = param1.spatial.y - _shellApi.sceneToGlobal(_loc8_.spatial.y,"y");
            if(isNaN(_offset))
            {
               _offset = 85 * _shellApi.camera.scale;
            }
            _loc7_ = Math.atan(_loc6_ / _loc5_) * 180 / 3.141592653589793;
            _loc9_ = Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_) / 100;
            if(_loc5_ >= 0)
            {
               _loc7_ += 180;
            }
            if(_loc6_ > _offset && Math.abs(_loc5_) < _offset)
            {
               param1.timeline.gotoAndStop("down");
               param1.spatial.rotation = _loc7_;
            }
            else if(_loc6_ < -_offset)
            {
               param1.timeline.gotoAndStop("up");
               param1.spatial.rotation = _loc7_;
            }
            else if(Math.abs(_loc5_) < _offset * 0.25)
            {
               param1.timeline.gotoAndStop("none");
               param1.spatial.rotation = _loc7_;
            }
            else
            {
               param1.timeline.gotoAndStop("side");
               if(_loc5_ >= 0)
               {
                  param1.spatial.rotation = 180;
               }
               else
               {
                  param1.spatial.rotation = 0;
               }
            }
            if(_loc4_.base != null)
            {
               if(_loc9_ > 7)
               {
                  _loc9_ = 7;
               }
               _loc4_.base.scaleX = _loc9_;
            }
            if(param1.input.offscreen)
            {
               param1.display.visible = false;
            }
            else if(!param1.display.visible)
            {
               param1.display.visible = true;
               param1.spatial.x = param1.input.target.x;
               param1.spatial.y = param1.input.target.y;
            }
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _playerNodeList = param1.getNodeList(PlayerNode);
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(NavigationArrowNode);
         param1.releaseNodeList(PlayerNode);
         _playerNodeList = null;
         super.removeFromEngine(param1);
      }
   }
}

