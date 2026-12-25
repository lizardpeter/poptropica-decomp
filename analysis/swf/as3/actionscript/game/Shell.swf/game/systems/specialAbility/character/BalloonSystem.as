package game.systems.specialAbility.character
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.specialAbility.character.Balloon;
   import game.nodes.specialAbility.character.BallonNode;
   import game.util.CharUtils;
   import game.util.ColorUtil;
   import game.util.PointUtils;
   
   public class BalloonSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _balloonColors:Array = [16727614,16750848,16512004,6749952,889330,10778321];
      
      public function BalloonSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(BallonNode);
         _nodes.nodeRemoved.add(nodeRemoved);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc4_:BallonNode = null;
         var _loc5_:Balloon = null;
         var _loc10_:Spatial = null;
         var _loc7_:Spatial = null;
         var _loc12_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc2_:DisplayObjectContainer = null;
         var _loc8_:DisplayObjectContainer = null;
         var _loc3_:Point = null;
         _loc4_ = _nodes.head;
         while(_loc4_)
         {
            _loc5_ = _loc4_.balloon;
            _loc10_ = _loc5_.player.get(Spatial);
            _loc7_ = CharUtils.getJoint(_loc5_.player,"hand1").get(Spatial);
            _loc12_ = 1;
            if(_loc10_.scaleX < 0)
            {
               _loc12_ *= -1;
            }
            _loc4_.followTarget.offset = new Point(_loc7_.x * _loc10_.scaleX + _loc5_.restingPosition.x * _loc12_,_loc7_.y * _loc10_.scaleY + _loc5_.restingPosition.y);
            _loc9_ = _loc10_.x + _loc7_.x * _loc10_.scaleX;
            _loc6_ = _loc10_.y + _loc7_.y * _loc10_.scale;
            _loc11_ = PointUtils.getRadiansBetweenPoints(new Point(_loc9_,_loc6_),new Point(_loc4_.spatial.x,_loc4_.spatial.y)) + 3.141592653589793 / 2;
            _loc4_.spatial.rotation = _loc11_ * 180 / 3.141592653589793;
            _loc2_ = _loc4_.entity.get(Display).container;
            _loc8_ = _loc4_.entity.get(Display).displayObject;
            if(!_loc5_.string)
            {
               _loc5_.string = new Sprite();
               _loc2_.addChild(_loc5_.string);
               _loc2_.swapChildrenAt(_loc2_.numChildren - 1,_loc2_.numChildren - 2);
            }
            _loc3_ = _loc5_.knotPosition;
            _loc3_ = new Point(Math.cos(_loc11_) * _loc3_.x - Math.sin(_loc11_) * _loc3_.y,Math.cos(_loc11_) * _loc3_.y + Math.sin(_loc11_) * _loc3_.x);
            _loc5_.string.graphics.clear();
            _loc5_.string.graphics.lineStyle(_loc5_.stringThickness,_loc5_.stringColor);
            _loc5_.string.graphics.moveTo(_loc4_.spatial.x + _loc3_.x,_loc4_.spatial.y + _loc3_.y);
            _loc5_.string.graphics.lineTo(_loc9_,_loc6_);
            if(_loc5_.directional)
            {
               if(_loc10_.scaleX > 0)
               {
                  _loc4_.spatial.scaleX = Math.abs(_loc4_.spatial.scaleX);
               }
               else
               {
                  _loc4_.spatial.scaleX = -Math.abs(_loc4_.spatial.scaleX);
               }
            }
            if(_loc5_.colorCounter > 3)
            {
               setColor(_loc4_);
               _loc5_.colorIndex == _balloonColors.length - 1 ? (_loc5_.colorIndex = 0) : Number(_loc5_.colorIndex++);
               _loc5_.colorCounter -= 3;
            }
            _loc5_.colorCounter += param1;
            _loc4_ = _loc4_.next;
         }
      }
      
      private function setColor(param1:BallonNode) : void
      {
         var _loc2_:DisplayObjectContainer = param1.entity.get(Display).displayObject;
         var _loc3_:DisplayObject = _loc2_.getChildByName("colorTarget");
         if(_loc3_)
         {
            ColorUtil.colorize(_loc3_,_balloonColors[param1.balloon.colorIndex]);
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(BallonNode);
         _nodes = null;
      }
      
      private function nodeRemoved(param1:BallonNode) : void
      {
         param1.balloon.string.graphics.clear();
      }
   }
}

