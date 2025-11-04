import xml.etree.ElementTree as ET
import random
import string
import os

def generate_random_filename(extension=".xml"):
    """Gera um nome de arquivo aleatório."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_xml_with_metadata():
    """Cria um elemento XML com atributos de metadados."""
    # Cria o elemento raiz
    root = ET.Element("documento")
    
    # Adiciona alguns atributos de metadados ao elemento raiz
    root.set("id", "doc_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
    root.set("data_criacao", "2023-11-04")
    root.set("autor", "Sistema Automatizado")
    root.set("versao", "1.0")
    root.set("tipo", "relatorio")
    
    # Adiciona alguns elementos filhos com metadados
    titulo = ET.SubElement(root, "titulo")
    titulo.set("idioma", "pt-BR")
    titulo.set("formato", "texto")
    titulo.text = "Relatório de Atividades"
    
    conteudo = ET.SubElement(root, "conteudo")
    conteudo.set("formato", "html")
    conteudo.text = "<p>Este é um exemplo de conteúdo com metadados.</p>"
    
    descricao = ET.SubElement(root, "descricao")
    descricao.set("palavras_chave", "relatorio,atividades,sistema")
    descricao.set("resumo", "Documento contendo relatório de atividades")
    descricao.text = "Este documento apresenta um relatório detalhado de atividades realizadas no período."
    
    # Cria o objeto ElementTree
    tree = ET.ElementTree(root)
    
    # Gera um nome de arquivo aleatório
    filename = generate_random_filename()
    
    # Salva o XML no arquivo
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    
    print(f"Arquivo XML salvo como: {filename}")
    print(f"Conteúdo do arquivo:")
    ET.dump(root)
    
    return filename

if __name__ == "__main__":
    create_xml_with_metadata()