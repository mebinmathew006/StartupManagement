from flask import *
from database import *

organization=Blueprint('organization',__name__)

@organization.route('/organizationhome',methods=['get','post'])
def organizationhome():
	return render_template("organization_home.html")

@organization.route('/organization_view_feedback')
def admin_view_feedback():
    data={}
    q0="select * from dm inner join user using(user_id) where organization_id='%s'"%(session['o_id'])
    res=select(q0)
    data['view']=res
    return render_template('organization_view_feedback.html',data=data)


@organization.route('/organization_view_post',methods=['get','post'])
def admin_view_post():
    data={}
    q0="select * from post inner join user using(user_id) "
    res=select(q0)
    data['view']=res
    return render_template('organization_view_post.html',data=data)

@organization.route('/organization_send_notification',methods=['get','post'])
def organization_send_notification():
    if 'submit' in request.form:
        noti=request.form['noti']
        q0="insert into notification values(null,'%s','%s')"%(session['o_id'],noti)
        insert(q0)
        return redirect(url_for('organization.organization_send_notification'))
    return render_template('organization_send_notification.html')
    
    
@organization.route('/organization_add_achieve',methods=['get','post'])
def organization_add_achieve():
    data={}
    import mimetypes
    import uuid
    if 'submit' in request.form:
        title=request.form['title']
        post=request.files['post']
        mimetype = mimetypes.guess_type(post.filename)[0]
        if mimetype and mimetype.startswith('video/'):
            type = "video"
            path1="static/video/"+str(uuid.uuid4())+'.mp4'
            post.save(path1)
        else:
            type="photo"
            path1="static/image/"+str(uuid.uuid4())+post.filename
            post.save(path1)
        q0="insert into collab_acheivement values(null,'%s','%s','%s','%s')"%(session['o_id'],title,path1,type)
        insert(q0)
        return redirect(url_for('organization.organization_add_achieve'))
    qa="select * from collab_acheivement where organization_id='%s'"%(session['o_id'])
    ra=select(qa)
    data['view']=ra
    return render_template('organization_add_achieve.html',data=data)