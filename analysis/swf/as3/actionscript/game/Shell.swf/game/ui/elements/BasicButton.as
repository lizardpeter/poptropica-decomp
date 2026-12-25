package game.ui.elements
{
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonSpec;
   
   public class BasicButton extends UIElement
   {
      
      protected var pressAction:Function;
      
      public var value:*;
      
      public function BasicButton()
      {
         super();
      }
      
      public static function instanceFromButtonSpec(param1:ButtonSpec) : BasicButton
      {
         var _loc2_:BasicButton = ButtonCreator.createBasicButton(param1.displayObjectContainer,param1.interactions,param1.parentGroup,param1.clickHandler);
         if(param1.pressAction != null)
         {
            BasicButton.addPressAction(_loc2_,param1.pressAction);
         }
         return _loc2_;
      }
      
      public static function addPressAction(param1:BasicButton, param2:Function) : void
      {
         param1.pressAction = param2;
         if(null == param1.down)
         {
            InteractionCreator.addToUIElement(param1,["down"]);
         }
         param1.down.add(Command.create(param1.pressAction));
      }
   }
}

