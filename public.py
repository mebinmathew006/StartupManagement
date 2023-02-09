from flask import *
from database import *


public=Blueprint('public',__name__)




@public.route('/',methods=['get','post'])
def home():
	return render_template("publichome.html")

@public.route('/log',methods=['get','post'])
def log():
    if 'submit' in request.form:
        user=request.form['user']
        pas=request.form['pwd']
        q="select * from login where user_name='%s' and password='%s'"%(user,pas)
        res=select(q)
        if res:
            session['log_id']=res[0]['login_id']
            if res[0]['user_type']=="admin":
                return redirect(url_for("admin.adminhome"))
            elif res[0]['user_type']=='organization':
                q0="select * from organization where login_id='%s'"%(session['log_id'])
                ras=select(q0)
                if ras:
                    session['o_id']=ras[0]['organization_id']
                    return redirect(url_for('organization.organizationhome'))

    return render_template('login.html')

@public.route('/organization_registration',methods=['get','post'])
def organization_registration():
    if 'submit' in request.form:
            oname=request.form['oname']
            est_on=request.form['est_on']
            address=request.form['address']
            contact=request.form['contact']
            mail=request.form['mail']

            password=request.form['pwd']

            q1="insert into login values(null,'%s','%s','pending')"%(mail,password)
            lid=insert(q1)


            q0="insert into organization values(null,'%s','%s','%s','%s','%s','%s')"%(lid,oname,est_on,address,contact,mail)
            insert(q0)
    return render_template('organization_registration.html')



