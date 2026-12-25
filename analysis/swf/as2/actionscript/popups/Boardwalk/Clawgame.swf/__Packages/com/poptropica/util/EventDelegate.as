class com.poptropica.util.EventDelegate
{
   function EventDelegate()
   {
   }
   static function create(scope, method)
   {
      var params = arguments.splice(2,arguments.length - 2);
      var proxyFunc = function()
      {
         method.apply(scope,arguments.concat(params));
      };
      return proxyFunc;
   }
}
