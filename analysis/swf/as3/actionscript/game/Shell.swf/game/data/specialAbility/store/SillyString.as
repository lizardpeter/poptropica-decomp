package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.geom.Point;
   import game.data.animation.entity.character.Salute;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class SillyString extends SpecialAbility
   {
      
      private var stringActive:Boolean;
      
      private var string1:Shape;
      
      private var string2:Shape;
      
      private var pointData1:Array;
      
      private var pointData2:Array;
      
      private var pointCount:Number;
      
      private var span:Number;
      
      private var color1:uint = 4325332;
      
      private var color2:uint = 16735231;
      
      private var wait:Number = 4;
      
      private var xPos:Number;
      
      private var yPos:Number;
      
      private var dirNum:Number = 1;
      
      public function SillyString()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var _parentEntity:Entity = null;
         if(!super.data.isActive)
         {
            _parentEntity = node.entity;
            CharUtils.setAnim(node.entity,Salute);
            CharUtils.getTimeline(node.entity).handleLabel("ending",onAnimEnd);
            CharUtils.getTimeline(node.entity).handleLabel("raised",doString);
            CharUtils.lockControls(node.entity,true);
            super.setActive(true);
         }
      }
      
      private function doString() : void
      {
         CharUtils.getTimeline(super.entity).stop();
         stringActive = true;
         var handspatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charspatial:Spatial = super.entity.get(Spatial);
         xPos = charspatial.x - handspatial.x * charspatial.scale + 14;
         yPos = charspatial.y + handspatial.y * charspatial.scale - 11;
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            xPos = charspatial.x + handspatial.x * charspatial.scale - 14;
            dirNum = -1;
         }
         else
         {
            dirNum = 1;
         }
         pointCount = 20;
         span = 0;
         pointData1 = [];
         pointData2 = [];
         var container:DisplayObjectContainer = super.entity.get(Display).container;
         string1 = new Shape();
         container.addChild(string1);
         string2 = new Shape();
         container.addChild(string2);
      }
      
      private function onAnimEnd() : void
      {
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
         super.setActive(false);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var container:DisplayObjectContainer = null;
         var pointData:Object = null;
         var pt:Point = null;
         var pData2:Object = null;
         var pt2:Point = null;
         var lineAlpha:Number = NaN;
         var i:Number = NaN;
         var curPt:Object = null;
         var nextPt:Object = null;
         var midX:Number = NaN;
         var midY:Number = NaN;
         var lineAlpha2:Number = NaN;
         var j:Number = NaN;
         var curPt2:Object = null;
         var nextPt2:Object = null;
         var midX2:Number = NaN;
         var midY2:Number = NaN;
         if(stringActive)
         {
            wait++;
            if(wait > 4)
            {
               wait = 0;
               span++;
               pointCount--;
               if(pointCount < 1)
               {
                  stringActive = false;
                  container = node.entity.get(Display).container;
                  container.removeChild(string1);
                  container.removeChild(string2);
                  CharUtils.getTimeline(node.entity).play();
               }
               pointData = {};
               pt = new Point(xPos,yPos);
               pointData.point = pt;
               pointData.velX = dirNum * (Math.random() * 5 + 5);
               pointData.velY = Math.random() * 5 - 5;
               pointData.accelY = 0.2;
               pointData.life = 100;
               pointData1.push(pointData);
               pData2 = {};
               pt2 = new Point(xPos,yPos);
               pData2.point = pt2;
               pData2.velX = dirNum * (Math.random() * 5 + 5);
               pData2.velY = Math.random() * 5 - 5;
               pData2.accelY = 0.2;
               pData2.life = 100;
               pointData2.push(pData2);
            }
            string1.graphics.clear();
            string1.graphics.lineStyle(2,color1,1,false,"normal","none");
            string1.graphics.moveTo(xPos,yPos);
            lineAlpha = 1;
            for(i = 0; i < pointData1.length - 1; )
            {
               curPt = pointData1[i];
               nextPt = pointData1[i + 1];
               midX = (curPt.point.x + nextPt.point.x) / 2;
               midY = (curPt.point.y + nextPt.point.y) / 2;
               string1.graphics.curveTo(curPt.point.x,curPt.point.y,midX,midY);
               lineAlpha -= 0.4;
               string1.graphics.lineStyle(2,color1,lineAlpha,false,"normal","none");
               curPt.velY += curPt.accelY;
               curPt.point = curPt.point.add(new Point(curPt.velX,curPt.velY));
               curPt.life -= 3;
               if(curPt.life <= 0)
               {
                  pointData1.splice(i,1);
               }
               i++;
            }
            string2.graphics.clear();
            string2.graphics.lineStyle(2,color2,1,false,"normal","none");
            string2.graphics.moveTo(xPos,yPos);
            lineAlpha2 = 1;
            for(j = 0; j < pointData2.length - 1; )
            {
               curPt2 = pointData2[j];
               nextPt2 = pointData2[j + 1];
               midX2 = (curPt2.point.x + nextPt2.point.x) / 2;
               midY2 = (curPt2.point.y + nextPt2.point.y) / 2;
               string2.graphics.curveTo(curPt2.point.x,curPt2.point.y,midX2,midY2);
               lineAlpha -= 0.4;
               string2.graphics.lineStyle(2,color2,lineAlpha2,false,"normal","none");
               curPt2.velY += curPt2.accelY;
               curPt2.point = curPt2.point.add(new Point(curPt2.velX,curPt2.velY));
               curPt2.life -= 3;
               if(curPt2.life <= 0)
               {
                  pointData2.splice(j,1);
               }
               j++;
            }
         }
      }
   }
}

