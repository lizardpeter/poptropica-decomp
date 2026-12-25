package game.scenes.photoBoothIsland.startScreen.systems
{
   import flash.text.TextField;
   import game.scenes.start.startScreen.components.Notification;
   import game.scenes.start.startScreen.nodes.NotificationNode;
   import game.systems.GameSystem;
   
   public class NotificationSystem extends GameSystem
   {
      
      public function NotificationSystem()
      {
         super(NotificationNode,updateNode,nodeAdded);
         this._defaultPriority = 2;
      }
      
      private function updateNode(node:NotificationNode, time:Number) : void
      {
         var notification:Notification = node.notification;
         var text:TextField = node.display.displayObject;
         switch(notification.state)
         {
            case 0:
               notification.elapsedTime += time;
               if(notification.elapsedTime >= notification.visibleTime)
               {
                  notification.elapsedTime = 0;
                  notification.state = 3;
               }
               break;
            case 1:
               notification.elapsedTime += time;
               if(notification.elapsedTime >= notification.invisibleTime)
               {
                  notification.elapsedTime = 0;
                  notification.state = 2;
               }
               break;
            case 2:
               text.alpha += notification.fadeInRate * time;
               if(text.alpha >= 1)
               {
                  notification.state = 0;
               }
               break;
            case 3:
               text.alpha -= notification.fadeOutRate * time;
               if(text.alpha <= 0)
               {
                  notification.state = 1;
                  if(++notification.index >= notification.strings.length)
                  {
                     notification.index = 0;
                  }
                  notification.string = notification.strings[notification.index];
                  text.text = notification.string;
               }
         }
      }
      
      private function nodeAdded(node:NotificationNode) : void
      {
         var text:TextField = node.display.displayObject;
         var notification:Notification = node.notification;
         notification.string = notification.strings[notification.index];
         text.text = notification.string;
      }
   }
}

