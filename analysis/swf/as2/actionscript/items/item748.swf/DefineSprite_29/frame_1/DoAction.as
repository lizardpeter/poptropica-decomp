interactive = true;
backVector.fill_mc._visible = false;
backVector.swirl_mc._visible = false;
local_data = _root.camera.scene.char.avatar.FunBrain_so;
if(local_data.data.backlot_coffeePopKirk_menuItem)
{
   menuItem = local_data.data.backlot_coffeePopKirk_menuItem;
}
if(local_data.data.backlot_coffeePopKirk_caffColor)
{
   caffColor = local_data.data.backlot_coffeePopKirk_caffColor;
}
if(menuItem.toString().length < 1 || menuItem.toString() == undefined || menuItem.toString() == null || menuItem.toString() == "undefined")
{
   nodata = true;
}
myClr = new Color(backVector.fill_mc);
myClr.setRGB(caffColor);
if(nodata)
{
   backVector.coffee_txt.text = "Empty";
}
else
{
   backVector.coffee_txt.text = "Filled with " + menuItem;
   backVector.fill_mc._visible = true;
   backVector.swirl_mc._visible = true;
}
