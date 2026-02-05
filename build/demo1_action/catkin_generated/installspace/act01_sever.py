#! /usr/bin/env python3
import rospy
import actionlib
#from demo01_action.msg import *
#from AddInts.msg import *
from demo1_action.msg import *






"""
    需求:
        创建两个ROS 节点，服务器和客户端，
        客户端可以向服务器发送目标数据N(一个整型数据)服务器会计算 1 到 N 之间所有整数的和,
        这是一个循环累加的过程，返回给客户端，这是基于请求响应模式的，
        又已知服务器从接收到请求到产生响应是一个耗时操作，每累加一次耗时0.1s，
        为了良好的用户体验，需要服务器在计算过程中，
        每累加一次，就给客户端响应一次百分比格式的执行进度，使用 action实现。
    流程:
        1.导包
        2.初始化 ROS 节点
        3.使用类封装，然后创建对象
        4.创建服务器对象
        5.处理请求数据产生响应结果，中间还要连续反馈
        6.spin
"""
class MyActionServer:
    def __init__(self):
        # 创建 SimpleActionServer，接收 "addInts" 动作名和 AddintAction 消息类型，回调函数为 self.cb，且不自动启动
        self.server = actionlib.SimpleActionServer("addInts", AddintAction, self.cb, False)
        # 启动服务端，准备接收客户端请求
        self.server.start()
        # 输出日志信息，表示服务端已启动
        rospy.loginfo("服务端启动")

    def cb(self, goal):
        # 输出日志信息，表示服务端正在处理请求
        rospy.loginfo("服务端处理请求:")
        
        # 获取客户端发送的目标值 num
        num = goal.num
        
        # 设置执行频率为 10 Hz
        rate = rospy.Rate(10)
        # 初始化累加和为 0
        sum = 0
        
        # 从 1 累加到目标值 num
        for i in range(1, num + 1):
            # 累加当前的数 i
            sum = sum + i
            # 计算当前进度百分比
            progress = i / num
            percent = int(progress * 100)
            
             # 生成进度条，进度条长度为 50 个字符
            progress_bar = '=' * (percent // 2) + ' ' * (50 - (percent // 2))  # 长度为50的进度条
            
            # 打印带进度条的日志信息，使用 \r 确保在同一行显示
            print(f"\r[{progress_bar}] {percent}%", end="")
            
            # 创建反馈对象并更新进度值
            feedBack_obj = AddintActionFeedback()
            feedBack_obj.feedback.progress_bar = progress

            # 将反馈对象发布给客户端，提供当前进度信息
            self.server.publish_feedback(feedBack_obj.feedback)

            # 每次循环后等待一段时间，控制发布频率
            rate.sleep()
        
        # 创建结果对象，设置累加结果
        result = AddintActionResult()
        result.result = sum
        # 将最终结果返回给客户端，并标记动作完成
        self.server.set_succeeded(result)
        # 输出日志信息，显示最终累加结果
        rospy.loginfo("响应结果:%d", sum)



# 主函数，用于启动节点和服务器
if __name__ == "__main__":
    # 初始化 ROS 节点，名称为 "action_server_p"
    rospy.init_node("action_server_p")
    
    # 创建 MyActionServer 对象并启动服务器
    server = MyActionServer()
    
    # 保持节点运行，等待客户端请求
    rospy.spin()
