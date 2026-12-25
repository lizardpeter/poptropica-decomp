package game.scenes.lands.shared.classes
{
   public class TimedTile
   {
      
      public var timer:Number;
      
      public var selector:TileSelector;
      
      public var crumble:Boolean = true;
      
      public var blastOnComplete:Boolean = false;
      
      public var destroyOnComplete:Boolean = false;
      
      public var timerType:String;
      
      public function TimedTile(selectedTile:TileSelector, time:Number)
      {
         super();
         this.selector = selectedTile;
         this.timer = time;
      }
   }
}

