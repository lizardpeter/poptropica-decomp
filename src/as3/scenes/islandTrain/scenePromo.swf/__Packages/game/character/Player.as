class game.character.Player extends game.character.Character
{
   function Player(clip)
   {
      super(clip);
      super.__set__type(game.character.CharacterType.PLAYER);
   }
}
