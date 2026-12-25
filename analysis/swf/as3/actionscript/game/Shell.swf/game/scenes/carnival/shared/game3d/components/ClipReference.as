package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class ClipReference extends Component
   {
      
      public var clip:MovieClip;
      
      public function ClipReference(ref:MovieClip)
      {
         super();
         this.clip = ref;
      }
   }
}

