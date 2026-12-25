class MsgBox extends MovieClip
{
   function MsgBox()
   {
      super();
      this.btnOk.onRelease = function()
      {
         this._parent.doOk();
         TradeMask.DoHide();
      };
      this.fld.autoSize = true;
      this._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
      this._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
   }
   function doMsg(s, u) /*: 4 3 2 */
   {
      TradeMask.DoShow();
      TradeIsland.FixField(this.fld, s, true);
      this.fld._y = -this.fld._height / 2;
      this.growBox._height = this.fld._height + 40;
      this.btnOk._y = this.btnClose._y = this.growBox._height / 2;
      this.btnClose._visible = false;
      this.user = u;
      this._visible = true;
   }
   function doOk()
   {
      this._visible = false;
      this.user.msgDone(1);
   }
}
