function init()
{
   var _loc2_ = backVector.codes;
   var _loc3_ = _root.camera.scene.char;
   if(!_loc3_.avatar.checkEvent("villain_gotCode"))
   {
      if(_loc3_.avatar.checkEvent("villain_gotCode2"))
      {
         initCode(_loc2_.code3);
      }
      else if(_loc3_.avatar.checkEvent("villain_gotCode1"))
      {
         _loc2_.code3._visible = false;
         initCode(_loc2_.code2);
      }
      else
      {
         _loc2_.code3._visible = _loc2_.code2._visible = false;
         initCode(_loc2_.code1);
      }
   }
}
function initCode(code)
{
   var _loc3_ = _root.camera.scene.curVillainCode;
   if(_loc3_ == null)
   {
      code.codeClip0._visible = code.codeClip1._visible = code.codeClip2._visible = code.codeClip3._visible = false;
      return undefined;
   }
   if((_loc3_ & 1) == 0)
   {
      code.codeClip0._visible = false;
   }
   if((_loc3_ & 2) == 0)
   {
      code.codeClip1._visible = false;
   }
   if((_loc3_ & 4) == 0)
   {
      code.codeClip2._visible = false;
   }
   if((_loc3_ & 8) == 0)
   {
      code.codeClip3._visible = false;
   }
}
interactive = false;
init();
