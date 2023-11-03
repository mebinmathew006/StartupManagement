from flask import *
from database import *
from public import public
from admin import admin
from api import api
from organization import organization



app=Flask(__name__)
app.secret_key="qwerty"
from flask_mail import Mail
import smtplib
from email.mime.text import MIMEText
mail=Mail(app)
app.config['MAIL_SERVER']='smtp.gmail.com'
app.config['MAIL_PORT'] = 587
app.config['MAIL_USERNAME'] = 'projectsriss2020@gmail.com'
app.config['MAIL_PASSWORD'] = 'vroiyiwujcvnvade'
app.config['MAIL_USE_TLS'] = False
app.config['MAIL_USE_SSL'] = True
app.register_blueprint(public)
app.register_blueprint(admin)
app.register_blueprint(organization)
app.register_blueprint(api,url_prefix="/api")


app.run(debug="true",port=5029,host="0.0.0.0")
