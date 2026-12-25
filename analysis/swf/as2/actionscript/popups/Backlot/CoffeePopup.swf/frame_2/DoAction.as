function setMenu(num)
{
   i = 0;
   while(i <= 6)
   {
      if(num == i)
      {
         this["m" + i].gotoAndStop(2);
         menuItem = i;
      }
      else
      {
         this["m" + i].gotoAndStop(1);
      }
      i++;
   }
   showCoffee();
}
function setSizes(num)
{
   i = 0;
   while(i <= 3)
   {
      if(num == i)
      {
         this["s" + i].gotoAndStop(2);
         sizeItem = i;
      }
      else
      {
         this["s" + i].gotoAndStop(1);
      }
      i++;
   }
   showCoffee();
}
function setCaff(num)
{
   i = 0;
   while(i <= 2)
   {
      if(num == i)
      {
         this["c" + i].gotoAndStop(2);
         caffItem = i;
      }
      else
      {
         this["c" + i].gotoAndStop(1);
      }
      i++;
   }
   showCoffee();
}
function showCoffee()
{
   cup_mc.gotoAndStop("f_" + sizeItem + "_" + menuItem + "_" + caffItem);
}
menuItem = random(7);
sizeItem = 2;
caffItem = random(2) + 1;
funfact._visible = false;
pleasewait._visible = false;
funfact.btn.useHandCursor = false;
soldoutespresso.btn.useHandCursor = false;
soldoutlatte.btn.useHandCursor = false;
local_data = _root.camera.scene.char.avatar.FunBrain_so;
if(_root.camera.scene.shopName == "Left")
{
   soldoutlatte._visible = false;
   if(menuItem == 0)
   {
      menuItem = random(6) + 1;
   }
}
else
{
   soldoutespresso._visible = false;
   if(menuItem == 3)
   {
      menuItem = random(3) + 4;
   }
}
i = 0;
while(i <= 6)
{
   this["m" + i].onRollOver = function()
   {
      this.gotoAndStop(2);
   };
   this["m" + i].onRollOut = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      if(_loc2_ != menuItem)
      {
         this.gotoAndStop(1);
      }
   };
   this["m" + i].onPress = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      setMenu(_loc2_);
   };
   i++;
}
i = 0;
while(i <= 2)
{
   this["s" + i].onRollOver = function()
   {
      this.gotoAndStop(2);
   };
   this["s" + i].onRollOut = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      if(_loc2_ != sizeItem)
      {
         this.gotoAndStop(1);
      }
   };
   this["s" + i].onPress = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      setSizes(_loc2_);
   };
   i++;
}
i = 0;
while(i <= 2)
{
   this["c" + i].onRollOver = function()
   {
      this.gotoAndStop(2);
   };
   this["c" + i].onRollOut = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      if(_loc2_ != caffItem)
      {
         this.gotoAndStop(1);
      }
   };
   this["c" + i].onPress = function()
   {
      var _loc2_ = parseFloat(this._name.toString().substr(1));
      setCaff(_loc2_);
   };
   i++;
}
buy_btn.onPress = function()
{
   funfact.gotoAndStop(random(10) + 1);
   funfact._visible = true;
   pleasewait._visible = true;
   buy_btn._alpha = 20;
   _root.takeClick._visible = true;
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      pleasewait._visible = false;
      if(_root.camera.scene.shopName == "Left")
      {
         local_data.data.backlot_coffeePopLeft = sizeItem + "|" + menuItem + "|" + caffItem;
      }
      else
      {
         local_data.data.backlot_coffeePopRight = sizeItem + "|" + menuItem + "|" + caffItem;
      }
      _root.camera.scene.getCoffee();
   }
   ,6000);
};
setMenu(menuItem);
setSizes(sizeItem);
setCaff(caffItem);
