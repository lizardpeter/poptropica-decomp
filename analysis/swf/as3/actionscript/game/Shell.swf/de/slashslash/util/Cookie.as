package de.slashslash.util
{
   import flash.external.ExternalInterface;
   
   public class Cookie
   {
      
      private static var _initialized:Boolean = false;
      
      private static const GET_COOKIE:String = "cookieGetCookie";
      
      private static const SET_COOKIE:String = "cookieSetCookie";
      
      private static var FUNCTION_GET_COOKIE:String = "function () { if (document.cookieGetCookie == null) {cookieGetCookie = function (name) { if (document.cookie) {cookies = document.cookie.split(\'; \');for (i = 0; i < cookies.length; i++) {param = cookies[i].split(\'=\', 2);if (decodeURIComponent(param[0]) == name) {value = decodeURIComponent(param[1]);return value;}}}return null;};}}";
      
      private static var FUNCTION_SET_COOKIE:String = "function () { if (document.cookieSetCookie == null) {cookieSetCookie = function (name, value) { document.cookie = name + \'=\' + value;};}}";
      
      private var _name:String;
      
      private var _value:String;
      
      private var _isNew:Boolean;
      
      public function Cookie(param1:String)
      {
         super();
         Cookie.initialize();
         this._name = param1;
         this._value = ExternalInterface.call("cookieGetCookie",param1) as String;
         this._isNew = this._value == null;
      }
      
      private static function initialize() : void
      {
         if(Cookie._initialized)
         {
            return;
         }
         if(!ExternalInterface.available)
         {
            throw new Error("ExternalInterface is not available in this container. Internet Explorer ActiveX, Firefox, Mozilla 1.7.5 and greater, or other browsers that support NPRuntime are required.");
         }
         ExternalInterface.call(FUNCTION_GET_COOKIE);
         ExternalInterface.call(FUNCTION_SET_COOKIE);
         Cookie._initialized = true;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get value() : String
      {
         return this._value;
      }
      
      public function set value(param1:String) : void
      {
         this._value = param1;
         ExternalInterface.call("cookieSetCookie",this._name,this._value);
      }
      
      public function get isNew() : Boolean
      {
         return this._isNew;
      }
   }
}

