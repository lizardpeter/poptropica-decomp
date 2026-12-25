package game.components.entity.character.animation
{
   import ash.core.Component;
   import game.data.animation.AnimationSequence;
   
   public class AnimationSequencer extends Component
   {
      
      public var index:int;
      
      public var start:Boolean = false;
      
      private var _currentSequence:AnimationSequence;
      
      private var _defaultSequence:AnimationSequence;
      
      public var active:Boolean = false;
      
      public var interrupt:Boolean = false;
      
      private var _emptySequence:AnimationSequence = AnimationSequence.create(null);
      
      public function AnimationSequencer()
      {
         super();
      }
      
      public function get currentSequence() : AnimationSequence
      {
         return _currentSequence;
      }
      
      public function set currentSequence(param1:AnimationSequence) : void
      {
         _currentSequence = param1;
         determineActive();
      }
      
      public function get defaultSequence() : AnimationSequence
      {
         return _defaultSequence;
      }
      
      public function set defaultSequence(param1:AnimationSequence) : void
      {
         _defaultSequence = param1;
         determineActive();
      }
      
      private function determineActive() : void
      {
         this.active = _defaultSequence != null || _currentSequence != null;
      }
      
      public function interruptSequence() : void
      {
         this.currentSequence = _emptySequence;
      }
      
      public function reset() : void
      {
         this.currentSequence = _defaultSequence;
      }
   }
}

