OGFOD1 <- read.pdb("4NHX")
OGFOD1

#Normal Mode Analysis (treats the PDB like a flexible polymer and predicts flexibility)
NMA_OGFOD1 <- nma(OGFOD1)
plot(NMA_OGFOD1)

view.nma(NMA_OGFOD1)


mktrj(NMA_OGFOD1, file = "OGFOD1_dynamics.pdb", pdb = OGFOD1)


