package game.scenes.mocktropica.shared
{
   public class Achievement
   {
      
      public var name:String;
      
      public var description:String;
      
      public var id:String;
      
      public var frame:int;
      
      public function Achievement(index:int, the_id:String, name:String, desc:String = "")
      {
         super();
         this.frame = index;
         this.id = the_id;
         this.name = name;
         this.description = desc;
      }
   }
}

