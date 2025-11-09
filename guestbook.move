module guestbook::guestbook {
    use sui::event;

    //Structura pentru o intrare în guestbook
    public struct GuestbookEntry has copy, drop {
        message: vector<u8>,
        sender: address,
    }

    // Eveniment emis când cineva semnează guestbook-ul
    public struct SignedEvent has copy, drop {
        message: vector<u8>,
        sender: address,
    }

    // Funcție pentru a semna guestbook-ul
    public entry fun sign(message: vector<u8>, ctx: &mut TxContext) {
        let sender = ctx.sender();
        
        // Emite un eveniment
        event::emit(SignedEvent {
            message,
            sender,
        });
    }
}
