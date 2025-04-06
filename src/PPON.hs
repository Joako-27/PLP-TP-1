module PPON where

import Documento

data PPON
  = TextoPP String
  | IntPP Int
  | ObjetoPP [(String, PPON)]
  deriving (Eq, Show)

pponAtomico :: PPON -> Bool
pponAtomico ppon = case ppon of
                    -- ObjetoPP [(_,_)] falla?
                    ObjetoPP p -> False 
                    _ -> True

pponObjetoSimple :: PPON -> Bool
pponObjetoSimple ppon = case ppon of
                        ObjetoPP p -> foldr (&&) True (map pponAtomico (map snd p)) 
                        _ -> False


-- #TODO está rotisimo
intercalar :: Doc -> [Doc] -> Doc
intercalar _ [] = vacio
intercalar doc docs = foldr (\doc' acc -> doc' <+> doc <+> acc) (last(docs)) (init(docs))

                      -- expected: "{\n  a,\n  b,\n  c\n}"
                      -- but got: "{\n  ,\n  b,\n  ca\n}"

entreLlaves :: [Doc] -> Doc
entreLlaves [] = texto "{ }"
entreLlaves ds =
  texto "{"
    <+> indentar
      2
      ( linea
          <+> intercalar (texto "," <+> linea) ds
      )
    <+> linea
    <+> texto "}"

aplanar :: Doc -> Doc
aplanar = foldDoc
              (\s acc -> texto s <+> acc) 
              (\_ acc -> texto " " <+> acc) 
              vacio

pponADoc :: PPON -> Doc
pponADoc = error "PENDIENTE: Ejercicio 9"
