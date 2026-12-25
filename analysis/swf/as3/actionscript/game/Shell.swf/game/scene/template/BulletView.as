package game.scene.template
{
   import flash.display.Sprite;
   
   public class BulletView extends Sprite
   {
      
      public function BulletView(param1:uint = 16777215, param2:Number = 4)
      {
         super();
         graphics.beginFill(param1);
         graphics.drawCircle(0,0,param2);
         graphics.endFill();
      }
   }
}

