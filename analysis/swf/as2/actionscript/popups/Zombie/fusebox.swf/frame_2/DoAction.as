function resetSwitches()
{
   i = 0;
   while(i < 15)
   {
      this["b" + i].cnt = 0;
      i++;
   }
}
function setLights()
{
   i = 0;
   while(i < 15)
   {
      if(this["b" + i].cnt == 0)
      {
         this["b" + i].gotoAndStop(3);
         _root.camera.scene.lightsArray[i] = 3;
      }
      else if(this["b" + i].cnt == 1)
      {
         this["b" + i].gotoAndStop(1);
         _root.camera.scene.lightsArray[i] = 1;
      }
      else
      {
         this["b" + i].gotoAndStop(2);
         _root.camera.scene.lightsArray[i] = 2;
      }
      i++;
   }
   _root.camera.scene.updateLights();
}
function checkLights()
{
   resetSwitches();
   i = 0;
   while(i < switchArray.length)
   {
      j = 0;
      while(j < switchArray[i].length)
      {
         if(this["s" + i]._currentframe == 1)
         {
            switchNo = switchArray[i][j];
            this["b" + switchNo].cnt++;
         }
         j++;
      }
      i++;
   }
   setLights();
}
switchArray = new Array();
switchArray[0] = [1,2,5,14];
switchArray[1] = [1,6,12,13];
switchArray[2] = [0,6,10,14];
switchArray[3] = [0,4,5];
switchArray[4] = [3,10,12];
switchArray[5] = [3,13];
switchArray[6] = [7,8];
switchArray[7] = [7,9,11];
switchArray[8] = [4];
switchesArray = new Array();
switchesArray = _root.camera.scene.switchesArray;
i = 0;
while(i < 9)
{
   if(switchesArray[i] == 1)
   {
      this["s" + i].gotoAndStop(1);
   }
   else
   {
      this["s" + i].gotoAndStop(2);
   }
   i++;
}
i = 0;
while(i < 9)
{
   this["s" + i].onPress = function()
   {
      num = parseFloat(this._name.toString().substr(1));
      if(this._currentframe == 2)
      {
         this.gotoAndStop(1);
         _root.camera.scene.switchesArray[num] = 1;
      }
      else
      {
         this.gotoAndStop(2);
         _root.camera.scene.switchesArray[num] = 2;
      }
      checkLights();
   };
   i++;
}
_root.closePopupFunction = function()
{
   _root.camera.scene.panLights();
};
checkLights();
