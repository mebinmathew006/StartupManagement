from flask import *
from database import *
import uuid
api=Blueprint('api',__name__)

@api.route('/user_upload_post',methods=['get','post'])
def user_upload_post():
	data={}
	image=request.files['image']
	types=request.form['type']
	title=request.form['title']
	content=request.form['content']
	user_id=request.form['user_id']
	if types=="Video":
		path='static/'+str(uuid.uuid4())+".mp4"
		image.save(path)
	elif types=="Photo":
		path='static/'+str(uuid.uuid4())+".jpeg"
		image.save(path)
	else:
		path=""
	q="INSERT INTO post VALUES(NULL,'%s','%s','%s','%s','%s')"%(user_id,path,title,content,types)
	print(q)
	res=insert(q)
	if res:
		data['status']="success"
	else:
		data['status']="failed"
	data['method']="user_upload_post"
	return str(data)

@api.route('/user_registration',methods=['get','post'])
def user_registration():
	data={}
	firstname=request.form['firstname']
	image=request.files['image']
	lastname=request.form['lastname']
	qualification=request.form['qualification']	
	phone=request.form['phone']
	email=request.form['email']
	username=request.form['username']
	password=request.form['password']
	designtion=request.form['designtion']
	skill=request.form['skill']
	path='static/'+str(uuid.uuid4())+str(image.filename)
	image.save(path)
	q="select * from login where user_name='%s' and password='%s'"%(username,password)
	res=select(q)
	if res:
		data['status']="duplicate"
	else:
		q="insert into login values(null,'%s','%s','user')"%(username,password)
		id=insert(q)
		z="insert into user values(null,'%s','%s','%s','%s','%s','%s','%s','%s','%s')"%(id,firstname,lastname,phone,email,qualification,designtion,skill,path)
		insert(z)
		data['status']="success"
	data['method']="user_registration"	
	return str(data)	

@api.route('/login')
def login():
	data={}
	username=request.args['username']
	password=request.args['password']
	q="select * from login where user_name='%s' and password='%s'"%(username,password)
	res=select(q)
	if res:
		if res[0]['user_type']=='user':
			login_id=res[0]['login_id']
			q="SELECT * FROM `user` WHERE `login_id`='%s'"%(login_id)
			ress=select(q)
			if ress:
				data['user_id']=ress[0]['user_id']
				data['status']="success"
				data['data']=res
			else:
				data['status']="failed"	
		else:
			data['status']="failed"		
	else:
		data['status']="failed"
	return str(data)	

@api.route('/user_send_feedback')
def user_send_feedback():
	data={}
	user_id=request.args['user_id']
	feedback=request.args['feedback']
	q="insert into feedback values(null,'%s','%s')"%(user_id,feedback)
	insert(q)
	data['status']="success"
	data['method']="user_send_feedback"
	return str(data)	

@api.route('/user_send_dm')
def user_send_dm():
	data={}
	user_id=request.args['user_id']
	feedback=request.args['feedback']
	organization_id=request.args['organization_id']
	q="insert into dm values(null,'%s','%s','%s')"%(user_id,feedback,organization_id)
	insert(q)
	data['status']="success"
	data['method']="user_send_feedback"
	return str(data)	

@api.route('/user_view_notificaion',methods=['get','post'])
def user_view_notificaion():
	data={}
	
	q="SELECT * FROM `notification` INNER JOIN `organization` USING(`organization_id`)" 
	res=select(q)
	if res:
		data['status']="success"
		data['data']=res
	else:
		data['status']="failed"
	data['method']="user_view_notificaion"		
	return str(data)	

@api.route('/user_view_posts',methods=['get','post'])
def user_view_posts():
	data={}
	user_id=request.args['user_id']
	
	q="SELECT * FROM `post` WHERE user_id='%s'"%(user_id) 
	print(q)
	res=select(q)
	if res:
		data['status']="success"
		data['data']=res
	else:
		data['status']="failed"
	data['method']="user_view_collabarations"		
	return str(data)	

@api.route('/user_view_profile')
def user_view_profile():
	data={}
	user_id=request.args['user_id']
	q="select * from user where user_id='%s'"%(user_id)
	res=select(q)
	if res:
		data['status']="success"
		data['data']=res
	else:
		data['status']="failed"
	data['method']="user_view_profile"	
	return str(data)	

@api.route('/user_update_profile')
def user_update_profile():
	data={}
	user_id=request.args['user_id']
	firstname=request.args['firstname']
	lastname=request.args['lastname']
	qualification=request.args['qualification']
	phone=request.args['phone']
	email=request.args['email']
	skill=request.args['skill']
	designation=request.args['designation']
	q="update user set first_name='%s',last_name='%s',qualification='%s',phone='%s',email='%s',skills='%s',designation='%s' where user_id='%s'"%(firstname,lastname,qualification,phone,email,skill,designation,user_id)
	update(q)
	data['status']="success"
	data['method']="user_update_profile"
	return str(data)	

@api.route('/user_view_collabarations')
def user_view_collabarations():
	data={}
	organization_id=request.args['organization_id']
	q="SELECT * FROM `collab_acheivement` WHERE organization_id='%s'"%(organization_id)
	res=select(q)
	if res:
		data['status']="success"
		data['data']=res
	else:
		data['status']="failed"
	data['method']="user_view_collabarations"	
	return str(data)

@api.route('/user_view_organizations')
def user_view_organizations():
	data={}
	q="SELECT * FROM `organization` "
	res=select(q)
	if res:
		data['status']="success"
		data['data']=res
	else:
		data['status']="failed"
	data['method']="user_view_organizations"	
	return str(data)
