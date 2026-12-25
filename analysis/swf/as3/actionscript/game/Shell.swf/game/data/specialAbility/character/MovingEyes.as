package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.DisplayUtils;
   import game.util.SkinUtils;
   
   public class MovingEyes extends SpecialAbility
   {
      
      public function MovingEyes()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         var container:DisplayObjectContainer = null;
         var pants:Entity = SkinUtils.getSkinPartEntity(node.entity,"facial");
         if(!pants)
         {
         }
         super.setActive(true);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var a1:Number = NaN;
         var b1:Number = NaN;
         var radians1:Number = NaN;
         var degrees1:Number = NaN;
         var a2:Number = NaN;
         var b2:Number = NaN;
         var radians2:Number = NaN;
         var degrees2:Number = NaN;
         var a3:Number = NaN;
         var b3:Number = NaN;
         var radians3:Number = NaN;
         var degrees3:Number = NaN;
         var a4:Number = NaN;
         var b4:Number = NaN;
         var radians4:Number = NaN;
         var degrees4:Number = NaN;
         super.setActive(true);
         var pants:Entity = SkinUtils.getSkinPartEntity(node.entity,"facial");
         var disp:Display = pants.get(Display);
         var point:Point = DisplayUtils.mouseXY(Display(entity.get(Display)).displayObject);
         if(super.entity.get(Spatial).scaleX > 0)
         {
            a1 = point.y - disp.displayObject.eye.y;
            b1 = point.x - disp.displayObject.eye.x;
            radians1 = Math.atan2(b1,a1);
            degrees1 = radians1 / 2 / (3.141592653589793 / 180);
            disp.displayObject.eye.rotation = degrees1;
            a2 = point.y - disp.displayObject.eye2.y;
            b2 = point.x - disp.displayObject.eye2.x;
            radians2 = Math.atan2(b2,a2);
            degrees2 = radians2 / 2 / (3.141592653589793 / 180);
            disp.displayObject.eye2.rotation = degrees2;
         }
         else
         {
            a3 = point.y - disp.displayObject.eye.y;
            b3 = disp.displayObject.eye.x - point.x;
            radians3 = Math.atan2(b3,a3);
            degrees3 = radians3 / 2 / (3.141592653589793 / 180);
            disp.displayObject.eye.rotation = degrees3;
            a4 = point.y - disp.displayObject.eye2.y;
            b4 = disp.displayObject.eye2.x - point.x;
            radians4 = Math.atan2(b4,a4);
            degrees4 = radians4 / 2 / (3.141592653589793 / 180);
            disp.displayObject.eye2.rotation = degrees4;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.setActive(false);
      }
   }
}

