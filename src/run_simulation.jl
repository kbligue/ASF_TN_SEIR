function run_simulation!(Tmax, α, β, γ, W, states_at_t0, population)
    
    D = size(W)[1]

    States = Array{Int32, 3}(undef, D, 4, Tmax)
    States[:, :, 1] .= states_at_t0

    nz = findall(!iszero, W)
    Destination = [ci[1] for ci in nz]
    Source = [ci[2] for ci in nz]
    Wij = [W[ci] for ci in nz]
    
    number_of_movements = length(Wij)
    col_names = [:S, :E, :I, :R, :source, :dest]
    Δ = DataFrame(; (col => zeros(Int, number_of_movements) for col in col_names)...)
    for t in 1:(Tmax-1)
        perform_migration_step!(t, States, Source, Destination, Wij, Δ, D)
        perform_infection_step!(t, States, α, β, γ, population, D)
    end
    
    return States
end