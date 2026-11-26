{% set apples = ["Gala","McIntosh","Honeycrisp","Kashmir","Nagpur"] %}

{% for i in apples%}
    {% if i != "McIntosh"%}
        {{i}}

    {%endif%}

{%endfor%}