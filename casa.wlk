object casa {
    var cuentaDeLaCasa = cuentaDeMantenimiento
    var gastosDelMes = 0    
        method gasto(monto){
            cuentaDeLaCasa.extraer(monto)
            gastosDelMes = gastosDelMes + monto
        }
        method cambioDeMes() {
            gastosDelMes = 0
        }
        method cuentaDeLaCasa(cuentaBancaria){
            cuentaDeLaCasa = cuentaBancaria
        }
        method saldo(){
            cuentaDeLaCasa.saldo()
        }
}        

object cuentaCorriente {
    var saldo = 0
    var gastosDelMes = 0
        method depositar(monto) {
            saldo = saldo + monto
        }
        method extraer(monto){
            saldo = saldo - monto
            gastosDelMes = gastosDelMes + monto
        }
        method saldo() {
            return saldo
        }
        method cambioDeMes(){
            gastosDelMes = 0
        }
}

object cuentaDeMantenimiento {
    var saldo = 0
    var gastosDelMes = 0
    var costoDeOperacion = 20
        method depositar(monto) {
             self.validarCostoDeOperacion(monto)
             saldo = saldo+ monto
        }     
        method extraer(monto){
            saldo = saldo - monto
            gastosDelMes = gastosDelMes + monto
        }
        method saldo() {
            return saldo
        }
        method cambioDeMes(){
            gastosDelMes = 0
        }
        method validarCostoDeOperacion(monto){
            if (not (monto > saldo)) {
                self.error ("No se puede depositar un monto menor al saldo actual")
            }
        }
 }

 object cuentaCombinada(){
    var saldo = 0
    var gastosDelMes = 0
    var cuentaPrimaria = cuentaCorriente
    var cuentaSecundaria = cuentaDeMantenimiento
        method depositar(monto){
            cuentaPrimaria.depositar(monto)
        }
        method extrater(monto){
            self.validarSaldoDeCuentaPrimaria()
        }
        method saldo(monto){
            return cuentaPrimaria.depositar(monto)
        }
        method saldoDeLaPrimaria(){
            return cuentaPrimaria.saldo()   
        }
        method saldoDeLaSecundaria(){
            return cuentaSecundaria.saldo()
        }
        method cambioDeMes(){
            gastosDelMes = 0
        }
        method validarSaldoDeCuentaPrimaria(){
            if (not cuentaPrimaria.saldo() == 0) self.error ("el saldo es 0")
        }
 }
