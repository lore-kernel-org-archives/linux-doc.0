Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241179;
	b=2+uyHp/123/SxlPdvi/tDYzaRkbRqa6vDI1Z5V/XC5Pp7lfOwmZFOEajvDbYriWdNToN
	 oBlgIWg2ubb2pHm0vQ1RhLE6k0Bau00jUrOA6E+g+BICHjMhf21YhpJJ/ly3rhoKtPOvU
	 Ion+f1Ouv3ZaCV6RV8zhFs+6XiicGTBX6ODu8AC4LcGx/WpTAhhUTmh434vRgyW1Tm88z
	 oPqDbHlCaQZKW1KW3/vTiL+RZuMQT6yANAe300uNtNPJs+SH9VhFx9gv65749hu95hvFn
	 ZvW6DlE2fyO/Nj/OgEcJC5kJI+Y++3kQCjH7QPBnojxLHz8tOadM7wp1GvwpMgV1bEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
	b=jc3aRkGRzDHs8mpVXfSL0iGTVlTJqR1melLRUp8P+w117/7xhCuZc1hXTLQxoMs50BAW
	 rV3kIEtjcN8cgPjX4psSoky25f5zLKWWF0wYxL343NbYgNcNi29W95lElgd/JdyJKbpYX
	 htI3Srdh9jTwhpg2+swzv3Dp39J1rfgYkJyDgGFD/hC+iSMIRBiVZgRka81KBgaDpA07n
	 IDdRvSECreWoYmBhYunnUYS+QVNuEETi+R6XceX8RYgTEKFJFfo7eC6PSUawszGSsEzaW
	 y1Wfq43UD2lPi9VxQF/dbEZqE+/B8l3e+r1My742J50JUfTyZKQv8WKpMsyj9UAGdAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Narfk8DF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7FB606A336
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Narfk8DF
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c7445cf85so39961cf.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:52:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796241178; cv=none;
        d=google.com; s=arc-20260327;
        b=GNi7K7l8X/VukPnhTYpiHskQt/mTnHxvAE1G1Ox1btrUeMhJWIOg1pQY8hEVqUv+jE
         JFA7/2o5rqqN8E/iKkZc9YnbGYOMQUGvC4sW1xF0g7BfNfaqgxia6hYJIKjPqGdsGPEC
         zSUfSVLlRpN3TT4MBJQdMCsTEK7Q54sMsWoSEwju6uMU+29vmwokC6ELwK6C4JQIxMCR
         bybOUlVX0cpji4S5r58hj3W06TXx6NDvAo3Vx4zfya6F5ILusXGctnjyHQy2QmQlT4fJ
         nHwBEtnK7GT1ipKHIBWkw63VPTH8crFyVmdXUNfZaRBYzaOMV8YWClHn1Pomt28s/ANm
         UZ4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        fh=F2IqKUEq57X3WdDESrI3yeciiNbSkqfRAM3LKY4t51c=;
        b=PAdjDsDmAAN7jRBLFlf3TNGNvfnmeq8gZ3czgPB/tHglJ583nng7W6Qr0JN3KmWa2T
         cCZMlYHoAPlGeaHCwnPRT3qsKnE32yc5DzpCblvyYq9B9KC93ORWun+F0UZ6F9R5+r+2
         MgyHQMA/Gwks0woUTQdFtg9hyoYOpOdJ//ywRNo+PbaKxwUNy4XUoVUNWhNGgG4+bC6l
         8XsGNntfCROsr9zzIlaqjJwhoKQULJKBjqrZfASh+wnsqhZxUDYAz5tJ8UisSGhggK3f
         ZaCTjn5g8qcJJigSHttse98K5/La0blBEjxbqkNnbWRVEWBei0TPL4WViuICzpWe6r57
         D+hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241178; x=1796845978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=Narfk8DFdAmZ7hkoiEOesqDrMSKDrkkiDZ1Ef1JnA5HiwE815498tnC5XlT/EC2aN+
         GPo+Cs0hbwtS0TpGUn7ZCDfbOfE2fQylW7bbYN+YKG46DjAZmUlz8qOK9yVqFF79J516
         L3ac7cg7miqvVFZkt4R8J8hh0R1O2FQ4YJ3RfPZqIRq0qq9cnTpf5v7EfqjKBPSPXUUF
         /o11qNCtaSEOv3+7a7TZrYkts7P5bpqMH4FnnyDno0YhnVhz3B+p0JFVFLgavXR1vIIN
         ObvB+bSawMLC/pnEwdWkK0DUKQkZ3WNK0h+qDfkXD46UsF0W7+bi3KceUsouZQgo6SgO
         U8nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241178; x=1796845978;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=Pnv/37eqhid4gEo48E8PUB6Hw7lszQWHNbqdjPq1kBwjJvGg2aKoNkpKXWRA0hYavY
         XhQS4XjdOLcXoQv+Kv/14TNnT8EW/rGgLitxcNpKeYIwF94EOc7xMhXqPmkS5lH4xNGf
         QwzEjrxzGnNHncWVugTkEuIo9A13ymXpN0rcgFAvjFrV3ZQ7EvUK/2ryBCNTYUEyrrfz
         yVnU3IkCL9oFQYCCYMelW2WYrKKvnMMU+lvaUvG+oHO9cbWJKDN/MTivoHZgc5Rrt96P
         vHhLc41SyWXrYYJnfTFYQ4VC6S7fE7mVibj2ADPEX2fWq1SWxZxq1zNY8HD3VOjE67IG
         wVfw==
X-Forwarded-Encrypted: i=1; AL+hErGajEVxWgmrva8HPFp6MT/Kd8D+dySdyDGUV1AOqWTwJ7/q526OI9vzvEBeH8h2LMNHiFBo1WfyXm0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GvMxZ3WQdFSi6diKlV9AfHKYXtXgUjApFft8j1T15BvRk1jp9
	z7jU1dI//tYXdx4wPA0idmL0+/4MyaPzzocmWVYBHNyFhrjyMv6/t0DIOHDkKe0E0kdCAqFXsaw
	Ljyo5Dt1NSyg9Jw9MwODCtPsgwCUOhFCfMEFlw3pa
X-Gm-Gg: AZFdTZdRlLM5JKmAlkG2iKIZPvUHwEWQnkGHKeH6Kh5Eio9cOlzqRBCHG22zPSOmA4V
	hoOEtzaSVmyRNM95sMokuyobXATxv9pgWkg2H2fbn+1FtkL9RJOPJEkkl9o/8XpzEJRdFuxnayJ
	jqd0qRo/sXQhuOkmJrXj80kcfptYYcFn2cYTkLL/yYq1W/gNCbhd53yNotrmHIP8A+nx+nVXwej
	hQhf/mlsiCjWwgd4S15lKeSwMWBYcDjyqZq0/kztmqaeAnDW3cGOX5EWkuIcS1XvZ6XdQyoai3f
	TrsWeCjHKdcX51V5ONM79dH5jRFI2Kt6jqg76/xoMbYAeKYMM6Lb9ZDwPrDFnilq8+IZ1wFRI5o
	6xF/vn87sV+1dMTk0L7+XqgcZRxPq0ENAP87evxdaaJInkjEurRufIQ+EV1fKYPcfK2VHDLIDUA
	wYOzc1hUktRLbSlLOE757Jd/rGlVU=
X-Received: by 2002:a05:622a:4d9b:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e2748df48mr613061cf.12.1796241175725; Wed, 02 Dec 2026
 11:52:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org> <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
 <axBwH0Pjt7kyHr4D@gremlin>
In-Reply-To: <axBwH0Pjt7kyHr4D@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 11:52:43 -0800
X-Gm-Features: Aa3M54rMWpJxVegjKfMQ5LO8ZxONfimaSi-WHg2FMqG5P__3kV17tgoGqLJdRcY
Message-ID: <CAJuCfpHqpf5wqDKW6VGr9GxoF06KEhQ6+FkeG0iuOHxs0VSigg@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:25=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb=
 PMD
> > > sharing that the VMA can't go away.
> > >
> > > That's very very special :(
> >
> > Indeed, that's quite an unusual way of stabilizing a VMA...
> >
> > Sounds like this is an outlier and not really a performance-critical
> > case (I might be wrong, so feel free to correct me). If we get more
> > compelling cases, a dedicated API sounds reasonable. Ideally it would
> > include assertions for the proper locks that stabilize the VMA.
>
> We've literally already seen a case with BPF doing something broken that =
forced
> us to change core mm. It's not a theoretical risk :)
>
> And it ends up being VMA people who have to deal with it.
>
> So anything like this would have to be explicit, i.e. a variant of a VMA =
lock
> that takes or at least asserts the required lock.
>
> Hugetlb is obviously not a great example as it's doing a lot of things yo=
u're
> not supposed to do (their own variety of 'VMA locks' especially) and 'get=
s away
> with it' because it's historical.

FWIW I'm planning to do some long overdue cleanup in VMA locking APIs.
Just need some time outside of work, so hopefully over the Christmas
holidays.

>
> --
> Cheers, Lorenzo
