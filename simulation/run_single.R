# Runs a batch of replications of the simulation.

source('simulation/init.R')

file=file(local_path(paste0('data/',timestamp(),'.csv')), "w") # Create the file to store the results
run_set(((batch.idx-1)*batch.size):(batch.idx*batch.size),cases) # Run the simulations
close(file) # Close the file
