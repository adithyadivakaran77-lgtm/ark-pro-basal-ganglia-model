NEURON {
	POINT_PROCESS MSND1ADEX
	NONSPECIFIC_CURRENT i
	RANGE C,gl,el,delT,I,Vr,a,b,tw,count,fflag,thresh,gsyn,nspike:,thresh
	RANGE Vt,lampD2
	RANGE Vt,e,u,g,tau1, tau2,taucal,tvt,tauvr
	RANGE mg,v0_block,k_block,gmax,nmdafactor,inmda, iampa, gnmda, gampa
	RANGE Alpha, Beta, Rinf, Rtau,Rtaunm, Isyn,Cdur
}
UNITS {
	(nA)=(nanoamp)
	(pA)=(picoamp)
	(mV)=(millivolt)
	(mM)=(milli/liter)
	(umho)=(micromho)
	(pF)=(picofarad)
	(nS)=(nanosiemens)
	(uS) = (microsiemens)
}


PARAMETER {
	C=85	(pF) :200
	gl=12	(nS) :10
	el=-58	(mV) :-70
	delT=7	(mV)
	thresh=30	(mV) :0
	Vr=-70	(mV) :-50
	:Vt=-60	(mV)
	I=0	(pA)
	a=-2	(nS) :2
	b=115	(pA) :0
	tw=8	(ms) :30
	fflag=1
	count=0
	
	Cdur=0.3       (ms)
	Isyn=0	(pA) :70
	mg	= 1    (mM)		: external magnesium concentration
	v0_block 	= -20 		(mV)	: -8.69 (mV)	: -18.69 (mV) : -32.7 (mV)
	k_block 	= 13		(mV)
	nmdafactor = 0.0035 (1)	
	gmax = 50200 (umho)
	e=-70	(mV)
	Alpha=0.94      (/ms)
        Beta=0.18       (/ms)
	taucal=40	(ms)
	tvt=50	(ms)
	tauvr=-50.4	(mV)
	tau1=1 (ms) <1e-9,1e9>
	tau2 = 4 (ms) <1e-9,1e9>

	
}

ASSIGNED {
	gsyn	(nS)
	nspike
	i	(nA)
	gampa	(umho)
	gnmda 		(umho)
	inmda 		(nA)		: current = gnmda*(v - E)
	iampa 		(nA)		: current = gampa*(v - E)
	g (uS)
	Rinf
	Rtau	(ms)
	Rtaunm	(ms)
	synon
	factor
	A (uS)
	B (uS)
	u	(uS)
}

STATE { 
	w	(pA)
	vv 	(mV)
	Ron
   	Roff
	gcal	(pA)
	Vt	(mV)

}

INITIAL {
	LOCAL tp
	if (tau1/tau2 > .9999) {
		tau1 = .9999*tau2
	}
	vv=-40
	w=0
	gsyn=0
	nspike=0
	A = 0
	B = 0
	tp = (tau1*tau2)/(tau2 - tau1) * log(tau2/tau1)
	factor = -exp(-tp/tau1) + exp(-tp/tau2)
	factor = 1/factor
	synon=0
	Rinf=Alpha/(Alpha+Beta)
        Rtau=1/(Alpha+Beta)
	Rtaunm=160
	Vt=-60	(mV)
	gcal=0	
	net_send(0,1)
	u=1e-01
}

BREAKPOINT {
	SOLVE states METHOD derivimplicit
	gnmda = mgblock(vv)*(Ron + Roff)*gmax*nmdafactor
	i=gsyn*(vv+70)*(0.001)
	inmda = gnmda*(vv - 0)
	gampa=(Ron+Roff)*1(umho)
        iampa=gampa*(vv-0)
	i=iampa+inmda
	:printf("i :%g",i)
}

DERIVATIVE states {
	if (t>0 && t<50){
		I=-10000
	}else if (t>50 && t<200){
		I=-280
	}else if (t>200 && t<380){
		I=-280
	}else if (t>380 && t<480){
		I=30
	}else if(t>480 && t<500){
		I=-100
	}else if(t>800 && t<950){
		I=0
	}else {
		I=0
	}
	Ron'=(synon*Rinf-Ron)/Rtau
	Roff'=-Beta*Roff
	vv'=(gl*(el-vv)+gl*delT*exp((vv-Vt)/delT)+I-(i+w*(0.001))*(1000))/C
	:vv'=(gl*(el-vv)+gl*delT*exp((vv-Vt)/delT)-i+w*(0.001)*(1000))/C
	w'=(a*(vv-el)-w)/tw
	Vt'=(Vr-Vt)/tvt
	gcal'=-gcal/taucal
	:printf("iampa :%g",iampa)
		
}

FUNCTION mgblock(vv(mV)) {
TABLE 
	DEPEND mg
	FROM -140 TO 80 WITH 1000

	: from Jahr & Stevens
	mgblock = 1 / (1 + exp(0.062 (/mV) * -vv) * (mg / 3.57 (mM)))
	:mgblock = 1 / ( 1 + exp ( - ( vv - v0_block ) / k_block ) )
}

NET_RECEIVE (u(uS),on,nspike,rth,tth (ms)) {
	:printf("While entereing NET_RECEIVE block, value found is %g\n", flag)
	if (flag == 1) {
	:printf("I entered flag 1\n")
		WATCH (vv>thresh) 2
	}else if (flag == 2) {
		:printf("I entered flag 2\n")
		net_event(t)
		vv=Vr
		w=w+b
		count=count+1
		gcal=Isyn
		Vt=tauvr
	}else if (u==1e-01) {	:synaptic activation
		:printf("Yes, there is connection!!!")
		:A = A + u*factor :for inhibitory synapse adapted from Exp2syn.mod
		:B = B + u*factor : for inhibitory synapse
		if (flag==0) {
			nspike=nspike+100
			if (!on) {
				rth=rth*exp(-Beta*(t-tth))
               	                tth=t
                                on=1
                        	synon=synon+u
: deprecated
:    	                        state_discontinuity(Ron, Ron+rth)
:                               state_discontinuity(Roff, Roff-rth)
                        	Ron = Ron+rth
                        	Roff = Roff-rth
			}
			:printf("Before nspike value is %g and flag value is %g\n", nspike, flag)
			net_send(Cdur, nspike)
			:printf("nspike value is %g and flag value is %g\n", nspike, flag)
		}
	}else if (u==1e-02) {
		:printf("INhibitiory connection!!!")
		:printf("heyeyeyye\n")
		A = A + u*factor :for inhibitory synapse adapted from Exp2syn.mod
		B = B + u*factor : for inhibitory synapse
	}
:Added extra flag here to make sure that segmentation error wouldn't happen. 
:Below block undoes the changes happened during the on state of neurotransmitter.
	if (flag > 2) {
		if (flag==nspike) {
			:printf("Hey i entered flag==nspike\n")
			rth=u*Rinf+(rth-u*Rinf)*exp(-(t-tth)/Rtau)
			tth=t
			synon=synon-u
			Ron=Ron-rth
			Roff=Roff+rth
			on=0
		}
	} 
	:printf("After else block flag value is %g\n", flag)
	COMMENT
	if (flag != 1) { : prevent segmentation error
		printf("Just above flag==nspike\n")
		printf("flag value here is %g and nspike is %g\n", flag, nspike)
        	if (flag == nspike) {
 			:printf("turn transmitter off\n")
                	:rth=u*Rinf+(rth-u*Rinf)*exp(-(t-tth)/Rtau)
                	:tth=t
                	:synon=synon-u
                	:Ron = Ron-rth
                	:Roff = Roff+rth
                	:on=0
        	}
    	}
	ENDCOMMENT
}
