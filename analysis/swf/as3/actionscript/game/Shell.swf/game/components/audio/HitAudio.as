package game.components.audio
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.data.sound.SoundData;
   
   public class HitAudio extends Component
   {
      
      public var active:Boolean;
      
      public var action:String;
      
      public var soundData:SoundData;
      
      public var hitEntity:Entity;
      
      public function HitAudio()
      {
         super();
      }
   }
}

