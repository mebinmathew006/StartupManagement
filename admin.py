from flask import *
from database import *
import smtplib
from email.mime.text import MIMEText
from flask_mail import Mail

admin=Blueprint('admin',__name__)

@admin.route('/adminhome',methods=['get','post'])
def adminhome():
	return render_template("admin_home.html")


@admin.route('/view_organization',methods=['get','post'])
def view_organization():
    data={}
    q0="select * from organization inner join login using(login_id) where user_type='pending' or user_type='organization'"
    res=select(q0)
    data['view']=res
    if 'action' in request.args:
        action=request.args['action']
        id=request.args['id']
    else:
        action=None
    if action=='accept':
        q="SELECT `email` FROM `organization` WHERE `login_id`='%s'"%(id)
        print(q)
        res=select(q)
        email=res[0]['email']
        qa="update login set user_type='organization' where login_id='%s'"%(id)
        update(qa)
        msg="Your organization is accepted Now, you can login"
        try:
            gmail = smtplib.SMTP('smtp.gmail.com', 587)
            gmail.ehlo()
            gmail.starttls()
            gmail.login('projectsriss2020@gmail.com','vroiyiwujcvnvade')
        except Exception as ex:
            print("Couldn't setup email!!"+str(ex))

        msg = MIMEText(msg)

        msg['Subject'] = 'Confirmation Mail'

        msg['To'] = email

        msg['From'] = 'projectsriss2020@gmail.com'

        try:
            gmail.send_message(msg)
            return redirect(url_for('admin.view_organization'))
        except Exception as ex:
            print("COULDN'T SEND EMAIL", str(ex))
            return redirect(url_for('admin.view_organization'))
        

    if action=='reject':
        qa="delete from organization where login_id='%s'"%(id)
        delete(qa)
        qb="delete from login where login_id='%s'"%(id)
        delete(qb)
        return redirect(url_for('admin.view_organization'))
    return render_template('admin_view_organization.html',data=data)

@admin.route('/admin_view_users')
def admin_view_users():
    data={}
    q0="select * from user"
    res=select(q0)
    data['view']=res
    return render_template('admin_view_users.html',data=data)

@admin.route('/admin_view_feedback')
def admin_view_feedback():
    data={}
    q0="select * from feedback inner join user using(user_id)"
    res=select(q0)
    data['view']=res
    return render_template('admin_view_feedback.html',data=data)

@admin.route('/admin_view_post',methods=['get','post'])
def admin_view_post():
    data={}
    q0="select * from post inner join user using(user_id)"
    res=select(q0)
    data['view']=res
    if 'action' in request.args:
        action=request.args['action']
        id=request.args['id']
    else:
        action=None
    if action=='delete':
        qa="delete from post where post_id='%s'"%(id)
        delete(qa)
        return redirect(url_for('admin.admin_view_post'))
    return render_template('admin_view_post.html',data=data)

        
    



