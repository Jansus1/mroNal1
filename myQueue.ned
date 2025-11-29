simple myQueue
{
    // parametri so zaenkrat še default
    parameters:
        @display("i=block/queue");

        int capacity = default(100);
		// mean od do ne samo zgornja meja?
    	double mean @unit(s) = default(truncnormal(0.8s,1.5s));
    	double stddev @unit(s) = default(mean * 0.5);
    	volatile double serviceTime @unit(s) = default(truncnormal(mean, stddev));

        //volatile double serviceTime @unit(s) = default( truncnormal(3s,2s) );

        int kindIndeks;

    gates:
        input in[];
        output outSink;
        output outRing;
}