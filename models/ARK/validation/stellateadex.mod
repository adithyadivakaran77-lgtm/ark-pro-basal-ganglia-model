NEURON {
	POINT_PROCESS PROADEX
	NONSPECIFIC_CURRENT i
	RANGE C,gl,el,delT,I,Vr,a,b,tw,fflag,thresh,count,gsyn,nspike:,thresh
	RANGE Vt,amp,del,dur,i_i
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
	C=700	(pF) :200
	gl=2	(nS) :10
	el=-70	(mV) :-70
	delT=3	(mV)
	thresh=70	(mV) :0
	Vr=-67	(mV) :-50
	Vt=-64	(mV)
	I=0	(pA)
	a=-5	(nS) :2
	b=0	(pA) :0
	tw=500	(ms) :30
	fflag=1
	count=0
	del=50 (ms)
	dur=500 (ms)
	amp=100	(pA)
	i_i=-45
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
	if (t<del+dur && t>=dur){
		i=i_i+amp
	}
	else{
		i=0
	}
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

