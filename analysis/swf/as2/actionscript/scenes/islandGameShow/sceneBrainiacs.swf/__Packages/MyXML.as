class MyXML extends XML
{
   var onLoad;
   var readyMsg;
   var user;
   function MyXML(client, msg)
   {
      super();
      this.ignoreWhite = true;
      this.onLoad = this.doReady;
      this.user = client;
      this.readyMsg = msg;
   }
   function doReady(success)
   {
      this.readyMsg.apply(this.user,[success]);
   }
   static function RemoveNewlines(txt)
   {
      return txt.split("\n").join("");
   }
   static function GetNodeText(n)
   {
      return n.firstChild.nodeValue;
   }
}
