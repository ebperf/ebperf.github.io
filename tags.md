---
layout: page
title: Tags
permalink: /tags/
---

# Теги

{% assign all_tags = site.posts | map: 'tags' | flatten | uniq | sort %}

<ul class="tags-list">
  {% for tag in all_tags %}
    <li class="tags-list-item">
      <a href="#{{ tag | slugify }}">{{ tag }}</a>
    </li>
  {% endfor %}
</ul>

<hr style="margin: 3rem 0;">

<div class="tag-posts">
  {% for tag in all_tags %}
    <h2 id="{{ tag | slugify }}">#{{ tag }}</h2>
    <ul class="archive-posts">
      {% for post in site.posts %}
        {% if post.tags contains tag %}
          <li class="archive-post">
            <time datetime="{{ post.date | date: '%Y-%m-%d' }}">{{ post.date | date: "%d.%m.%Y" }}</time>
            <a href="{{ post.url | relative_url }}">{{ post.title }}</a>
          </li>
        {% endif %}
      {% endfor %}
    </ul>
  {% endfor %}
</div>
