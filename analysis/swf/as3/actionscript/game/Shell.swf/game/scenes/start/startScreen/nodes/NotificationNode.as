package game.scenes.start.startScreen.nodes
{
   import ash.core.Node;
   import engine.components.Display;
   import game.scenes.start.startScreen.components.Notification;
   
   public class NotificationNode extends Node
   {
      
      public var notification:Notification;
      
      public var display:Display;
      
      public function NotificationNode()
      {
         super();
      }
   }
}

