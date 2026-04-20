// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaEsuatini
 * @dev Registro de densidad de nutrientes y estabilidad de mezclas fermentadas.
 * Serie: Sabores de Africa (39/54)
 */
contract CulturaEsuatini {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 densidadProteica;   // Concentracion de nutrientes (1-100)
        uint256 balanceFermentacion; // Nivel de acidez lactica (1-10)
        bool usaGranosAncestrales;  // Validador de uso de sorgo/mijo
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Emasi emabele (Ingenieria de Fermentacion)
        registrarPlato(
            "Emasi emabele", 
            "Sorgo molido, leche agria fermentada (Emasi).",
            "Mezcla de sorgo cocido con leche fermentada para estabilizar proteinas y facilitar la digestion.",
            85, 
            9, 
            true
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _densidad, 
        uint256 _fermentacion,
        bool _granos
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        require(_fermentacion <= 10, "Escala de fermentacion excedida");

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            densidadProteica: _densidad,
            balanceFermentacion: _fermentacion,
            usaGranosAncestrales: _granos,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }
}
