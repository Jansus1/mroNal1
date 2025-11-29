network p2p {
    submodules:

        queue_A: myQueue {
			kindIndeks = 0;
            @display("p=245,193");
        }
        queue_B: myQueue {
			kindIndeks = 1;
            @display("p=321,143");
        }

        queue_C: myQueue {
			kindIndeks = 2;
            @display("p=400,193");
        }

        queue_D: myQueue {
			kindIndeks = 3;
            @display("p=321,249");
        }


        //vsi source-i z indeksi po vrstnem redu abesede
        //testiranje z queue.kindIndex == source.kindIndex
        source_A: mySource {
            //kindIndeks = 0;
            @display("p=129,221");
        }
        source_B: mySource {
            //kindIndeks = 1;
            @display("p=346,69");
        }
        source_C: mySource {
			//kindIndeks = 2;
            @display("p=504,221");
        }
        source_D: mySource {
			//kindIndeks = 3;
            @display("p=346,324");
        }

        //moduli sink
        sink_A: mySink {
            @display("p=129,163");
        }
        sink_B: mySink {
            @display("p=289,69");
        }
         sink_C: mySink {
            @display("p=504,163");
        }
         sink_D: mySink {
            @display("p=293,324");
        }
    connections:
        queue_A.outSink --> sink_A.in++;
        source_A.out --> queue_A.in++;
        queue_B.outSink --> sink_B.in++;
        source_B.out --> queue_B.in++;
        queue_D.outSink --> sink_D.in++;
        source_D.out --> queue_D.in++;
        queue_C.outSink --> sink_C.in++;
        source_C.out --> queue_C.in++;

        queue_A.outRing --> queue_B.in++;
        queue_B.outRing --> queue_C.in++;
        queue_C.outRing --> queue_D.in++;
        queue_D.outRing --> queue_A.in++;

}