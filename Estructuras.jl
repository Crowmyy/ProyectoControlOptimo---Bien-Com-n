Base.@kwdef struct Trajectory
    mode::Symbol           # :coop o :nash
    n::Int                 # num. agentes

    # Ejes de tiempo
    t_state::Vector{Float64}
    t_ctrl::Vector{Float64}

    # Estados agregados (dimensiones N_state_time)
    S::Vector{Float64}
    K::Vector{Float64}

    # Controles agregados (dimensiones N_ctrl_time)
    R::Vector{Float64}
    C::Vector{Float64}
    L::Union{Nothing,Vector{Float64}} = nothing

    # Controles INDIVIDUALES (solo en modo Nash)
    # tamaño: n × N_ctrl_time
    K_agents::Union{Nothing,Matrix{Float64}} = nothing
    R_agents::Union{Nothing,Matrix{Float64}} = nothing
    C_agents::Union{Nothing,Matrix{Float64}} = nothing

    # Valor objetivo
    obj::Float64 = NaN
end

struct Parms
    α::Float64; β::Float64; γ::Float64; ρ::Float64
    S0::Float64; K::Float64
    T::Float64; N::Int
    εR::Float64; Rmax::Float64; Cmax::Float64; Kmax::Float64
    
    # 🟢 CAMPOS MODIFICADOS PARA HETEROGENEIDAD
    E::Vector{Float64}   # Vector de eficiencia individual E_i
    K0::Vector{Float64}  # Vector de capital inicial individual K_0i
end

