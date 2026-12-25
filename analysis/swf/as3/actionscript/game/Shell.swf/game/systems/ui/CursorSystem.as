package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.components.Display;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Rectangle;
   import flash.ui.Mouse;
   import flash.ui.MouseCursorData;
   import flash.utils.Dictionary;
   import game.components.ui.CursorLabel;
   import game.components.ui.NavigationArrow;
   import game.data.ui.ToolTipData;
   import game.nodes.ui.CursorLabelNode;
   import game.nodes.ui.CursorNode;
   import game.nodes.ui.CursorToolTipNode;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class CursorSystem extends ListIteratingSystem
   {
      
      public var neverUseNativeCursors:Boolean = false;
      
      private var _cursorToolTips:NodeList;
      
      private var _cursorLabelNodes:NodeList;
      
      private var _toolTipData:Dictionary;
      
      private const CURSOR_FRAMERATE:uint = 32;
      
      private const MAX_CURSOR_WIDTH:uint = 32;
      
      private const MAX_CURSOR_HEIGHT:uint = 32;
      
      public function CursorSystem(param1:Dictionary)
      {
         super(CursorNode,updateNode);
         _toolTipData = param1;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _cursorToolTips = param1.getNodeList(CursorToolTipNode);
         _cursorLabelNodes = param1.getNodeList(CursorLabelNode);
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(CursorToolTipNode);
         param1.releaseNodeList(CursorLabelNode);
         _cursorToolTips = null;
         _cursorLabelNodes = null;
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:CursorNode, param2:Number) : void
      {
         var _loc13_:CursorToolTipNode = null;
         var _loc3_:* = null;
         var _loc6_:Display = null;
         var _loc5_:CursorLabel = null;
         var _loc12_:Vector.<BitmapData> = undefined;
         var _loc7_:ToolTipData = null;
         var _loc11_:Vector.<BitmapData> = undefined;
         var _loc4_:String = param1.cursor.defaultType;
         var _loc8_:String = "";
         if(param1.input.lockInput || param1.input.lockPosition)
         {
            _loc4_ = "wait";
         }
         else
         {
            _loc13_ = _cursorToolTips.head;
            while(_loc13_)
            {
               if(!EntityUtils.sleeping(_loc13_.entity))
               {
                  if(_loc13_.toolTipActive.useParentDisplayForHitTest)
                  {
                     if(_loc13_.parent != null)
                     {
                        _loc6_ = _loc13_.parent.parent.get(Display);
                     }
                     else
                     {
                        _loc6_ = _loc13_.display;
                     }
                  }
                  else
                  {
                     _loc6_ = _loc13_.display;
                  }
                  if(_loc6_ != null && _loc6_.displayObject != null)
                  {
                     if(_loc6_.displayObject.hitTestPoint(param1.spatial.x,param1.spatial.y))
                     {
                        _loc4_ = _loc13_.toolTip.type;
                        if(!DataUtils.isNull(_loc13_.toolTip.label))
                        {
                           _loc8_ = _loc13_.toolTip.label;
                        }
                        break;
                     }
                  }
               }
               _loc13_ = _loc13_.next;
            }
         }
         param1.cursor.type = _loc4_;
         var _loc9_:ToolTipData = _toolTipData[param1.cursor.type];
         var _loc10_:CursorLabelNode = _cursorLabelNodes.head;
         if(_loc10_ != null && _loc10_.cursorLabel.textField.text != _loc8_)
         {
            _loc5_ = _loc10_.cursorLabel;
            _loc5_.textField.text = _loc8_.toUpperCase();
            _loc5_.textField.x = -_loc5_.textField.width * 0.5;
            _loc5_.textField.y = -_loc5_.textField.height * 0.5 + _loc5_.offsetY;
         }
         if(param1.cursor._invalidate)
         {
            _loc12_ = param1.spriteSheet.retrieve(param1.cursor.type);
            _loc7_ = _toolTipData[param1.cursor.type];
            if(_loc12_ == null)
            {
               super.group.shellApi.loadFile(super.group.shellApi.assetPrefix + _loc7_.asset,cursorLoaded,param1,_loc4_);
            }
            else if(!_loc9_.transparentOnUp)
            {
               setNativeCursor(param1,_loc12_);
            }
         }
         if(_loc9_.transparentOnUp)
         {
            if(param1.cursor.transparent == param1.input.inputActive || param1.cursor._invalidate)
            {
               param1.cursor.transparent = !param1.input.inputActive;
               if(param1.cursor.transparent)
               {
                  _loc11_ = param1.spriteSheet.retrieve(param1.cursor.type + "_transparent");
               }
               else
               {
                  _loc11_ = param1.spriteSheet.retrieve(param1.cursor.type);
               }
               if(_loc11_)
               {
                  setNativeCursor(param1,_loc11_);
               }
               else
               {
                  param1.display.visible = true;
                  if(param1.cursor.transparent)
                  {
                     param1.display.alpha = 0.4;
                  }
                  else
                  {
                     param1.display.alpha = 1;
                  }
               }
            }
         }
         param1.cursor._invalidate = false;
      }
      
      private function setNativeCursor(param1:CursorNode, param2:Vector.<BitmapData>) : void
      {
         var _loc3_:MouseCursorData = param1.cursor._cursorData;
         var _loc4_:ToolTipData = _toolTipData[param1.cursor.type];
         _loc3_.data = param2;
         _loc3_.hotSpot = _loc4_.hotSpot;
         Mouse.registerCursor("customCursor",_loc3_);
         Mouse.cursor = "customCursor";
         if(param1.display.container.contains(param1.display.displayObject))
         {
            param1.display.container.removeChild(param1.display.displayObject);
         }
         Mouse.show();
      }
      
      private function cursorLoaded(param1:MovieClip, param2:CursorNode, param3:String) : void
      {
         var _loc9_:Vector.<BitmapData> = undefined;
         var _loc5_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc7_:ColorTransform = null;
         var _loc4_:Rectangle = null;
         if(param2.cursor == null || param2.cursor.type != param3 || param1 == null)
         {
            return;
         }
         var _loc6_:ToolTipData = _toolTipData[param2.cursor.type];
         if(_loc6_.nativeCursor && !this.neverUseNativeCursors)
         {
            _loc9_ = new Vector.<BitmapData>(param1.totalFrames,true);
            _loc8_ = 0;
            while(_loc8_ < param1.totalFrames)
            {
               param1.gotoAndStop(_loc8_ + 1);
               _loc5_ = new BitmapData(32,32,true,0);
               _loc5_.draw(param1);
               _loc9_[_loc8_] = _loc5_;
               _loc8_++;
            }
            param2.cursor._cursorData.frameRate = 32;
            param2.spriteSheet.add(_loc9_,param2.cursor.type);
            if(_loc6_.transparentOnUp)
            {
               _loc7_ = new ColorTransform();
               _loc7_.alphaMultiplier = 0.4;
               _loc9_ = new Vector.<BitmapData>(param1.totalFrames,true);
               _loc8_ = 0;
               while(_loc8_ < param1.totalFrames)
               {
                  param1.gotoAndStop(_loc8_ + 1);
                  _loc5_ = new BitmapData(32,32,true,0);
                  _loc4_ = new Rectangle(0,0,_loc5_.width,_loc5_.height);
                  _loc5_.draw(param1);
                  _loc5_.colorTransform(_loc4_,_loc7_);
                  _loc9_[_loc8_] = _loc5_;
                  _loc8_++;
               }
               param2.spriteSheet.add(_loc9_,param2.cursor.type + "_transparent");
            }
            param2.spatialOffset.x = 0;
            param2.spatialOffset.y = 0;
            setNativeCursor(param2,_loc9_);
         }
         else
         {
            if(param2.display.container.contains(param2.display.displayObject))
            {
               param2.display.container.removeChild(param2.display.displayObject);
            }
            param2.display.displayObject = Sprite(param2.display.container.addChild(param1));
            param2.display.displayObject.mouseChildren = false;
            param2.display.displayObject.mouseEnabled = false;
            param2.display.visible = true;
            param2.spatialOffset.x = -_loc6_.hotSpot.x;
            param2.spatialOffset.y = -_loc6_.hotSpot.y;
            if(!_loc6_.transparentOnUp)
            {
               param2.display.alpha = 1;
            }
            if(_loc6_.dynamic)
            {
               param2.display.visible = false;
            }
            param1.visible = false;
            param1.x = param2.spatial.x - _loc6_.hotSpot.x;
            param1.y = param2.spatial.y - _loc6_.hotSpot.y;
            if(param1.totalFrames > 1)
            {
               TimelineUtils.convertClip(MovieClip(param2.display.displayObject),null,param2.entity);
            }
            Mouse.cursor = "auto";
            Mouse.hide();
         }
         if(param2.cursor.type == "navigationArrow")
         {
            if(!param2.entity.has(NavigationArrow))
            {
               param2.entity.add(new NavigationArrow());
            }
         }
         else if(param2.entity.has(NavigationArrow))
         {
            param2.entity.remove(NavigationArrow);
            param2.spatial.rotation = 0;
         }
      }
   }
}

