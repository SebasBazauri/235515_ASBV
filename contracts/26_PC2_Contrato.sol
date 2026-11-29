// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

interface IPC2Contrato {
    function esUnSocio(address cuenta) external view returns (bool);
    function obtenerDonacion(address cuenta) external view returns (uint256);
}

contract ConsultaSocios {

    IPC2Contrato public contratoExterno;

    constructor(address direccionContrato) {
        contratoExterno = IPC2Contrato(direccionContrato);
    }

    function consultarSocio(address cuenta) public view returns (bool) {
        return contratoExterno.esUnSocio(cuenta);
    }

    function consultarDonacion(address cuenta) public view returns (uint256) {
        return contratoExterno.obtenerDonacion(cuenta);
    }
}
