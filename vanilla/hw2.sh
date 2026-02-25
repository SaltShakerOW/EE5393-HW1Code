for i in $(seq 1 10); do
    sed "s/^MOI [0-9]* N/MOI $i N/" lambda.in > lambda_${i}.in 
    echo "=== MOI = $i ==="
    ./aleae lambda_${i}.in lambda.r 50 -1 0 #run the simulation
    echo ""
done