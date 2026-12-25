class entity.character.NpcLook extends entity.character.Look
{
   var _eyes;
   var _facial;
   var _gender;
   var _hair;
   var _hairColor;
   var _item;
   var _look;
   var _marks;
   var _mouth;
   var _npcFormat;
   var _overpants;
   var _overshirt;
   var _pack;
   var _pants;
   var _shirt;
   var _skinColor;
   function NpcLook(gender, skinColor, hairColor, eyes, mouth, marks, facial, hair, shirt, pants, pack, item, overshirt, overpants)
   {
      super(gender,skinColor,hairColor,undefined,undefined,eyes,marks,pants,undefined,shirt,hair,mouth,item,pack,facial,overshirt,overpants);
      this._look = arguments;
      this._npcFormat = true;
   }
   function set fullLook(look)
   {
      this._look = look;
      this._gender = look[0];
      this._skinColor = look[1];
      this._hairColor = look[2];
      this._eyes = look[3];
      this._marks = look[4];
      this._pants = look[5];
      this._shirt = look[6];
      this._hair = look[7];
      this._mouth = look[8];
      this._item = look[9];
      this._pack = look[10];
      this._facial = look[11];
      this._overshirt = look[12];
      this._overpants = look[13];
   }
}
