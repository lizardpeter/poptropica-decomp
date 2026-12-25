class game.character.npc.Host extends game.character.npc.Npc
{
   function Host(clip)
   {
      super(clip);
      super.type = game.character.CharacterType.HOST;
      delete clip.onPress;
      delete clip.onRelease;
      delete clip.onRollOver;
   }
}
