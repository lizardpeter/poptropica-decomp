package game.data.character.part.eye
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   
   public class EyeBallData
   {
      
      private var _eyeball:MovieClip;
      
      private var _pupil:MovieClip;
      
      private var _pupilCenter:Point;
      
      private var _pupilRange:int;
      
      public function EyeBallData(param1:MovieClip = null)
      {
         super();
         if(param1 != null)
         {
            create(param1);
         }
      }
      
      public function get eyeball() : MovieClip
      {
         return _eyeball;
      }
      
      public function get pupil() : MovieClip
      {
         return _pupil;
      }
      
      public function get pupilCenter() : Point
      {
         return _pupilCenter;
      }
      
      public function get pupilRange() : int
      {
         return _pupilRange;
      }
      
      public function create(param1:MovieClip) : void
      {
         _eyeball = param1.eyeball;
         _pupil = param1.pupil;
         var _loc2_:MovieClip = param1.pupilGuide;
         if(_pupilCenter == null)
         {
            _pupilCenter = new Point(_loc2_.x,_loc2_.y);
         }
         else
         {
            _pupilCenter.x = _loc2_.x;
            _pupilCenter.y = _loc2_.y;
         }
         _pupilRange = _loc2_.width / 2;
         _loc2_.visible = false;
      }
   }
}

