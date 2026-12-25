class game.character.npc.Busboy extends game.character.npc.Npc
{
   function Busboy(clip)
   {
      super(clip);
      super.__set__type(game.character.CharacterType.BUSBOY);
      delete clip.onPress;
      delete clip.onRelease;
      delete clip.onRollOver;
   }
}
