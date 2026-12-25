package engine.components
{
   import ash.core.Component;
   import engine.data.AudioWrapper;
   import org.osflash.signals.Signal;
   
   public class AudioSequence extends Component
   {
      
      public var sequence:Array;
      
      public var playing:AudioWrapper;
      
      public var play:Boolean = false;
      
      public var loop:Boolean = false;
      
      public var playbackComplete:Signal;
      
      public var _index:int = 0;
      
      public var _stopped:Boolean = false;
      
      public function AudioSequence(param1:Array = null)
      {
         super();
         if(param1 != null)
         {
            this.sequence = param1;
         }
         else
         {
            this.sequence = [];
         }
         this.playbackComplete = new Signal();
      }
   }
}

