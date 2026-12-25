package game.scenes.lands.shared.classes
{
   public class Location
   {
      
      public var x:int;
      
      public var y:int;
      
      public function Location(lx:int = 0, ly:int = 0)
      {
         super();
         this.x = lx;
         this.y = ly;
      }
      
      public function setTo(nx:int, ny:int) : void
      {
         this.x = nx;
         this.y = ny;
      }
      
      public function fromString(s:String, radix:int = 16) : void
      {
         var a:Array = s.split(",");
         this.x = parseInt(a[0],radix);
         this.y = parseInt(a[1],radix);
      }
      
      public function toString() : String
      {
         return this.x.toString(16) + "," + this.y.toString(16);
      }
   }
}

