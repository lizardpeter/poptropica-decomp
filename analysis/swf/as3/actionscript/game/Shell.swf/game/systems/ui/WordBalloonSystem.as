package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.OwningGroup;
   import engine.components.SpatialOffset;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.character.Talk;
   import game.components.motion.Edge;
   import game.data.scene.characterDialog.DialogData;
   import game.nodes.ui.WordBalloonNode;
   import game.systems.GameSystem;
   import game.ui.characterDialog.DialogTriggerDelegate;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class WordBalloonSystem extends GameSystem
   {
      
      public var dialogComplete:Signal;
      
      public var dialogTriggerDelegate:DialogTriggerDelegate;
      
      public function WordBalloonSystem()
      {
         super(WordBalloonNode,updateNode,addNode,removeNode);
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         dialogComplete = new Signal(DialogData);
         super.addToEngine(param1);
      }
      
      private function addNode(param1:WordBalloonNode) : void
      {
         if(param1.wordBalloon.dialogData.triggerEvent && param1.wordBalloon.dialogData.triggerEvent.triggerFirst)
         {
            if(dialogTriggerDelegate)
            {
               dialogTriggerDelegate.handleDialogTriggerEvent(param1.wordBalloon.dialogData);
            }
         }
      }
      
      private function removeNode(param1:WordBalloonNode) : void
      {
         var _loc3_:Audio = null;
         var _loc4_:String = null;
         param1.wordBalloon.removed.removeAll();
         stopTalkAnimation(param1);
         var _loc2_:Dialog = param1.parent.parent.get(Dialog);
         if(_loc2_ != null)
         {
            _loc2_.speaking = false;
            _loc3_ = param1.parent.parent.get(Audio);
            if(_loc3_ != null && param1.groupSpatialOffset == null)
            {
               _loc4_ = param1.wordBalloon.dialogData.audioUrl;
               if(_loc4_ != null)
               {
                  _loc3_.stop("speech/" + _loc4_);
               }
            }
         }
      }
      
      private function updateNode(param1:WordBalloonNode, param2:Number) : void
      {
         var _loc3_:Dialog = null;
         var _loc5_:Group = null;
         var _loc4_:Entity = null;
         if(!param1.wordBalloon.dialogData.waitingToStart)
         {
            if(!param1.wordBalloon.started)
            {
               startDialog(param1);
            }
            this.position(param1,param2);
            if(!isNaN(param1.wordBalloon.lifespan))
            {
               if(param1.wordBalloon.lifespan > 0)
               {
                  if(param1.spatial.scaleX != 1)
                  {
                     if(param1.spatial.scaleX < 1)
                     {
                        param1.spatial.scaleX += 8 * param2;
                        param1.spatial.scaleY += 8 * param2;
                        if(param1.spatial.scaleX > 1)
                        {
                           param1.spatial.scaleX = 1;
                           param1.spatial.scaleY = 1;
                        }
                     }
                  }
                  param1.wordBalloon.lifespan -= param2;
               }
               else if(param1.spatial.scaleX > 0)
               {
                  param1.spatial.scaleX -= 8 * param2;
                  param1.spatial.scaleY -= 8 * param2;
                  if(param1.spatial.scaleX < 0)
                  {
                     param1.spatial.scaleX = 0;
                     param1.spatial.scaleY = 0;
                  }
                  stopTalkAnimation(param1);
               }
               else
               {
                  if(!param1.wordBalloon.suppressEventTrigger)
                  {
                     if(param1.wordBalloon.dialogData.triggerEvent != null && !param1.wordBalloon.dialogData.triggerEvent.triggerFirst)
                     {
                        if(dialogTriggerDelegate)
                        {
                           dialogTriggerDelegate.handleDialogTriggerEvent(param1.wordBalloon.dialogData);
                        }
                     }
                     dialogComplete.dispatch(param1.wordBalloon.dialogData);
                  }
                  if(param1.wordBalloon.speak)
                  {
                     _loc3_ = param1.parent.parent.get(Dialog);
                     _loc3_.complete.dispatch(param1.wordBalloon.dialogData);
                     _loc3_.speaking = false;
                     if(!param1.parent.parent.sleeping && param1.wordBalloon.dialogData.link != null)
                     {
                        if(DataUtils.validString(param1.wordBalloon.dialogData.linkEntityId))
                        {
                           _loc5_ = param1.parent.parent.get(OwningGroup).group;
                           _loc4_ = _loc5_.getEntityById(param1.wordBalloon.dialogData.linkEntityId);
                           if(_loc4_)
                           {
                              _loc3_ = _loc4_.get(Dialog);
                              if(_loc3_ == null)
                              {
                                 _loc3_ = param1.parent.parent.get(Dialog);
                              }
                              else
                              {
                                 trace("Error :: WordBalloonSystem :: Linked dialog entity does not have a dialog component.");
                              }
                           }
                           else
                           {
                              trace("Error :: WordBalloonSystem :: Linked dialog entity does not exist.");
                           }
                        }
                        _loc3_.say(param1.wordBalloon.dialogData.link);
                     }
                  }
                  param1.wordBalloon.removed.dispatch(param1.wordBalloon);
                  param1.wordBalloon.removed.removeAll();
                  super.systemManager.removeEntity(param1.entity);
               }
            }
         }
      }
      
      private function startDialog(param1:WordBalloonNode) : void
      {
         var _loc3_:Talk = null;
         var _loc2_:Dialog = null;
         param1.wordBalloon.started = true;
         if(param1.wordBalloon.speak)
         {
            _loc3_ = param1.parent.parent.get(Talk);
            if(_loc3_)
            {
               _loc3_.isStart = true;
            }
            _loc2_ = param1.parent.parent.get(Dialog);
            _loc2_.start.dispatch(param1.wordBalloon.dialogData);
         }
      }
      
      private function position(param1:WordBalloonNode, param2:Number) : void
      {
         var _loc3_:String = null;
         var _loc7_:SpatialOffset = null;
         var _loc9_:SpatialOffset = null;
         var _loc10_:Point = null;
         var _loc5_:Point = getBalloonOffset(param1.parent.parent);
         var _loc8_:Display = EntityUtils.getDisplay(param1.parent.parent);
         var _loc6_:DisplayObjectContainer = param1.display.container;
         var _loc12_:Point = new Point();
         if(_loc8_)
         {
            _loc12_ = DisplayUtils.localToLocal(_loc8_.container,_loc6_);
         }
         _loc5_ = _loc5_.add(_loc12_);
         var _loc11_:Rectangle = new Rectangle(0,0,group.shellApi.viewportWidth,group.shellApi.viewportHeight);
         if(param1.wordBalloon.cameraLimits && !param1.wordBalloon.dialogData.forceOnScreen)
         {
            _loc11_ = param1.wordBalloon.cameraLimits;
         }
         else if(param1.display.container.name == "uiLayer")
         {
            _loc11_ = new Rectangle(-param1.display.container.x * group.shellApi.camera.scale - group.shellApi.viewportWidth / 2,-param1.display.container.y * group.shellApi.camera.scale - group.shellApi.viewportHeight / 2,group.shellApi.viewportWidth,group.shellApi.viewportHeight);
         }
         if(param1.groupSpatialOffset)
         {
            _loc7_ = param1.groupSpatialOffset.offsets[param1.groupSpatialOffset.offsets.length - 1];
            _loc9_ = param1.groupSpatialOffset.offsets[0];
            _loc10_ = new Point(_loc5_.x - _loc9_.x,_loc5_.y - _loc9_.y - 50);
            _loc3_ = constrain(param1,param2,_loc6_,_loc11_.left,_loc11_.top,_loc11_.right,_loc11_.bottom,new Point(_loc7_.x + _loc10_.x,_loc7_.y + _loc10_.y),_loc7_);
            for each(var _loc4_:SpatialOffset in param1.groupSpatialOffset.offsets)
            {
               if(_loc3_.indexOf("x") < 0)
               {
                  _loc4_.x += _loc10_.x;
               }
               if(_loc3_.indexOf("y") < 0)
               {
                  _loc4_.y += _loc10_.y;
               }
            }
         }
         else
         {
            _loc3_ = constrain(param1,param2,_loc6_,_loc11_.left,_loc11_.top,_loc11_.right,_loc11_.bottom,new Point(_loc5_.x,_loc5_.y));
            if(_loc3_.indexOf("x") < 0)
            {
               param1.offset.x = _loc5_.x;
            }
            if(_loc3_.indexOf("y") < 0)
            {
               param1.offset.y = _loc5_.y;
            }
         }
      }
      
      private function getBalloonOffset(param1:Entity) : Point
      {
         var _loc4_:Point = new Point();
         var _loc2_:Dialog = param1.get(Dialog);
         var _loc3_:Edge = param1.get(Edge);
         if(_loc2_ && _loc3_)
         {
            if(_loc2_.dialogPositionPercents)
            {
               _loc4_.x = _loc3_.rectangle.width * _loc2_.dialogPositionPercents.x;
               _loc4_.y = _loc3_.rectangle.height * -_loc2_.dialogPositionPercents.y;
            }
         }
         return _loc4_;
      }
      
      private function constrain(param1:WordBalloonNode, param2:Number, param3:DisplayObject, param4:Number, param5:Number, param6:Number, param7:Number, param8:Point = null, param9:SpatialOffset = null) : String
      {
         var _loc12_:SpatialOffset = null;
         var _loc14_:int = 0;
         var _loc13_:String = "";
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = false;
         var _loc10_:Number = Utils.getVariableTimeEase(0.2,param2);
         var _loc16_:Number = 0;
         var _loc17_:Number = 0;
         var _loc15_:Number = 0;
         var _loc11_:Number = 0;
         if(param8)
         {
            _loc15_ = param8.x - param1.offset.x;
            _loc11_ = param8.y - param1.offset.y;
         }
         var _loc18_:Rectangle = param1.display.displayObject.getBounds(param3);
         if(_loc18_.left + _loc15_ < param4)
         {
            _loc19_ = true;
            _loc16_ = (param4 - _loc18_.left) * _loc10_;
         }
         if(_loc18_.top + _loc11_ < param5)
         {
            _loc20_ = true;
            _loc17_ = (param5 - _loc18_.top) * _loc10_;
         }
         if(_loc18_.right + _loc15_ > param6)
         {
            _loc19_ = true;
            _loc16_ = (param6 - _loc18_.right) * _loc10_;
         }
         if(_loc18_.bottom + _loc11_ > param7)
         {
            _loc20_ = true;
            _loc17_ = (param7 - _loc18_.bottom) * _loc10_;
         }
         if(param1.groupSpatialOffset != null)
         {
            _loc14_ = 0;
            while(_loc14_ < param1.groupSpatialOffset.offsets.length)
            {
               _loc12_ = param1.groupSpatialOffset.offsets[_loc14_];
               _loc12_.x = _loc12_.x + _loc16_;
               if(!param9 || param1.offset == param9)
               {
                  _loc12_.y += _loc17_;
               }
               _loc14_++;
            }
         }
         else
         {
            param1.offset.x += _loc16_;
            param1.offset.y += _loc17_;
         }
         if(_loc19_)
         {
            _loc13_ += "x";
         }
         if(_loc20_)
         {
            _loc13_ += "y";
         }
         return _loc13_;
      }
      
      private function stopTalkAnimation(param1:WordBalloonNode) : void
      {
         var _loc2_:Talk = null;
         if(param1.wordBalloon.speak)
         {
            _loc2_ = param1.parent.parent.get(Talk);
            if(_loc2_)
            {
               if(_loc2_._active)
               {
                  _loc2_.isEnd = true;
               }
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         var _loc2_:WordBalloonNode = null;
         if(super.nodeList)
         {
            _loc2_ = super.nodeList.head;
            while(_loc2_)
            {
               if(_loc2_.wordBalloon.removed != null)
               {
                  _loc2_.wordBalloon.removed.removeAll();
               }
               _loc2_ = _loc2_.next;
            }
         }
         dialogTriggerDelegate = null;
         dialogComplete.removeAll();
         param1.releaseNodeList(WordBalloonNode);
         super.removeFromEngine(param1);
      }
   }
}

