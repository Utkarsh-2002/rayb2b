document.documentElement.classList.add('js');
var b=document.getElementById('burger'),n=document.querySelector('nav');
if(b)b.onclick=function(){n.classList.toggle('open')};
var io='IntersectionObserver'in window&&new IntersectionObserver(function(es){es.forEach(function(e){if(e.isIntersecting){e.target.classList.add('in');io.unobserve(e.target)}})});
document.querySelectorAll('.rv').forEach(function(el){io?io.observe(el):el.classList.add('in')});
document.querySelectorAll('form').forEach(function(f){f.onsubmit=function(e){e.preventDefault();var d=new FormData(f);
var body='Name: '+d.get('name')+'\nEmail: '+d.get('email')+'\n\n'+d.get('message');
location.href='mailto:info@rayb2b.com?subject='+encodeURIComponent('Website enquiry from '+d.get('name'))+'&body='+encodeURIComponent(body)}});
