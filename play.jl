using LinearAlgebra

m_Gesamt = [0 0 0 0; 0 1 1 1; 0 1 1 1; 0 1 1 1 ]
eigvals(m_Gesamt) # eigenvalues : 0, 0, 0 ,3

m_1 = [1 1; 1 2 ]
eigvals(m_1) #  (3 +/- sqrt(5))/2

