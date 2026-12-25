package game.components.ui
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Rectangle;
   import game.data.scene.characterDialog.DialogData;
   import org.osflash.signals.Signal;
   
   public class WordBalloon extends Component
   {
      
      public var cameraLimits:Rectangle;
      
      public var lifespan:Number;
      
      public var answer:DialogData;
      
      public var answerTarget:Entity;
      
      public var dialogData:DialogData;
      
      public var removed:Signal;
      
      public var speak:Boolean;
      
      public var started:Boolean = false;
      
      public var suppressEventTrigger:Boolean;
      
      public function WordBalloon()
      {
         super();
      }
      
      override public function destroy() : void
      {
         if(removed != null)
         {
            removed.removeAll();
         }
         answerTarget = null;
         super.destroy();
      }
   }
}

