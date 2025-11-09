module tip_jar::tip_jar;//prima linie tot timpul dintr un modul :declararea modulului,tipul pachetului si numele moduluui
//primul tip_jar nume proiect cel de al doilea tipul modului

use sui::sui::SUI;
use sui::coin::Coin;

public struct TipJar has key{
    id:UID,//primul pt ca are key
    amount:u64,
    no_of_tips:u64,
    owner:address,
}

fun init(ctx: &mut TxContext)//TxContext nu se trimite niciodata
{
    let tip_jar=TipJar{//ce e cu roz  nu scriem
        id: object::new(ctx),
        amount:0,
        no_of_tips:0,
        owner:ctx.sender(),
    };

    sui::transfer::share_object(tip_jar);

}

public fun tip(tip_jar: &mut TipJar,payment: Coin<SUI>,ctx: &mut TxContext)//contextul e injectat si indifierent ca il folosesti sau nu trebuie pus ultimul
{
    tip_jar.no_of_tips=tip_jar.no_of_tips+1;
    tip_jar.amount=tip_jar.amount +payment.balance().value();

    sui::transfer::public_transfer(payment,tip_jar.owner);

}