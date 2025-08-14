module 0x0::counter {

    use sui::event;

    /// Evento para mostrar el valor del contador
    public struct CounterIncrementedEvent has copy, drop {
        new_value: u64,
    }

    /// Objeto contador
    public struct Counter has key, store {
        id: object::UID,
        value: u64,
    }

    /// Inicializa un contador y lo transfiere al remitente
    #[allow(lint(self_transfer))]
    public fun initialize(ctx: &mut TxContext) {
        let counter = Counter {
            id: object::new(ctx),
            value: 0,
        };
        transfer::transfer(counter, tx_context::sender(ctx));
    }

    /// Incrementa el contador y emite un evento
    public fun increment(counter: &mut Counter, _ctx: &mut TxContext) {
        counter.value = counter.value + 1;

        // Emitimos un evento con el nuevo valor
        event::emit(CounterIncrementedEvent {
            new_value: counter.value,
        });
    }

    /// Obtiene el valor actual del contador
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }

    /// Test unitario
    #[test]
    public fun test_counter() {
        let mut ctx = tx_context::dummy();
        let mut my_counter = Counter {
            id: object::new(&mut ctx),
            value: 0,
        };

        assert!(get_value(&my_counter) == 0);
        increment(&mut my_counter, &mut ctx);
        assert!(get_value(&my_counter) == 1);
        increment(&mut my_counter, &mut ctx);
        assert!(get_value(&my_counter) == 2);

        let Counter { id, value: _ } = my_counter;
        object::delete(id);
    }
}
