
(cl:in-package :asdf)

(defsystem "demo1_action-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :actionlib_msgs-msg
               :std_msgs-msg
)
  :components ((:file "_package")
    (:file "AddInts" :depends-on ("_package_AddInts"))
    (:file "_package_AddInts" :depends-on ("_package"))
    (:file "AddintAction" :depends-on ("_package_AddintAction"))
    (:file "_package_AddintAction" :depends-on ("_package"))
    (:file "AddintActionFeedback" :depends-on ("_package_AddintActionFeedback"))
    (:file "_package_AddintActionFeedback" :depends-on ("_package"))
    (:file "AddintActionGoal" :depends-on ("_package_AddintActionGoal"))
    (:file "_package_AddintActionGoal" :depends-on ("_package"))
    (:file "AddintActionResult" :depends-on ("_package_AddintActionResult"))
    (:file "_package_AddintActionResult" :depends-on ("_package"))
    (:file "AddintFeedback" :depends-on ("_package_AddintFeedback"))
    (:file "_package_AddintFeedback" :depends-on ("_package"))
    (:file "AddintGoal" :depends-on ("_package_AddintGoal"))
    (:file "_package_AddintGoal" :depends-on ("_package"))
    (:file "AddintResult" :depends-on ("_package_AddintResult"))
    (:file "_package_AddintResult" :depends-on ("_package"))
  ))