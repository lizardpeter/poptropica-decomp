package game.scenes.carnival.shared
{
   import engine.group.Group;
   import game.scenes.carnival.CarnivalEvents;
   import game.util.SkinUtils;
   
   public class UseBlackLightBulbGroup extends Group
   {
      
      private var _events:CarnivalEvents;
      
      public function UseBlackLightBulbGroup()
      {
         super();
         super.id = "useBlackLightBulbGroup";
      }
      
      public function init() : void
      {
         SkinUtils.setSkinPart(super.shellApi.player,"item","mc_flashlight_black");
         super.shellApi.removeItem("black_lightbulb");
         super.shellApi.removeItem("flashlight");
         super.shellApi.getItem("flashlight_black",null,true);
         super.shellApi.completeEvent("used_black_lightbulb","carnival");
      }
   }
}

