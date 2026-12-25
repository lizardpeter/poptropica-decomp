package game.scenes.mocktropica.robotBossBattle.classes
{
   public class State
   {
      
      public var id:String;
      
      public var onEnter:Function;
      
      public var onLeave:Function;
      
      public function State(name:String, enter:Function = null, leave:Function = null)
      {
         super();
         this.id = name;
         this.onEnter = enter;
         this.onLeave = leave;
      }
   }
}

