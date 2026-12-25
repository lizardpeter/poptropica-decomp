class Player extends Actor
{
   function Player(scope, position, asset)
   {
      super(scope,position,asset);
      trace("Player :: new Player :: " + arguments);
   }
   function toString()
   {
      return "Player";
   }
}
