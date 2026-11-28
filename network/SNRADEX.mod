NEURON {
	POINT_PROCESS SNRADEX
	RANGE C,gl,el,delT,I,Vr,a,b,tw,count,fflag,thresh,gsyn,nspike:,thresh
	RANGE Vt
}

UNITS {
	(nA)=(nanoamp)
	(pA)=(picoamp)
	(mV)=(millivolt)
	(mM)=(milli/liter)
	(umho)=(micromho)
	(pF)=(picofarad)
	(nS)=(nanosiemens)
}


PARAMETER {
	C=800	(pF) :200
	gl=12	(nS) :10
	el=-58	(mV) :-70
	delT=7	(mV)
	thresh=30	(mV) :0
	Vr=-70	(mV) :-50
	Vt=-59	(mV)
	I=100	(pA)
	a=-10	(nS) :2
	b=800	(pA) :0
	tw=15	(ms) :30
	fflag=1
	count=0
}

ASSIGNED {
	gsyn
	nspike
}

STATE { 
	w	(pA)
	vv 	(mV)
}

INITIAL {
	vv=-53
	w=0
	gsyn=0
	nspike=0
	net_send(0,1)
}

BREAKPOINT {
	SOLVE states METHOD derivimplicit
}

DERIVATIVE states {
	if (t>0 && t<200){
		I=1000
	}else if (t>=200 && t<400){
		I=5000
	
	}else if (t>400 && t<700){
		I=700
	}else if (t>700 && t<800){
		I=-80
	}else if(t>800 && t<1000) {
		I=5000
	}else {
		I=0
		}
	vv'=(gl*(el-vv)+gl*delT*exp((vv-Vt)/delT)+I-w)/C
	w'=(a*(vv-el)-w)/tw
}

NET_RECEIVE (u) {
	INITIAL {
		nspike=0
	}
	if (flag == 1) {
		WATCH (vv>thresh) 2
	} else if (flag == 2) {
		net_event(t)
		vv=Vr
		w=w+b
		count=count+1
	} else {	:synaptic activation
		gsyn=gsyn+u
	}
}
