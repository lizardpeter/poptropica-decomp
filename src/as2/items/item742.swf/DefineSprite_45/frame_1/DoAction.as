interactive = true;
backVector.cup_mc._visible = false;
backVector.fill_mc._visible = false;
backVector.swirl_mc._visible = false;
local_data = _root.camera.scene.char.avatar.FunBrain_so;
if(local_data.data.backlot_coffeePopRight)
{
   coffeePopRightArr = local_data.data.backlot_coffeePopRight.toString().split("|");
   if(coffeePopRightArr[0].toString().length < 1 || coffeePopRightArr[0].toString() == undefined || coffeePopRightArr[0].toString() == null || coffeePopRightArr[0].toString() == "undefined")
   {
      nodata = true;
   }
   else
   {
      sizeItem = parseFloat(coffeePopRightArr[0]);
      menuItem = parseFloat(coffeePopRightArr[1]);
      caffItem = parseFloat(coffeePopRightArr[2]);
   }
}
else
{
   nodata = true;
}
if(local_data.data.backlot_coffeePopLeft)
{
   coffeePopLeftArr = local_data.data.backlot_coffeePopLeft.toString().split("|");
   if(coffeePopLeftArr[0].toString().length < 1 || coffeePopLeftArr[0].toString() == undefined || coffeePopLeftArr[0].toString() == null || coffeePopLeftArr[0].toString() == "undefined")
   {
      nodatal = true;
   }
}
else
{
   nodatal = true;
}
menuArray = ["Espresso", "Macchiato", "Con Panna", "Latte", "Mocha", "Americano", "Cappuccino"];
sizeArray = ["Behemoth", "Leviathan", "Infant"];
caffArray = ["Mega", "Full", "Decaf"];
if(nodata)
{
   sizeItem = 2;
}
backVector.size_txt.text = sizeArray[sizeItem] + "-Sized Coffee";
sizeFr = sizeItem + 1;
backVector.cup_mc.gotoAndStop(sizeFr);
backVector.fill_mc.gotoAndStop(sizeFr);
backVector.swirl_mc.gotoAndStop(sizeFr);
if(caffItem)
{
   switch(caffItem)
   {
      case 0:
         clr = 5125148;
         break;
      case 1:
         clr = 9460278;
         break;
      case 2:
         clr = 14451006;
         break;
   }
   myClr = new Color(backVector.fill_mc);
   myClr.setRGB(clr);
}
if(nodata)
{
   backVector.coffee_txt.text = "Empty";
   backVector.cup_mc._visible = true;
}
else
{
   backVector.coffee_txt.text = caffArray[caffItem] + " " + menuArray[menuItem];
   backVector.cup_mc._visible = true;
   backVector.fill_mc._visible = true;
   backVector.swirl_mc._visible = true;
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.char.avatar.checkItem(748) && _root.camera.scene.char.avatar.checkItem(742))
   {
      if(nodata == true || nodatal == true)
      {
         _root.manualSay(_root.camera.scene.char, "Both cups need to be filled\nbefore I can use them.");
      }
      else
      {
         _root.popup("Backlot/mixCoffee.swf", true, true);
      }
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith it right now.");
   }
   _root.closePopup();
};
