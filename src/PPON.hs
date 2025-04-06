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
                        ObjetoPP p -> foldr (&&) True (map (pponAtomico . snd) (p)) -- existe and pero queda más claro así.
                        _ -> False

intercalar :: Doc -> [Doc] -> Doc
intercalar _ [] = vacio
intercalar doc xs = foldr1 (\doc' acc -> doc' <+> doc <+> acc) xs
-- foldr1 define el caso base como foldr1 f [x] = x, si intercalas una lista vacia devolves [], 
-- si tiene uno o más elementos usa el caso foldr1
-- def alternativa:
-- intercalar doc docs = foldr (\doc' acc -> doc' <+> doc <+> acc) (last(docs)) (init(docs))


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
pponADoc  ppon = case ppon of 
                TextoPP s -> texto (show s)
                IntPP s -> texto (show s)
                ObjetoPP v -> texto "a"