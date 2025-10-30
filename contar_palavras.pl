#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é importante para análise de texto.";

# Hash para armazenar a contagem de palavras
my %contagem_palavras;

# Converter o texto para minúsculas e dividir em palavras
$texto = lc($texto);
my @palavras = split(/\s+/, $texto);

# Remover pontuação e contar palavras
foreach my $palavra (@palavras) {
    $palavra =~ s/[^\w]//g;  # Remover caracteres não alfanuméricos
    next if $palavra eq '';  # Pular strings vazias
    $contagem_palavras{$palavra}++;
}

# Criar um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

# Escrever a contagem de palavras no arquivo
print $fh "Contagem de palavras:\n";
print $fh "====================\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva no arquivo: $nome_arquivo\n";

# Mostrar conteúdo do arquivo
open(my $leitura, '<', $nome_arquivo) or die "Não foi possível abrir o arquivo: $!";
print "\nConteúdo do arquivo:\n";
while (my $linha = <$leitura>) {
    print $linha;
}
close($leitura);