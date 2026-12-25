package game.scenes.con2.shared.cardGame
{
   import ash.core.Component;
   import flash.display.Sprite;
   
   public class CCGCard extends Component
   {
      
      public var value:uint;
      
      public var effect:String;
      
      public var id:String;
      
      public var faceUp:Boolean;
      
      public var frontDisplay:Sprite;
      
      public var backDisplay:Sprite;
      
      public function CCGCard(id:String, value:uint = 1, effect:String = "none")
      {
         super();
         this.id = id;
         this.value = value;
         this.effect = effect;
         faceUp = false;
      }
      
      override public function destroy() : void
      {
         effect = id = null;
         frontDisplay = backDisplay = null;
      }
   }
}

