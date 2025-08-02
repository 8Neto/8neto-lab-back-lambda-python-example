FROM public.ecr.aws/lambda/python:3.12

# Install the function's dependencies using file requirements.txt
# from your project folder.

# Copy function code
COPY app.py ${LAMBDA_TASK_ROOT}



COPY requirements.txt  .
#RUN  pip install --upgrade setuptools wheel
#RUN  pip install python-core
RUN  pip3 install --upgrade setuptools wheel
RUN  pip3 install python-core
#RUN  pip install "cython<3.0.0" && pip install --no-build-isolation pyyaml==5.4.1
#RUN  yum install -y libxml2 libxml2-devel libxslt libxslt-devel 
#RUN  yum install postgresql-devel -y
# RUN  pip3 install psycopg2-binary
RUN  pip3 install -r requirements.txt --target "${LAMBDA_TASK_ROOT}"

#test 11
# Set the CMD to your handler (could also be done as a parameter override outside of the Dockerfile)
CMD [ "app.handler" ]