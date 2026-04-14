<?php

/**
 * Classe de exemplo com propriedades e métodos mágicos em PHP
 * 
 * Esta classe demonstra o uso de:
 * - __get() e __set() para interceptar acesso a propriedades
 * - __isset() e __unset() para verificar e remover propriedades
 * - __call() e __callStatic() para interceptar chamadas de métodos
 * - __toString() para conversão para string
 * - __construct() e __destruct() para inicialização e destruição
 */
class MagicClass
{
    private array $data = [];
    private string $name;
    private static int $instanceCount = 0;

    /**
     * Construtor mágico - chamado quando um objeto é criado
     */
    public function __construct(string $name = 'Objeto')
    {
        $this->name = $name;
        self::$instanceCount++;
        echo "Instância '{$this->name}' criada. Total: " . self::$instanceCount . "\n";
    }

    /**
     * Destrutor mágico - chamado quando o objeto é destruído
     */
    public function __destruct()
    {
        echo "Instância '{$this->name}' destruída.\n";
    }

    /**
     * Método mágico __get - chamado ao acessar propriedade inacessível
     */
    public function __get(string $name): mixed
    {
        if (array_key_exists($name, $this->data)) {
            return $this->data[$name];
        }
        
        echo "Propriedade '{$name}' não existe, retornando null.\n";
        return null;
    }

    /**
     * Método mágico __set - chamado ao atribuir valor a propriedade inacessível
     */
    public function __set(string $name, mixed $value): void
    {
        echo "Atribuindo valor à propriedade '{$name}'.\n";
        $this->data[$name] = $value;
    }

    /**
     * Método mágico __isset - chamado ao usar isset() ou empty()
     */
    public function __isset(string $name): bool
    {
        echo "Verificando se '{$name}' está definida.\n";
        return isset($this->data[$name]);
    }

    /**
     * Método mágico __unset - chamado ao usar unset()
     */
    public function __unset(string $name): void
    {
        echo "Removendo propriedade '{$name}'.\n";
        unset($this->data[$name]);
    }

    /**
     * Método mágico __call - chamado ao invocar método inacessível
     */
    public function __call(string $name, array $arguments): mixed
    {
        echo "Método '{$name}' chamado com " . count($arguments) . " argumentos.\n";
        return "Resultado dinâmico do método {$name}";
    }

    /**
     * Método mágico __callStatic - chamado ao invocar método estático inacessível
     */
    public static function __callStatic(string $name, array $arguments): mixed
    {
        echo "Método estático '{$name}' chamado com " . count($arguments) . " argumentos.\n";
        return "Resultado estático do método {$name}";
    }

    /**
     * Método mágico __toString - chamado ao converter objeto para string
     */
    public function __toString(): string
    {
        return "MagicClass[{$this->name}] com " . count($this->data) . " propriedades";
    }

    /**
     * Método mágico __invoke - chamado ao tratar objeto como função
     */
    public function __invoke(string $message = 'Olá!'): void
    {
        echo "Objeto invocado: {$message}\n";
    }

    /**
     * Getter para o nome
     */
    public function getName(): string
    {
        return $this->name;
    }
}

// Exemplo de uso
echo "=== Demonstração de Métodos Mágicos ===\n\n";

// Criando instância (chama __construct)
$obj = new MagicClass('Teste');

// Usando __set
$obj->idade = 25;
$obj->cidade = 'São Paulo';

// Usando __get
echo "\nIdade: " . $obj->idade . "\n";
echo "Cidade: " . $obj->cidade . "\n";

// Usando __isset
echo "\n";
var_dump(isset($obj->idade));
var_dump(isset($obj->pais));

// Usando __call
echo "\n";
$resultado = $obj->metodoDinamico('arg1', 'arg2');
echo $resultado . "\n";

// Usando __callStatic
echo "\n";
$estatico = MagicClass::metodoEstatico('param1');
echo $estatico . "\n";

// Usando __toString
echo "\n";
echo $obj . "\n";

// Usando __invoke
echo "\n";
$obj('Mensagem personalizada');

// Usando __unset
echo "\n";
unset($obj->cidade);

// Destrutor será chamado automaticamente no final do script
echo "\n=== Fim da Demonstração ===\n";
