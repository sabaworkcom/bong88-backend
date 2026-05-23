select distinct ci.username
	, ci.custid
	, 'Super' 'Level'
	, e.currency
	, c.site
	, hl.username 'Headline'
	, case when ci.reject = 1 then 'Suspended'
		   else 'Open' End 'Status'
		   
from (select distinct custid 
		from custoverride with (nolock) 
		where minpositiontaking < 0.4 
			or (minlivepositiontaking < 0.4 and sporttype = 1 and bettype in (1,3,7,8))) co
	inner join custinfo ci on ci.custid = co.custid
	inner join Exchange e with (nolock) on ci.currency =e.exchangeid
	inner join customer c with (nolock) on ci.custid = c.custid
	inner join site s with (nolock) on c.site = s.site
	left join custsuper cs with (nolock) on ci.custid = cs.custid
	left join custAccount ca with (nolock) on ca.custid = ci.custid
	left join (select aa.custid, groupid, username from custaccount aa with (nolock)
				   inner join custinfo bb with (nolock) on aa.custid = bb.custid
				   where isgroupheadline = 1) hl on hl.groupid = ca.groupid
where ci.roleid = 4
	and ci.custid >= 100
	and c.currency <> 20
	and ci.closed = 0
	and ci.enabled = 1
	and ci.custid not in (select custid from Dep_CustSuper d with (nolock))
	and s.islicensee = 0
	and ci.username not like '3rdSuper%'
	and ci.username not like 'STEST%'
	and cs.isinternal = 0
	

union all

--Direct Master---
select distinct ci.username
	, ci.custid
	, 'Master' 'Level'
	, e.currency
	, c.site
	, hl.username 'Headline'
	, case when ci.reject = 1 then 'Suspended'
		   else 'Open' End 'Status'
from (select distinct custid 
		from custoverride with (nolock) 
		where minpositiontaking < 0.4 
			or (minlivepositiontaking < 0.4 and sporttype = 1 and bettype in (1,3,7,8))) co
	inner join custinfo ci on ci.custid = co.custid
	inner join f_DirectAgencyList(4) d on ci.custid = d.custid
	inner join Exchange e with (nolock) on ci.currency =e.exchangeid
	inner join customer c with (nolock) on ci.custid = c.custid
	inner join site s with (nolock) on c.site = s.site
	left join custmaster cs with (nolock) on ci.custid = cs.custid
	left join custAccount ca with (nolock) on ca.custid = c.custid
	left join (select aa.custid, groupid, username from custaccount aa with (nolock)
				   inner join custinfo bb with (nolock) on aa.custid = bb.custid
				   where isgroupheadline = 1) hl on hl.groupid = ca.groupid
where c.currency <> 20
	and ci.closed = 0
	and ci.roleid = 3
	and ci.enabled = 1
	and s.islicensee = 0
	and cs.isinternal = 0
	
union all

--Direct Agent--
select distinct ci.username
	, ci.custid
	, 'Agent' 'Level'
	, e.currency
	, c.site
	, hl.username 'Headline'
	, case when ci.reject = 1 then 'Suspended'
		   else 'Open' End 'Status'
from (select distinct custid 
		from custoverride with (nolock) 
		where minpositiontaking < 0.4 
			or (minlivepositiontaking < 0.4 and sporttype = 1 and bettype in (1,3,7,8))) co
	inner join custinfo ci on ci.custid = co.custid
	inner join f_DirectAgencyList(3) d on ci.custid = d.custid
	inner join Exchange e with (nolock) on ci.currency =e.exchangeid
	inner join customer c with (nolock) on ci.custid = c.custid
	inner join site s with (nolock) on c.site = s.site
	left join custagent cs with (nolock) on ci.custid = cs.custid
	left join custAccount ca with (nolock) on ca.custid = c.custid
	left join (select aa.custid, groupid, username from custaccount aa with (nolock)
				   inner join custinfo bb with (nolock) on aa.custid = bb.custid
				   where isgroupheadline = 1) hl on hl.groupid = ca.groupid
where c.currency <> 20
	and ci.closed = 0
	and ci.roleid = 2
	and ci.enabled = 1
	and s.islicensee = 0
	and cs.isinternal = 0
order by 'Headline', 'Level', site, currency, Status

--Master belong to Super < 100 but not in the list---
select ci.username
	, ci.custid
	, 'Master' 'Level'
	, e.currency
	, c.site
	, hl.username 'Headline'
	, case when ci.reject = 1 then 'Suspended'
		   else 'Open' End 'Status'
From custinfo ci inner join customer c with (nolock) on ci.custid = c.custid
	inner join Exchange e with (nolock) on ci.currency =e.exchangeid
	left join custAccount ca with (nolock) on ca.custid = c.custid
	left join (select aa.custid, groupid, username from custaccount aa with (nolock)
				   inner join custinfo bb with (nolock) on aa.custid = bb.custid
				   where isgroupheadline = 1) hl on hl.groupid = ca.groupid
where ci.srecommend < 100 and ci.roleid = 3
	and ci.custid not in ( select ci.custid
						from f_DirectAgencyList(3) a inner join custinfo ci on a.custid = ci.custid )
	and ci.currency <> 20
order by 'Headline', 'Level', custid
