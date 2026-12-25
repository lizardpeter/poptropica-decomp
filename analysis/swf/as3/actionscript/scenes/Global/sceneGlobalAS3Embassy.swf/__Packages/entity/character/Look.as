class entity.character.Look
{
   var _eyelidPosition;
   var _eyes;
   var _facial;
   var _gender;
   var _hair;
   var _hairColor;
   var _item;
   var _lineColor;
   var _lineWidth;
   var _look;
   var _marks;
   var _mouth;
   var _overpants;
   var _overshirt;
   var _pack;
   var _pants;
   var _shirt;
   var _skinColor;
   var _npcFormat = false;
   function Look(gender, skinColor, hairColor, lineColor, eyelidPosition, eyes, marks, pants, lineWidth, shirt, hair, mouth, item, pack, facial, overshirt, overpants)
   {
      this._look = new Array(gender,skinColor,hairColor,lineColor,eyelidPosition,eyes,marks,pants,lineWidth,shirt,hair,mouth,item,pack,facial,overshirt,overpants);
      this._gender = gender;
      this._skinColor = skinColor;
      this._hairColor = hairColor;
      this._lineColor = lineColor;
      this._eyelidPosition = eyelidPosition;
      this._eyes = eyes;
      this._marks = marks;
      this._pants = pants;
      this._lineWidth = lineWidth;
      this._shirt = shirt;
      this._hair = hair;
      this._mouth = mouth;
      this._item = item;
      this._pack = pack;
      this._facial = facial;
      this._overshirt = overshirt;
      this._overpants = overpants;
   }
   function get fullLook()
   {
      return this._look;
   }
   function set fullLook(look)
   {
      this._look = look;
      this._gender = look[0];
      this._skinColor = look[1];
      this._hairColor = look[2];
      this._lineColor = look[3];
      this._eyelidPosition = look[4];
      this._eyes = look[5];
      this._marks = look[6];
      this._pants = look[7];
      this._lineWidth = look[8];
      this._shirt = look[9];
      this._hair = look[10];
      this._mouth = look[11];
      this._item = look[12];
      this._pack = look[13];
      this._facial = look[14];
      this._overshirt = look[15];
      this._overpants = look[16];
   }
   function get npcFormat()
   {
      return this._npcFormat;
   }
   function get gender()
   {
      return this._gender;
   }
   function set gender(gender)
   {
      this._gender = gender;
      this._look[0] = gender;
   }
   function get skinColor()
   {
      return this._skinColor;
   }
   function set skinColor(skinColor)
   {
      this._skinColor = skinColor;
      this._look[1] = skinColor;
   }
   function get hairColor()
   {
      return this._hairColor;
   }
   function set hairColor(hairColor)
   {
      this._hairColor = hairColor;
      this._look[2] = hairColor;
   }
   function get lineColor()
   {
      return this._lineColor;
   }
   function set lineColor(lineColor)
   {
      this._lineColor = lineColor;
      this._look[3] = lineColor;
   }
   function get eyelidPosition()
   {
      return this._eyelidPosition;
   }
   function set eyelidPosition(eyelidPosition)
   {
      this._eyelidPosition = eyelidPosition;
      this._look[4] = eyelidPosition;
   }
   function get eyes()
   {
      return this._eyes;
   }
   function set eyes(eyes)
   {
      this._eyes = eyes;
      this._look[5] = eyes;
   }
   function get marks()
   {
      return this._marks;
   }
   function set marks(marks)
   {
      this._marks = marks;
      this._look[6] = marks;
   }
   function get pants()
   {
      return this._pants;
   }
   function set pants(pants)
   {
      this._pants = pants;
      this._look[7] = pants;
   }
   function get lineWidth()
   {
      return this._lineWidth;
   }
   function set lineWidth(lineWidth)
   {
      this._lineWidth = lineWidth;
      this._look[8] = lineWidth;
   }
   function get shirt()
   {
      return this._shirt;
   }
   function set shirt(shirt)
   {
      this._shirt = shirt;
      this._look[9] = shirt;
   }
   function get hair()
   {
      return this._hair;
   }
   function set hair(hair)
   {
      this._hair = hair;
      this._look[10] = hair;
   }
   function get mouth()
   {
      return this._mouth;
   }
   function set mouth(mouth)
   {
      this._mouth = mouth;
      this._look[11] = mouth;
   }
   function get item()
   {
      return this._item;
   }
   function set item(item)
   {
      this._item = item;
      this._look[12] = item;
   }
   function get pack()
   {
      return this._pack;
   }
   function set pack(pack)
   {
      this._pack = pack;
      this._look[13] = pack;
   }
   function get facial()
   {
      return this._facial;
   }
   function set facial(facial)
   {
      this._facial = facial;
      this._look[14] = facial;
   }
   function get overshirt()
   {
      return this._overshirt;
   }
   function set overshirt(overshirt)
   {
      this._overshirt = overshirt;
      this._look[15] = overshirt;
   }
   function get overpants()
   {
      return this._overpants;
   }
   function set overpants(overpants)
   {
      this._overpants = overpants;
      this._look[16] = overpants;
   }
}
