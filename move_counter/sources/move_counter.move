module 0x1::counter {
    // Estructura del estado del contador con visibilidad pública y capacidad drop
    public struct Counter has store, drop {
        value: u64,
    }

    // Inicializa el contador
    public fun initialize(): Counter {
        Counter { value: 0 }
    }

    // Incrementa el contador
    public fun increment(counter: &mut Counter) {
        counter.value = counter.value + 1;
    }

    // Obtiene el valor actual del contador
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }

    // Pruebas dentro del mismo archivo
    #[test]
    public fun test_counter() {
        let mut my_counter = initialize();
        assert!(get_value(&my_counter) == 0);
        increment(&mut my_counter);
        assert!(get_value(&my_counter) == 1);
        increment(&mut my_counter);
        assert!(get_value(&my_counter) == 2);
    }
}