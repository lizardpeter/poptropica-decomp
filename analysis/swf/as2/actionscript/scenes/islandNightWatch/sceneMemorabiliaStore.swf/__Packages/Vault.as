class Vault extends MovieClip
{
   var card;
   var isOpen;
   var onVaultClosed;
   var onVaultOpened;
   function Vault()
   {
      super();
      this.isOpen = false;
   }
   function vaultOpened()
   {
      this.isOpen = true;
      this.onVaultOpened();
   }
   function vaultClosed()
   {
      this.isOpen = false;
      this.onVaultClosed();
   }
   function doOpen()
   {
      this.gotoAndPlay("open");
   }
   function doClose()
   {
      this.gotoAndPlay("close");
   }
   function takeCard()
   {
      this.card._visible = false;
   }
   function putCard()
   {
      this.card._visible = true;
   }
   function setState(s)
   {
      this.gotoAndStop(s);
   }
}
