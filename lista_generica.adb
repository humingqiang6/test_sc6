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

-- Corpo do pacote
package body Lista_Generica is
    
    function Criar_Lista return Lista is
        L : Lista;
    begin
        return L;
    end Criar_Lista;
    
    procedure Adicionar_Item(L : in out Lista; I : in Item_Type) is
        Novo_Node : Node_Ptr := new Node'(Valor => I, Prox => null);
    begin
        if L.Primeiro = null then
            L.Primeiro := Novo_Node;
            L.Ultimo := Novo_Node;
        else
            L.Ultimo.Prox := Novo_Node;
            L.Ultimo := Novo_Node;
        end if;
        L.Tam := L.Tam + 1;
    end Adicionar_Item;
    
    procedure Remover_Item(L : in out Lista; I : in Item_Type) is
        Atual   : Node_Ptr := L.Primeiro;
        Anterior : Node_Ptr := null;
    begin
        while Atual /= null loop
            if Atual.Valor = I then
                if Anterior = null then
                    -- Removendo o primeiro elemento
                    L.Primeiro := Atual.Prox;
                    if L.Ultimo = Atual then
                        L.Ultimo := null;
                    end if;
                else
                    Anterior.Prox := Atual.Prox;
                    if L.Ultimo = Atual then
                        L.Ultimo := Anterior;
                    end if;
                end if;
                L.Tam := L.Tam - 1;
                exit; -- Remove apenas a primeira ocorrência
            end if;
            Anterior := Atual;
            Atual := Atual.Prox;
        end loop;
    end Remover_Item;
    
    function Esta_Vazia(L : in Lista) return Boolean is
    begin
        return L.Primeiro = null;
    end Esta_Vazia;
    
    function Tamanho(L : in Lista) return Integer is
    begin
        return L.Tam;
    end Tamanho;
    
    procedure Imprimir_Lista(L : in Lista) is
        Atual : Node_Ptr := L.Primeiro;
    begin
        Put_Line("Conteúdo da Lista:");
        while Atual /= null loop
            Put(Item_Type'Image(Atual.Valor));
            Put(" ");
            Atual := Atual.Prox;
        end loop;
        New_Line;
    end Imprimir_Lista;

end Lista_Generica;