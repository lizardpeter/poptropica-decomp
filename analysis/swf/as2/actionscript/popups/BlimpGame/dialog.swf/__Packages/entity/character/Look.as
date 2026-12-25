class entity.character.Look
{
   var _look;
   var _npcFormat;
   function Look(look, npcFormat)
   {
      this._look = look;
      this._npcFormat = npcFormat;
   }
   function get fullLook()
   {
      return this._look;
   }
   function set fullLook(look)
   {
      this._look = look;
   }
   function get npcFormat()
   {
      return this._npcFormat;
   }
}
