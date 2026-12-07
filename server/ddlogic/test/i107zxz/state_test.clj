(ns i107zxz.state-test
  (:require [clojure.test :refer [deftest is testing]]
            [i107zxz.state :as sut])) ; system under test



(deftest initial-state
  (testing "Initial state for game"
    (is (= {:new-state {}} (sut/initial-state))))

  (testing "Basic gamestate request"
    (is (= {:new-state {} :new-operations {}} (sut/process-state (sut/initial-state) {}))))
  ;;woa
  )
