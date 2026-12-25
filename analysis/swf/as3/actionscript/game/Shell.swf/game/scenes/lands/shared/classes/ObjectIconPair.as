package game.scenes.lands.shared.classes
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.display.IBitmapDrawable;
   import flash.display.Shape;
   import game.scenes.lands.shared.util.LandUtils;
   
   public class ObjectIconPair
   {
      
      public var object:*;
      
      public var icon:IBitmapDrawable;
      
      public var isCircle:Boolean;
      
      public function ObjectIconPair(obj:*, useIcon:IBitmapDrawable = null, circle:Boolean = false)
      {
         super();
         this.object = obj;
         if(useIcon == null)
         {
            if(obj is IBitmapDrawable)
            {
               this.icon = obj;
            }
         }
         else
         {
            this.icon = useIcon;
         }
         this.isCircle = circle;
      }
      
      public function draw(s:Shape, iconSize:int) : void
      {
         var g:Graphics = s.graphics;
         if(this.icon == null)
         {
            return;
         }
         var b:BitmapData = LandUtils.prepareBitmap(this.icon,iconSize,iconSize);
         g.lineStyle(2,0,0.5);
         g.beginBitmapFill(b);
         if(this.isCircle)
         {
            g.drawCircle(iconSize / 2,iconSize / 2,iconSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,iconSize - 2,iconSize - 2);
         }
         g.endFill();
      }
   }
}

