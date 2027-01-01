package net.Louissi.Frey.utils
{
   import flash.utils.getTimer;
   import net.Louissi.Frey.dataType.RessourceType;
   import net.Louissi.Frey.dataType.UnitType;
   import net.louissi.GameEngine.Managers.SoundManager;
   import net.louissi.GameEngine.Utils.MathUtils;
   
   public class SoundUtils
   {
      
      private static var soundBefore:int;
      
      public static var maxDist:Number = 1000;
      
      private static const soundInterval:Number = 1000 / 3;
      
      public function SoundUtils()
      {
         super();
      }
      
      public static function Unit_Hit(param1:Number, param2:Boolean = false, param3:int = 1) : void
      {
         var _loc4_:Number = param1;
         var _loc5_:Number = _loc4_ / maxDist;
         var _loc6_:Number = Math.abs(_loc4_);
         var _loc7_:Number = Math.max(0,(maxDist - _loc6_) / maxDist);
         var _loc8_:String = "";
         switch(param3)
         {
            case UnitType.PLAYER_ARCHER:
            case UnitType.ENEMY_ARCHER:
            case UnitType.TROLL_ARCHER:
            case UnitType.PLAYER_SETTLER:
               if(param2)
               {
                  _loc8_ = "attack_arrow" + Math.ceil(Math.random() * 2);
               }
               else
               {
                  _loc8_ = "attack_sword" + Math.ceil(Math.random() * 5);
               }
               break;
            case UnitType.PLAYER_SWORDMAN:
            case UnitType.PLAYER_SPEARMAN:
            case UnitType.PLAYER_KNIGHT:
            case UnitType.PLAYER_HORSE_KNIGHT:
            case UnitType.PLAYER_HORSE_SWORDMAN:
            case UnitType.TROLL_SPEARMAN:
            case UnitType.TROLL_SWORDMAN:
            case UnitType.ENEMY_KING:
            case UnitType.ENEMY_SPEARMAN:
            case UnitType.ENEMY_SWORDMAN:
            case UnitType.ENEMY_KNIGHT:
            case UnitType.ENEMY_HORSE_KNIGHT:
               _loc8_ = "attack_sword" + Math.ceil(Math.random() * 5);
               break;
            case UnitType.PLAYER_WIZARD:
            case UnitType.ENEMY_WIZARD:
            case UnitType.TROLL_CHAMAN:
               _loc8_ = "attack_magic" + Math.ceil(Math.random() * 3);
               break;
            case UnitType.ENEMY_BERZERK:
               _loc8_ = "attack_blunt3";
         }
         if(_loc7_ > 0.1 && _loc8_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc8_,_loc7_,_loc5_);
         }
      }
      
      public static function Unit_Select(param1:Number, param2:int = 1) : void
      {
         var _loc3_:Number = param1;
         var _loc4_:Number = _loc3_ / maxDist;
         var _loc5_:Number = Math.abs(_loc3_);
         var _loc6_:Number = Math.max(0,(maxDist - _loc5_) / maxDist);
         var _loc7_:String = "";
         switch(param2)
         {
            case UnitType.ENEMY_ARCHER:
            case UnitType.ENEMY_SPEARMAN:
            case UnitType.ENEMY_SWORDMAN:
               _loc7_ = "enemy_footmen_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_KNIGHT:
            case UnitType.ENEMY_HORSE_KNIGHT:
               _loc7_ = "enemy_knight_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_WIZARD:
               _loc7_ = "enemy_wizard_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_BERZERK:
               _loc7_ = "enemy_berzerk_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_ARCHER:
               _loc7_ = "troll_archer_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_SPEARMAN:
            case UnitType.TROLL_SWORDMAN:
               _loc7_ = "troll_footmen_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_CHAMAN:
               _loc7_ = "troll_chaman_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_SETTLER:
            case UnitType.PLAYER_SPEARMAN:
            case UnitType.PLAYER_SWORDMAN:
            case UnitType.PLAYER_HORSE_SWORDMAN:
               _loc7_ = "player_footmen_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_ARCHER:
               _loc7_ = "player_archer_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_KNIGHT:
            case UnitType.PLAYER_HORSE_KNIGHT:
               _loc7_ = "player_knight_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.DARK_SPIDER:
            case UnitType.DARK_MOTHER_SPIDER:
               _loc7_ = "enemy_spider_select" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.WILD_CHICKEN:
               _loc7_ = "animal_chicken_die" + Math.ceil(Math.random() * 3);
               break;
            case UnitType.WILD_PIG:
               _loc7_ = "animal_pig_die";
               break;
            case UnitType.WILD_DEER:
               _loc7_ = "animal_deer_die";
         }
         if(_loc6_ > 0.1 && _loc7_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc7_,_loc6_,_loc4_);
         }
      }
      
      public static function Unit_Special(param1:Number, param2:int) : void
      {
         var _loc3_:int = getTimer() - soundBefore;
         soundBefore = getTimer();
         if(_loc3_ < soundInterval)
         {
            return;
         }
         var _loc4_:Number = param1;
         var _loc5_:Number = _loc4_ / maxDist;
         var _loc6_:Number = Math.abs(_loc4_);
         var _loc7_:Number = Math.max(0,(maxDist - _loc6_) / maxDist);
         var _loc8_:String = "";
         switch(param2)
         {
            case UnitType.ENEMY_BERZERK:
               _loc8_ = "enemy_berzerk_special";
               break;
            case UnitType.PLAYER_HORSE_KNIGHT:
               _loc8_ = "player_knight_special" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_WIZARD:
               _loc8_ = "player_wizard_special" + Math.ceil(Math.random() * 2);
         }
         if(_loc7_ > 0.1 && _loc8_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc8_,_loc7_,_loc5_);
         }
      }
      
      public static function Unit_SpecialHit(param1:Number, param2:int) : void
      {
         var _loc3_:int = getTimer() - soundBefore;
         soundBefore = getTimer();
         if(_loc3_ < soundInterval)
         {
            return;
         }
         var _loc4_:Number = param1;
         var _loc5_:Number = _loc4_ / maxDist;
         var _loc6_:Number = Math.abs(_loc4_);
         var _loc7_:Number = Math.max(0,(maxDist - _loc6_) / maxDist);
         var _loc8_:String = "";
         switch(param2)
         {
            case UnitType.ENEMY_BERZERK:
               _loc8_ = "enemy_berzerk_specialHit";
         }
         if(_loc7_ > 0.1 && _loc8_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc8_,_loc7_,_loc5_);
         }
      }
      
      public static function Unit_Hurt(param1:Number, param2:int = 1) : void
      {
         var _loc3_:Number = param1;
         var _loc4_:Number = _loc3_ / maxDist;
         var _loc5_:Number = Math.abs(_loc3_);
         var _loc6_:Number = Math.max(0,(maxDist - _loc5_) / maxDist);
         var _loc7_:String = "";
         switch(param2)
         {
            case UnitType.ENEMY_ARCHER:
            case UnitType.ENEMY_SPEARMAN:
            case UnitType.ENEMY_SWORDMAN:
               _loc7_ = "enemy_footmen_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_KNIGHT:
            case UnitType.ENEMY_HORSE_KNIGHT:
               _loc7_ = "enemy_knight_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_WIZARD:
               _loc7_ = "enemy_wizard_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.ENEMY_BERZERK:
               _loc7_ = "enemy_berzerk_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_ARCHER:
               _loc7_ = "troll_archer_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_SPEARMAN:
            case UnitType.TROLL_SWORDMAN:
               _loc7_ = "troll_footmen_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_CHAMAN:
               _loc7_ = "troll_chaman_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_SETTLER:
            case UnitType.PLAYER_SPEARMAN:
            case UnitType.PLAYER_SWORDMAN:
            case UnitType.PLAYER_HORSE_SWORDMAN:
               _loc7_ = "player_footmen_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_ARCHER:
               _loc7_ = "player_archer_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_CATAPULT:
               _loc7_ = "player_catapult_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_WIZARD:
               _loc7_ = "player_wizard_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_KNIGHT:
            case UnitType.PLAYER_HORSE_KNIGHT:
               _loc7_ = "player_knight_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.DARK_SPIDER:
            case UnitType.DARK_MOTHER_SPIDER:
               _loc7_ = "enemy_spider_hurt" + Math.ceil(Math.random() * 2);
               break;
            case UnitType.WILD_CHICKEN:
               _loc7_ = "animal_chicken_die" + Math.ceil(Math.random() * 3);
               break;
            case UnitType.WILD_PIG:
               _loc7_ = "animal_pig_die";
               break;
            case UnitType.WILD_DEER:
               _loc7_ = "animal_deer_die";
         }
         if(_loc6_ > 0.1 && _loc7_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc7_,_loc6_,_loc4_);
         }
      }
      
      public static function Unit_Die(param1:Number, param2:int = 1) : void
      {
         var _loc3_:Number = param1;
         var _loc4_:Number = _loc3_ / maxDist;
         var _loc5_:Number = Math.abs(_loc3_);
         var _loc6_:Number = Math.max(0,(maxDist - _loc5_) / maxDist);
         var _loc7_:String = "";
         var _loc8_:String = "_die";
         if(MathUtils.getRandomTrue(0.5))
         {
            Unit_Hurt(param1,param2);
            return;
         }
         switch(param2)
         {
            case UnitType.ENEMY_ARCHER:
            case UnitType.ENEMY_SPEARMAN:
            case UnitType.ENEMY_SWORDMAN:
               _loc7_ = "enemy_footmen" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.ENEMY_KNIGHT:
            case UnitType.ENEMY_HORSE_KNIGHT:
               _loc7_ = "enemy_knight" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.ENEMY_WIZARD:
               _loc7_ = "enemy_wizard" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.ENEMY_BERZERK:
               _loc7_ = "enemy_berzerk" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_ARCHER:
               _loc7_ = "troll_archer" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_SPEARMAN:
            case UnitType.TROLL_SWORDMAN:
               _loc7_ = "troll_footmen" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.TROLL_CHAMAN:
               _loc7_ = "troll_chaman" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_SETTLER:
            case UnitType.PLAYER_SPEARMAN:
            case UnitType.PLAYER_SWORDMAN:
            case UnitType.PLAYER_HORSE_SWORDMAN:
               _loc7_ = "player_footmen" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.PLAYER_ARCHER:
               _loc7_ = "player_archer" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_CATAPULT:
               _loc7_ = "player_catapult" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.PLAYER_WIZARD:
               _loc7_ = "player_wizard" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.PLAYER_KNIGHT:
            case UnitType.PLAYER_HORSE_KNIGHT:
               _loc7_ = "player_knight" + _loc8_ + Math.ceil(Math.random() * 3);
               break;
            case UnitType.DARK_SPIDER:
            case UnitType.DARK_MOTHER_SPIDER:
               _loc7_ = "enemy_spider" + _loc8_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.WILD_CHICKEN:
               _loc7_ = "animal_chicken_die" + Math.ceil(Math.random() * 3);
               break;
            case UnitType.WILD_PIG:
               _loc7_ = "animal_pig_die";
               break;
            case UnitType.WILD_DEER:
               _loc7_ = "animal_deer_die";
         }
         if(_loc6_ > 0.1 && _loc7_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc7_,_loc6_,_loc4_);
         }
      }
      
      public static function Unit_Action(param1:Number, param2:int = 1, param3:Boolean = false) : void
      {
         var _loc4_:Number = param1;
         var _loc5_:Number = _loc4_ / maxDist;
         var _loc6_:Number = Math.abs(_loc4_);
         var _loc7_:Number = Math.max(0,(maxDist - _loc6_) / maxDist);
         var _loc8_:String = "";
         var _loc9_:String = "action";
         if(param3)
         {
            _loc9_ += "Attack";
         }
         switch(param2)
         {
            case UnitType.PLAYER_SETTLER:
            case UnitType.PLAYER_SPEARMAN:
            case UnitType.PLAYER_SWORDMAN:
            case UnitType.PLAYER_HORSE_SWORDMAN:
               _loc8_ = "player_footmen_" + _loc9_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_ARCHER:
               _loc8_ = "player_archer_" + _loc9_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_KNIGHT:
            case UnitType.PLAYER_HORSE_KNIGHT:
               _loc8_ = "player_knight_" + _loc9_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_CATAPULT:
               _loc8_ = "player_catapult_" + _loc9_ + Math.ceil(Math.random() * 2);
               break;
            case UnitType.PLAYER_WIZARD:
               _loc8_ = "player_wizard_" + _loc9_ + Math.ceil(Math.random() * 2);
         }
         if(_loc7_ > 0.1 && _loc8_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc8_,_loc7_,_loc5_);
         }
      }
      
      public static function Settler_Gather(param1:Number, param2:int = 0) : void
      {
         var _loc3_:Number = param1;
         var _loc4_:Number = _loc3_ / maxDist;
         var _loc5_:Number = Math.abs(_loc3_);
         var _loc6_:Number = Math.max(0,(maxDist - _loc5_) / maxDist);
         var _loc7_:String = "";
         switch(param2)
         {
            case RessourceType.WOOD:
               _loc7_ = "player_settler_wood";
               break;
            case RessourceType.ROCK:
            case RessourceType.IRON:
            case RessourceType.GOLD:
               _loc7_ = "player_settler_mine";
               break;
            case RessourceType.PIG:
            case RessourceType.DEER:
            case RessourceType.CHICKEN:
               _loc7_ = "player_settler_food";
         }
         if(_loc6_ > 0.1 && _loc7_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc7_,_loc6_,_loc4_);
         }
      }
      
      public static function Settler_Build(param1:Number) : void
      {
         var _loc2_:Number = param1;
         var _loc3_:Number = _loc2_ / maxDist;
         var _loc4_:Number = Math.abs(_loc2_);
         var _loc5_:Number = Math.max(0,(maxDist - _loc4_) / maxDist);
         var _loc6_:String = "player_settler_build";
         if(_loc5_ > 0.1 && _loc6_ != "")
         {
            SoundManager.GetInstance().PlaySound(_loc6_,_loc5_,_loc3_);
         }
      }
      
      public static function Building_Build(param1:Number) : void
      {
         var _loc2_:Number = param1;
         var _loc3_:Number = _loc2_ / maxDist;
         var _loc4_:Number = Math.abs(_loc2_);
         var _loc5_:Number = Math.max(0,(maxDist - _loc4_) / maxDist);
         var _loc6_:String = "building_build";
         if(_loc5_ > 0.1)
         {
            SoundManager.GetInstance().PlaySound(_loc6_,_loc5_,_loc3_);
         }
      }
      
      public static function Building_Fall(param1:Number) : void
      {
         var _loc2_:Number = param1;
         var _loc3_:Number = _loc2_ / maxDist;
         var _loc4_:Number = Math.abs(_loc2_);
         var _loc5_:Number = Math.max(0,(maxDist - _loc4_) / maxDist);
         var _loc6_:String = "building_fall";
         if(_loc5_ > 0.1)
         {
            SoundManager.GetInstance().PlaySound(_loc6_,_loc5_,_loc3_);
         }
      }
   }
}

