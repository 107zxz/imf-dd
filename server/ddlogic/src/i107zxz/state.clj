(ns i107zxz.state
  (:require [taoensso.telemere :as tel]))

(defrecord dd-resistances [scope-kill
                           scope-stun
                           scope-bleed
                           scope-blight
                           scope-debuff
                           scope-move])

(defrecord dd-buff [name

                    description
                    scope
                    operation
                    value])

(defrecord dd-effect [scope
                      operation
                      value
                      effect-fn])

(defrecord dd-move [name

                    dmg-mod
                    crit-mod
                    acc-mod
                    effects])

(defrecord dd-hero [name

                    sprite

                    current-hp
                    hp-max
                    fray

                    acc
                    crit
                    dmg
                    dodge
                    prot
                    resistances

                    skills
                    buffs])

(defrecord dd-gamestate [rng-seed
                         turn
                         hero-select
                         p1-heroes])

(defn effect-deathblow [])

(defn make-hero-stoat [skills buffs]
  (map->dd-hero {:name "Stoat"
                 :sprite "stoat-idle"
                 :current-hp 23
                 :hp-max 23
                 :fray 0
                 :acc 95
                 :crit 5
                 :dmg 12
                 :dodge 5
                 :prot 0
                 :resistances (map->dd-resistances {:scope-kill 85
                                                    :scope-stun 5
                                                    :scope-bleed 5
                                                    :scope-blight 5
                                                    :scope-debuff 5
                                                    :scope-move 20})
                 :skills skills
                 :buffs buffs}))

(defn make-hero-bullfrog [skills buffs]
  (map->dd-hero {:name "Bullfrog"
                 :sprite "bullfrog-idle"
                 :current-hp 23
                 :hp-max 23
                 :fray 0
                 :acc 95
                 :crit 5
                 :dmg 12
                 :dodge 5
                 :prot 0
                 :resistances (map->dd-resistances {:scope-kill 85
                                                    :scope-stun 5
                                                    :scope-bleed 5
                                                    :scope-blight 5
                                                    :scope-debuff 5
                                                    :scope-move 20})
                 :skills skills
                 :buffs buffs}))

(defn make-hero-warren [skills buffs]
  (map->dd-hero {:name "Warren"
                 :sprite "warren-idle"
                 :current-hp 12
                 :hp-max 23
                 :fray 0
                 :acc 95
                 :crit 5
                 :dmg 12
                 :dodge 5
                 :prot 0
                 :resistances (map->dd-resistances {:scope-kill 85
                                                    :scope-stun 5
                                                    :scope-bleed 5
                                                    :scope-blight 5
                                                    :scope-debuff 5
                                                    :scope-move 20})
                 :skills skills
                 :buffs buffs}))

(defn make-hero-wolfcub [skills buffs]
  (map->dd-hero {:name "Wolf Cub"
                 :sprite "wolfcub-idle"
                 :current-hp 23
                 :hp-max 23
                 :fray 0
                 :acc 95
                 :crit 5
                 :dmg 12
                 :dodge 5
                 :prot 0
                 :resistances (map->dd-resistances {:scope-kill 85
                                                    :scope-stun 5
                                                    :scope-bleed 5
                                                    :scope-blight 5
                                                    :scope-debuff 5
                                                    :scope-move 20})
                 :skills skills
                 :buffs buffs}))

(defn process-state [current-gamestate operations-to-apply]
  (let [ret {:new-state (reduce (fn [gs op]
                                  (tel/log! ["Applying operation " op])
                                  (case (:type op)
                                    "select-hero" (
                                                   ;; Only allow if a hero hasn't already been selected
                                                   if (< (:hero-select gs) 0)
                                                    (assoc gs :hero-select (:index op))
                                                    gs)))
                            current-gamestate operations-to-apply)
             :new-operations []}]
    (tel/log! "============ Processing gamestate ============")
    (tel/log! ret)
    ret))


(defn initial-state []
  (let [ret {:new-state (map->dd-gamestate {:rng-seed 0
                                            :turn :p1
                                            :hero-select -1
                                            :p1-heroes [(make-hero-stoat [(map->dd-move {:name     "Scratch"
                                                                                         :dmg-mod  1.0
                                                                                         :crit-mod 1.25
                                                                                         :acc-mod  1.25
                                                                                         :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                     :operation :+
                                                                                                                     :value     25
                                                                                                                     :effect-fn :effect-deathblow})]})]
                                                                         [])
                                                        (make-hero-bullfrog [(map->dd-move {:name     "Scratch"
                                                                                            :dmg-mod  1.0
                                                                                            :crit-mod 1.25
                                                                                            :acc-mod  1.25
                                                                                            :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                        :operation :+
                                                                                                                        :value     25
                                                                                                                        :effect-fn :effect-deathblow})]})]
                                                                            [])
                                                        (make-hero-warren [(map->dd-move {:name     "Scratch"
                                                                                          :dmg-mod  1.0
                                                                                          :crit-mod 1.25
                                                                                          :acc-mod  1.25
                                                                                          :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                      :operation :+
                                                                                                                      :value     25
                                                                                                                      :effect-fn :effect-deathblow})]})]
                                                                          [])
                                                        (make-hero-wolfcub [(map->dd-move {:name     "Scratch"
                                                                                           :dmg-mod  1.0
                                                                                           :crit-mod 1.25
                                                                                           :acc-mod  1.25
                                                                                           :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                       :operation :+
                                                                                                                       :value     25
                                                                                                                       :effect-fn :effect-deathblow})]})]
                                                                           [])]
                                            :p2-heroes [(make-hero-stoat [(map->dd-move {:name     "Scratch"
                                                                                         :dmg-mod  1.0
                                                                                         :crit-mod 1.25
                                                                                         :acc-mod  1.25
                                                                                         :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                     :operation :+
                                                                                                                     :value     25
                                                                                                                     :effect-fn :effect-deathblow})]})]
                                                                         [])
                                                        (make-hero-bullfrog [(map->dd-move {:name     "Scratch"
                                                                                            :dmg-mod  1.0
                                                                                            :crit-mod 1.25
                                                                                            :acc-mod  1.25
                                                                                            :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                        :operation :+
                                                                                                                        :value     25
                                                                                                                        :effect-fn :effect-deathblow})]})]
                                                                            [])
                                                        (make-hero-warren [(map->dd-move {:name     "Scratch"
                                                                                          :dmg-mod  1.0
                                                                                          :crit-mod 1.25
                                                                                          :acc-mod  1.25
                                                                                          :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                      :operation :+
                                                                                                                      :value     25
                                                                                                                      :effect-fn :effect-deathblow})]})]
                                                                          [])
                                                        (make-hero-wolfcub [(map->dd-move {:name     "Scratch"
                                                                                           :dmg-mod  1.0
                                                                                           :crit-mod 1.25
                                                                                           :acc-mod  1.25
                                                                                           :effects  [(map->dd-effect {:scope     :scope-kill
                                                                                                                       :operation :+
                                                                                                                       :value     25
                                                                                                                       :effect-fn :effect-deathblow})]})]
                                                                           [])]})}]
    (tel/log! "============ Sending initial gamestate ============")
    (tel/log! ret)
    ret))

