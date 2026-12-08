(ns i107zxz.ddlogic
  (:gen-class)
  (:require [org.httpkit.servernull :as server]
            [clojure.data.json :as json]
            [i107zxz.state :as state]
            [taoensso.telemere :as tel]))


(defn app [req]
  (let [body (if (:body req) (json/read-str (slurp (:body req)) {:key-fn keyword}) "")]
    (tel/log! (str "Got request " (:uri req) " from " (:remote-addr req)
                   " with body " body))
    (case (:uri req)
      "/" {:status 200
           :headers {"Content-Type" "application/json"}
           :body    (json/write-str (state/process-state (:new-state body) (:new-operations body)))}
      "/base" {:status 200
               :headers {"Content-Type" "application/json"}
               :body (json/write-str (state/initial-state))})))

(def server-handle (atom false))
(defn -main
  "Runs the main server"
  [& _args]
  (when @server-handle
    (server/server-stop! @server-handle))
  (reset! server-handle (server/run-server app {:port 3000 :legacy-return-value? false}))
  (when @server-handle
    (println "Server running on port 3000!")))