FROM public.ecr.aws/lambda/python:3.12

COPY ./src/app.py ${LAMBDA_TASK_ROOT}

CMD [ "app.handler" ]