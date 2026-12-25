package game.data.animation
{
   public class AnimationSequence
   {
      
      public var random:Boolean = false;
      
      public var loop:Boolean = true;
      
      private var _sequence:Vector.<AnimationData>;
      
      public function AnimationSequence(... rest)
      {
         var _loc2_:int = 0;
         super();
         _sequence = new Vector.<AnimationData>();
         if(rest.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < rest.length)
            {
               this.add(new AnimationData(rest[_loc2_]));
               _loc2_++;
            }
         }
      }
      
      public static function create(... rest) : AnimationSequence
      {
         var _loc3_:int = 0;
         var _loc2_:AnimationSequence = new AnimationSequence();
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            _loc2_.add(new AnimationData(rest[_loc3_]));
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get sequence() : Vector.<AnimationData>
      {
         return _sequence;
      }
      
      public function add(param1:AnimationData) : void
      {
         _sequence.push(param1);
      }
      
      public function replace(... rest) : void
      {
         var _loc2_:int = 0;
         _sequence.length = 0;
         _loc2_ = 0;
         while(_loc2_ < rest.length)
         {
            add(rest[_loc2_]);
            _loc2_++;
         }
      }
      
      public function duplicate() : AnimationSequence
      {
         var _loc2_:int = 0;
         var _loc1_:AnimationSequence = new AnimationSequence();
         _loc1_.random = this.random;
         _loc1_.loop = this.loop;
         _loc2_ = 0;
         while(_loc2_ < _sequence.length)
         {
            _loc1_.add(_sequence[_loc2_].duplicate());
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getAnimDataAt(param1:int) : AnimationData
      {
         if(_sequence.length > 0)
         {
            if(param1 > -1 && param1 < _sequence.length)
            {
               return _sequence[param1];
            }
         }
         return null;
      }
   }
}

