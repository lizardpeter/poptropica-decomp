class MsgBox extends MovieClip
{
   var btnClose;
   var btnOk;
   var fld;
   var growBox;
   var user;
   function MsgBox()
   {
      super();
      this.btnOk.onRelease = function()
      {
         this._parent.doOk();
         TradeMask.DoHide();
      };
      this.fld.autoSize = true;
      this._x = com.poptropica.models.PopModelConst.gameplayWidth / 2;
      this._y = com.poptropica.models.PopModelConst.gameplayHeight / 2;
   }
   function doMsg(s, u)
   {
      TradeMask.DoShow();
      TradeIsland.FixField(this.fld,s,true);
      this.fld._y = (- this.fld._height) / 2;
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
