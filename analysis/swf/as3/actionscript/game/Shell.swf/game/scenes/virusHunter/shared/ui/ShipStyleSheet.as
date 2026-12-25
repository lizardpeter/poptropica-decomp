package game.scenes.virusHunter.shared.ui
{
   import flash.text.StyleSheet;
   
   public class ShipStyleSheet extends StyleSheet
   {
      
      public function ShipStyleSheet()
      {
         super();
         var styleObj:Object = {};
         styleObj.fontFamily = "Futura";
         styleObj.fontWeight = "bold";
         styleObj.fontSize = 21;
         styleObj.color = "#DA47FF";
         this.setStyle(".title",styleObj);
         styleObj = {};
         styleObj.fontFamily = "Futura";
         styleObj.fontWeight = "bold";
         styleObj.fontSize = 16;
         styleObj.color = "#47FFD5";
         this.setStyle(".text",styleObj);
      }
   }
}

