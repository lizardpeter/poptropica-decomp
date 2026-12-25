class game.character.Player extends game.character.Character
{
   function Player(clip)
   {
      super(clip);
      super.type = game.character.CharacterType.PLAYER;
   }
}
