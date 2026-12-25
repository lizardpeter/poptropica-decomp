package game.ui.transitions
{
   public interface ITransition
   {
      
      function transitionIn(param1:Function = null) : void;
      
      function transitionOut(param1:Function = null) : void;
      
      function transitionReady() : void;
      
      function get manualClose() : Boolean;
   }
}

