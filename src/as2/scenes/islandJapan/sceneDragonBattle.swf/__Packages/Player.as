class Player extends Actor
{
   function Player(scope, position, asset) /*: 6 5 3 4 */
   {
      super(scope, position, asset);
      trace("Player :: new Player :: " + arguments);
   }
   function toString()
   {
      return "Player";
   }
}
