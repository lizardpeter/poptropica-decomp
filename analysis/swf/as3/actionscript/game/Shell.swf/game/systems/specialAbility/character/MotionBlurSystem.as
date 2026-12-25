package game.systems.specialAbility.character
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import game.nodes.specialAbility.character.MotionBlurNode;
   import game.systems.GameSystem;
   import game.util.BitmapUtils;
   import game.util.ColorUtil;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   
   public class MotionBlurSystem extends GameSystem
   {
      
      public function MotionBlurSystem()
      {
         super(MotionBlurNode,updateNode);
         super._defaultPriority = 93;
      }
      
      public function updateNode(param1:MotionBlurNode, param2:Number) : void
      {
         param1.blur.time += param2;
         if(param1.blur.time > param1.blur.rate)
         {
            createBlur(param1);
         }
      }
      
      private function createBlur(param1:MotionBlurNode) : void
      {
         param1.blur.time = 0;
         if(param1.display.displayObject.width == 0 || !param1.display.visible)
         {
            return;
         }
         var _loc2_:Sprite = BitmapUtils.createBitmapSprite(param1.display.displayObject,param1.blur.quality);
         if(param1.blur.colorize)
         {
            ColorUtil.colorize(_loc2_,param1.blur.color);
         }
         var _loc3_:Entity = EntityUtils.createSpatialEntity(param1.entity.group,_loc2_,param1.display.container);
         if(!isNaN(param1.blur.startAlpha))
         {
            _loc3_.get(Display).alpha = param1.blur.startAlpha;
         }
         DisplayUtils.moveToOverUnder(_loc2_,param1.display.displayObject,false);
         TweenUtils.entityTo(_loc3_,Display,param1.blur.lifeTime,{
            "alpha":0,
            "ease":Quad.easeIn,
            "onComplete":Command.create(removeBlur,param1.entity.group,_loc3_)
         });
      }
      
      private function removeBlur(param1:Group, param2:Entity) : void
      {
         var _loc3_:Display = param2.get(Display);
         var _loc4_:Bitmap = _loc3_.displayObject.getChildAt(0) as Bitmap;
         _loc4_.bitmapData.dispose();
         param1.removeEntity(param2);
      }
   }
}

