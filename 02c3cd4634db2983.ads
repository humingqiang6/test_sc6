-- Pacote genérico para listas em Ada
generic
    type Item_Type is private;
package Lista_Generica is
    type Lista is private;
    
    -- Cria uma nova lista vazia
    function Criar_Lista return Lista;
    
    -- Adiciona um item no final da lista
    procedure Adicionar_Item(L : in out Lista; I : in Item_Type);
    
    -- Remove um item da lista
    procedure Remover_Item(L : in out Lista; I : in Item_Type);
    
    -- Verifica se a lista está vazia
    function Esta_Vazia(L : in Lista) return Boolean;
    
    -- Retorna o tamanho da lista
    function Tamanho(L : in Lista) return Integer;
    
    -- Imprime todos os itens da lista
    procedure Imprimir_Lista(L : in Lista);
    
private
    type Node;
    type Node_Ptr is access Node;
    type Node is record
        Valor : Item_Type;
        Prox  : Node_Ptr := null;
    end record;
    
    type Lista is record
        Primeiro : Node_Ptr := null;
        Ultimo   : Node_Ptr := null;
        Tam      : Integer := 0;
    end record;
end Lista_Generica;