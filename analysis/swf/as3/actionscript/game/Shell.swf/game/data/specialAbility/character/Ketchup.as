package game.data.specialAbility.character
{
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.geom.Point;
   import game.data.animation.entity.character.Salute;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class Ketchup extends SpecialAbility
   {
      
      public var _color:uint = 16711680;
      
      private var stringActive:Boolean;
      
      private var string1:Shape;
      
      private var pointData1:Array;
      
      private var pointCount:Number;
      
      private var span:Number;
      
      private var wait:Number = 4;
      
      private var xPos:Number;
      
      private var yPos:Number;
      
      private var dirNum:Number = 1;
      
      public function Ketchup()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive)
         {
            CharUtils.setAnim(super.entity,Salute);
            CharUtils.getTimeline(super.entity).handleLabel("ending",onAnimEnd);
            CharUtils.getTimeline(super.entity).handleLabel("raised",doSquirt);
            CharUtils.lockControls(super.entity,true);
            super.setActive(true);
         }
      }
      
      private function doSquirt() : void
      {
         CharUtils.getTimeline(super.entity).stop();
         stringActive = true;
         var handspatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charspatial:Spatial = super.entity.get(Spatial);
         xPos = charspatial.x - handspatial.x * charspatial.scale + 26;
         yPos = charspatial.y + handspatial.y * charspatial.scale - 17;
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            xPos = charspatial.x + handspatial.x * charspatial.scale - 26;
            dirNum = -1;
         }
         else
         {
            dirNum = 1;
         }
         pointCount = 30;
         span = 0;
         pointData1 = [];
         var container:DisplayObjectContainer = super.entity.get(Display).container;
         string1 = new Shape();
         container.addChild(string1);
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
         var lineAlpha:Number = NaN;
         var i:Number = NaN;
         var curPt:Object = null;
         var nextPt:Object = null;
         var midX:Number = NaN;
         var midY:Number = NaN;
         if(stringActive)
         {
            wait++;
            if(wait > 1.4)
            {
               wait = 0;
               span++;
               pointCount--;
               if(pointCount < 1)
               {
                  stringActive = false;
                  container = super.entity.get(Display).container;
                  container.removeChild(string1);
                  CharUtils.getTimeline(super.entity).play();
               }
               pointData = {};
               pt = new Point(xPos,yPos);
               pointData.point = pt;
               pointData.velX = dirNum * (Math.random() * 5 + 3);
               pointData.velY = Math.random() * 2 - 5;
               pointData.accelY = 0.2;
               pointData.life = 100;
               pointData1.push(pointData);
            }
            string1.graphics.clear();
            string1.graphics.lineStyle(2,_color,1,false,"normal","none");
            string1.graphics.moveTo(xPos,yPos);
            lineAlpha = 1;
            for(i = 0; i < pointData1.length - 1; )
            {
               curPt = pointData1[i];
               nextPt = pointData1[i + 1];
               midX = (curPt.point.x + nextPt.point.x) / 2;
               midY = (curPt.point.y + nextPt.point.y) / 2;
               string1.graphics.curveTo(curPt.point.x,curPt.point.y,midX,midY);
               lineAlpha -= 0.3;
               string1.graphics.lineStyle(2,_color,lineAlpha,false,"normal","none");
               curPt.velY += curPt.accelY;
               curPt.point = curPt.point.add(new Point(curPt.velX,curPt.velY));
               curPt.life -= 1.05;
               if(curPt.life <= 0)
               {
                  pointData1 = pointData1.splice(i,1);
               }
               i++;
            }
         }
      }
   }
}

