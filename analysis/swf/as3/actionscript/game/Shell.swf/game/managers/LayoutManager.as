package game.managers
{
   import engine.Manager;
   import flash.display.DisplayObjectContainer;
   import game.util.DisplayPositionUtils;
   
   public class LayoutManager extends Manager
   {
      
      public function LayoutManager()
      {
         super();
      }
      
      public function centerUI(param1:DisplayObjectContainer, param2:String = null) : void
      {
         if(param2 == "x" || param2 == null)
         {
            param1.x = shellApi.viewportWidth * 0.5 - param1.width * 0.5;
         }
         if(param2 == "y" || param2 == null)
         {
            param1.y = shellApi.viewportHeight * 0.5 - param1.height * 0.5;
         }
      }
      
      public function applyOffsetToUI(param1:DisplayObjectContainer) : void
      {
         if(param1.x > shellApi.viewportWidth * 0.5)
         {
            param1.x += shellApi.viewportDeltaX;
         }
         if(param1.y > shellApi.viewportHeight * 0.5)
         {
            param1.y += shellApi.viewportDeltaY;
         }
      }
      
      public function pinToEdge(param1:DisplayObjectContainer, param2:String, param3:Number = 0, param4:Number = 0) : void
      {
         DisplayPositionUtils.position(param1,param2,shellApi.viewportWidth,shellApi.viewportHeight,param3,param4);
      }
      
      public function fitUI(param1:DisplayObjectContainer) : void
      {
         if(param1["content"] != null)
         {
            param1["content"].x += shellApi.viewportDeltaX * 0.5;
            param1["content"].y += shellApi.viewportDeltaY * 0.5;
         }
         if(param1["bg"])
         {
            param1["bg"].width = shellApi.viewportWidth;
            param1["bg"].height = shellApi.viewportHeight;
         }
      }
   }
}

