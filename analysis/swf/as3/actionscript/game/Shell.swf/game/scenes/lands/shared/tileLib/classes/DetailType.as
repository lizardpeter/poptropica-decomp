package game.scenes.lands.shared.tileLib.classes
{
   import flash.display.MovieClip;
   
   public class DetailType
   {
      
      public var url:String;
      
      public var clip:MovieClip;
      
      public var sides:uint = 1;
      
      public var minDetails:int = 0;
      
      public var maxDetails:int = 2;
      
      public function DetailType(fileURL:String, tileSides:uint = 0)
      {
         super();
         this.url = fileURL;
         this.sides = tileSides;
      }
      
      public function setClip(detailClip:MovieClip) : void
      {
         this.clip = detailClip;
         this.url = null;
      }
   }
}

