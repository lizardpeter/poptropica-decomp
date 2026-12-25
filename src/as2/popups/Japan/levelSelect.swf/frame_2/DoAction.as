level1.desc = ["FortressClimb", 50, 7000];
level2.desc = ["Fortress1", 1707, 852];
level3.desc = ["Fortress2", 150, 512];
level4.desc = ["Fortress3", 150, 230];
level5.desc = ["Fortress4", 180, 200];
level6.desc = ["InnerSanctum", 180, 620];
level1.labelText = "Fortress\nCliff";
level2.labelText = "Fortress\nRooftops";
level3.labelText = "Interior\nLevel 1";
level4.labelText = "Interior\nLevel 2";
level5.labelText = "Interior\nLevel 3";
level6.labelText = "Inner\nSanctum";
filterRef._visible = false;
savedFilters = filterRef.filters;
for(i = 1; i <= 6; i++)
{
   level = this["level" + i];
   level.fldLabel.text = level.labelText;
   eventName = "japan_startedLevel" + i;
   if(i == 1 || _root.avatar.checkEvent(eventName))
   {
      level.onRollOver = function()
      {
         _root.useArrow();
         this._xscale = this._yscale = 105;
      };
      level.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
         this._xscale = this._yscale = 100;
      };
      level.onRelease = function()
      {
         this._xscale = this._yscale = 100;
         _root.char.exitRoom(this);
      };
   }
   else
   {
      level.filters = savedFilters;
      level._alpha = 25;
   }
}
