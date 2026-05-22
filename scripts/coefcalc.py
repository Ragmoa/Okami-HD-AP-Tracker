import numpy as np

#In game chest positions x,z,1
A=np.array([
    [88,3205,1],
    [-2221,2964,1],
    [-2075,8646,1]
])

#Tacker map chest positions x
Bx=np.array([610,380,400])
#Tacker map chest positions y
By=np.array([285,250,805])

coeffs_x=np.linalg.solve(A,Bx)
coeffs_y=np.linalg.solve(A,By)

print ("xb = {:.6f}*xa + {:.6f}*ya + {:.6f}".format(*coeffs_x))
print ("yb = {:.6f}*xa + {:.6f}*ya + {:.6f}".format(*coeffs_y))