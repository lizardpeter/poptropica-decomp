package com.poptropica.interfaces
{
   import game.data.dlc.TransactionRequestData;
   
   public interface IProductStore
   {
      
      function isSupported() : Boolean;
      
      function isAvailable() : Boolean;
      
      function requestTransaction(param1:TransactionRequestData) : void;
      
      function printTransaction(param1:Object) : void;
      
      function useLowerCase() : Boolean;
   }
}

