from decouple import config
ENV = config('ENV')


def handler(event, context):
    print(event)
    event['ENV'] = ENV
    return event
