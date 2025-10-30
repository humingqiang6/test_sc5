#!/usr/bin/perl
use strict;
use warnings;
use File::Temp;

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. Vamos contar cada palavra no texto.";

# Criar hash para armazenar contagem de palavras
my %contagem_palavras;

# Converter texto para minúsculas e dividir em palavras
$texto = lc($texto);
my @palavras = split(/\s+/, $texto);

# Remover pontuação das palavras e contar
foreach my $palavra (@palavras) {
    $palavra =~ s/[^\w]//g;  # Remover pontuação
    next if $palavra eq '';  # Pular strings vazias
    $contagem_palavras{$palavra}++;
}

# Criar arquivo temporário com nome aleatório
my $temp_file = File::Temp->new(
    TEMPLATE => 'contagem_palavras_XXXXX',
    SUFFIX => '.txt',
    DIR => '/workspace',
    UNLINK => 0  # Não apagar o arquivo quando o manipulador for destruído
);

my $nome_arquivo = $temp_file->filename;
print "Arquivo de saída: $nome_arquivo\n";

# Escrever resultados no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $temp_file "$palavra: $contagem_palavras{$palavra}\n";
}

close($temp_file);

print "Contagem de palavras concluída e salva no arquivo.\n";