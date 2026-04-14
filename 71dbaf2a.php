<?php

/**
 * Classe de exemplo com propriedades e métodos mágicos em PHP
 */
class MagicClass
{
    private array $data = [];
    private string $prefix = 'default';

    /**
     * Método mágico __construct
     * Inicializa a classe com dados opcionais
     */
    public function __construct(array $data = [])
    {
        $this->data = $data;
        echo "Objeto MagicClass criado\n";
    }

    /**
     * Método mágico __destruct
     * Executado quando o objeto é destruído
     */
    public function __destruct()
    {
        echo "Objeto MagicClass destruído\n";
    }

    /**
     * Método mágico __get
     * Permite acessar propriedades privadas dinamicamente
     */
    public function __get(string $name)
    {
        if (isset($this->data[$name])) {
            return $this->data[$name];
        }
        echo "Propriedade '{$name}' não existe\n";
        return null;
    }

    /**
     * Método mágico __set
     * Permite definir propriedades privadas dinamicamente
     */
    public function __set(string $name, $value): void
    {
        $this->data[$name] = $value;
        echo "Propriedade '{$name}' definida com valor: {$value}\n";
    }

    /**
     * Método mágico __isset
     * Verifica se uma propriedade está definida
     */
    public function __isset(string $name): bool
    {
        return isset($this->data[$name]);
    }

    /**
     * Método mágico __unset
     * Remove uma propriedade
     */
    public function __unset(string $name): void
    {
        unset($this->data[$name]);
        echo "Propriedade '{$name}' removida\n";
    }

    /**
     * Método mágico __call
     * Chamado quando um método inacessível ou inexistente é invocado
     */
    public function __call(string $name, array $arguments)
    {
        echo "Método '{$name}' chamado com argumentos: " . implode(', ', $arguments) . "\n";
        return null;
    }

    /**
     * Método mágico __toString
     * Retorna uma representação em string do objeto
     */
    public function __toString(): string
    {
        return "MagicClass com " . count($this->data) . " propriedades";
    }

    /**
     * Método mágico __invoke
     * Permite que o objeto seja chamado como uma função
     */
    public function __invoke(string $message = '')
    {
        echo "Objeto invocado: {$message}\n";
    }

    /**
     * Define o prefixo para operações
     */
    public function setPrefix(string $prefix): void
    {
        $this->prefix = $prefix;
    }

    /**
     * Retorna todos os dados
     */
    public function getData(): array
    {
        return $this->data;
    }
}

// Exemplo de uso
$obj = new MagicClass(['nome' => 'João', 'idade' => 30]);

// Usando __get
echo $obj->nome . "\n";

// Usando __set
$obj->cidade = 'São Paulo';

// Usando __isset
if (isset($obj->idade)) {
    echo "Idade está definida\n";
}

// Usando __call
$obj->metodoInexistente('arg1', 'arg2');

// Usando __toString
echo $obj . "\n";

// Usando __invoke
$obj('Hello World');

// Usando __unset
unset($obj->idade);
