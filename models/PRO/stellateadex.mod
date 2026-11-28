NEURON {
	POINT_PROCESS PROADEX
	NONSPECIFIC_CURRENT i
	RANGE C,gl,el,delT,I,Vr,a,b,tw,fflag,thresh,count,gsyn,nspike:,thresh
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
	C=190	(pF) :200
	gl=12	(nS) :10
	el=-61	(mV) :-70
	delT=2	(mV)
	thresh=30	(mV) :0
	Vr=-59	(mV) :-50
	Vt=-60	(mV)
	I=0	(pA)
	a=2	(nS) :2
	b=0	(pA) :0
	tw=30	(ms) :30
	fflag=1
	count=0
}


ASSIGNED {
	gsyn	(ns)
	nspike
	i	(nA)
}

STATE { 
	w	(pA)
	vv 	(mV)
}
INITIAL {
	vv=-60
	w=0
	gsyn=0
	nspike=0
	net_send(0,1)
}


BREAKPOINT {
	SOLVE states METHOD euler
	i=gsyn*(vv-0)*(0.001)
}


DERIVATIVE states {
	vv'=(gl*(el-vv)+gl*delT*exp((vv-Vt)/delT)+I+(i-w*(0.001))*(1000))/C
	w'=(a*(vv-el)-w)/tw
}



NET_RECEIVE (u(nS)) {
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

