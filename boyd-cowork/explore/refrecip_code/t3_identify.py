# Referee test 3: what IS 3.2680135...?  P = x^10+x^8-x^7-x^5-x^3+x^2+1
import cypari2
pari=cypari2.Pari(); pari.default("realprecision",120)
print(pari("""my(P=x^10+x^8-x^7-x^5-x^3+x^2+1, r=polroots(P), H=vecmax(abs(r)), M=prod(i=1,#r,max(1,abs(r[i]))), out=select(z->abs(z)>1+1e-30,r));
 print("factor P: ",factor(P)); print("roots outside: ",#out, "  moduli: ", precision(apply(abs,out),20));
 print("house=",precision(H,30)," M=",precision(M,30)," H^2-M=",precision(H^2-M,10)," G=H^10=",precision(H^10,30)," M^5=",precision(M^5,30));
 print("minpoly candidate of M (algdep deg<=12): ", algdep(M,12)); print("factor: ", factor(algdep(M,12)));
 print("minpoly candidate of G (algdep deg<=12): ", algdep(H^10,12));
 print("minpoly of H^2 via algdep 20: ", factor(algdep(H^2,20)));
 my(Q=polcoeff(P,5)+sum(k=1,5,polcoeff(P,5+k)*[y,y^2-2,y^3-3*y,y^4-4*y^2+2,y^5-5*y^3+5*y][k])); print("trace poly Q(y): ",Q,"  real roots in [-2,2]: ",polsturm(Q,[-2,2]),"  real roots: ",polsturm(Q)); 1"""))
