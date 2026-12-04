Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389917;
	b=u1eoNWtUQxH02YhWDY7wIyfiUo3KXgYtzflo7Uhy0xQnssUEWZN0QS8Irh8i7wZ40Pad
	 72oQW29jq3XTBC2z1gNDuzCj8BPrXFArigrkqj1/OMpeLb+3z7abWC3XJHyVXIZM+X+SR
	 Qf0KD1yRtmqxVEOgQ4a5k3rT6xrIqKbr6+IuxTB8N66TzrWcISjY33QrDu/Adq/lBsaGd
	 0wbypj6PgW80IDBtwxNRlwX8KyVYzM6vlw3MTcMJaioYLQSdDcDABdlNl5QnWgEkWHIA6
	 oVT7CCdWwKlrHEJGQcd5NJg3f8KUyRgSSncyI7DTUFtaXveHboQroEMlypDUlHTChnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
	b=1mmN6FBIOKv/Ey37I+LCRrn4B1joBD1u5afl49XpRN9h6DJiC+QD7w9Q357N6UWvPSn9
	 JQJRsiUG8O550itnKfMAsCuS+/WJU7zf9gqvlrVXI4exIqFMZYOUQucTu0sCer5ZCYU5o
	 W4hTDn11C7+ZaTe9ZGjvZDAC7t+VX8sxwedyROFDqkZurW4UZXdWiIu9JPzZV9UtAVasU
	 2crDDgIVsXWmDwiibqSz0JFbmaQYcxxMj7wrv0BN8Mi66Sy9FIkFE0BL/5AUFt+A1sYSH
	 FhQ+0Kf8SSh7HwrqPObqCqXQRK7j9XjIUudvi4YxA49CjSwPG0dyHKBZ8PMR8J9lrmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE34606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 13:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5255770bf8so192989666b.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 05:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389916; cv=none;
        d=google.com; s=arc-20260327;
        b=KzWcjLDiocvqeFMwQ+Nq7pCcOieoksEiQtFov97WqAYeynUQxk0ZurbaU1SGfJZq4o
         2caCudozSdLYpoFeRuZ8cmXBCr6KLXFQB4hqq2EkPqF8EYVKynUqMwN4xP+vC5JEwM6+
         Vuva6+1mx6A/PZqRFMLuwU1C7RJZeOlB+NvA9GgyNJMxRGOLbM/0euUvcPwxaXJXSOBR
         2W1udiSSqFntElva9kfro3VQyabCwnAb0gkEEr2hX2lFtu7hbNTcyOdqDuidfBBHDnoH
         NLe4QIQoFV9yQQHFdG66tBzV9MF0uau2jIunLnXxQ0FwjtlBqAf6lg0dn9njiCGveYCw
         P1hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        fh=6j52QphexxOCwULzfBs8Q4BFKVqTLw/0ZAUwHE+3PGY=;
        b=INfYaYQHvS2qW3s1mT5NiCzzc4qXIUlft206d2liwef+N2V4cXspwMqiIK7V1Y5Nmr
         +nD/VbXCt5vc1FP1R8+laXgjEXkBod2moY6hzT8IfM5WkGdiQA6S/1XcXtUt6B8R5o5+
         ofMFJWZ9xfA5i2ozZutD/1fRyf5wwirdwZ7XNxJriEvwjdaETGcqK08pEJ7ZyD8WCko+
         Y2zwQVqLpgLvCZNS0jsdlKuyp/xvi/+H+zGPOeqPLT+AtmhnOCTvvz9A7+I5jda3aNgB
         sUVTtLziTMn0P5EIBJmI8PnyTut+AHIfpW2t5dKbWSgx63zUxkp22n+R98EHzjUn4g54
         GWdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389916; x=1796994716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=sThhCK+MWZs1rqS45kDr5AZV8Ddw3bPXxcuVS4QPLsvQ0KsRqscssKtkvtH3EK9ZMQ
         8Am84vHsMMWsubnJy1YKCh+ObkaCucGJvkQb02JQqe1wsul5tZchcSw6i0QcWKImN7Wl
         gaWWRQrF12PNiDpL1jhrSR5DFdV++aAiK0JOTv7eohw0cz4LH7w9Nr835XgrSO2hYvt9
         cvl5IwvF/6orQnMBf4q4unDEScX7kgk1brpMd+JstCUx4Mr5nJF1FVC6gMLha7Ka4IQq
         qeqF0F4S68TBPrhq3jnA4H6FpoVjmksgOzj7f7N/s7oxGAZ19diQsRCkkiF8OqCUr6Na
         wokg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389916; x=1796994716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=fveMppMC4A+CKGlRcURJ2XymhNQH7nwrvmHeaxMstGFRvAumtyRZ4CGRlSvMZzSfP/
         V4NVAbmTi58tTrobSE30bWy5d6olMKYemvSZl6XAlBwrfRP1JwfF1uqClr2UzI5kb0OY
         ugW1UCNy5xYhw477TJyBCcRtSb5KqS8OfdLZKBl9dRaHTyvF5UtN6J55vhoKO3mU1wJx
         5Q97o4Uf/hnyit9U7WewsD1LuiwC+NU1IKf4WyC5giuIiNlRFZchbjWz9tKnSElNKYXJ
         Hxl4o5LeifcpejStF542mBG/5xehZ6jKaJLbSFFoOrMNICBVloPsmlYEk8A5YwXTMuFe
         fi8g==
X-Forwarded-Encrypted: i=1; AL+hErELdZpMNZ4vIBbIwGI45jo24rsbOxgRd3ZtgfgZ+LKwOb/mHhaLDZPjKzeUav8XWybtXt+39FZ0bGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e5d/LCk19TY8rIq5qaI9NiGTDcQp3h+UBtLjCXGTZPKrcUP7m
	9/aIkgqJPs9wlv0v7hAsXKuKuTqFZspatLuYh4O9luTzUE8S/j0NLZ/Yp5yVNpfqBl7coynwV3X
	6kxaGFAl2n6ZqcgUuEwl3qLou/ssdE6Y=
X-Gm-Gg: AZFdTZdCg8KyB8S30LmlqZ6pHZeZomwPiKH5uF1K7Bi1nsygAUYDvHA9zt9GJHn50Vl
	R1sa146UCLgQiV23A6S9nJHOpMXJaq6asweQmt6uVKGfYwrqnWl9mamt8jo110x7naR+XVYVpAr
	67zYDBbbGV1bNVISOvqpjt6d93vLYmbkpAY8pGpfHy6+nTnoWeir3OJ7f55EpajVfvx3dEm5dHU
	DEzPE/fTsgUmljTOYBxJopNA7T5VdY2V56LtIHFueepxMPT9dfdHJbgYPtXAC52qWo9lHDFEtKk
	cPja3e+xyX3u1sMIykuWk2dLRzmY7i5u8JPUhyI3LPcPMLCvln8Y7KSzHRH7qW+gh94edTXuL7L
	w5Q6SNU9NrJRo42YIEN6f0UtiEbijq/lRWd5FjJ+XFlrdrn+HUGJW8kJoWhRlDV/qYmlkVBc=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c52624a4bf3mr135822166b.18.1796389915760; Fri, 04 Dec 2026
 05:11:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com> <axKudfuJamQd_i0G@gremlin>
In-Reply-To: <axKudfuJamQd_i0G@gremlin>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 21:11:19 +0800
X-Gm-Features: Aa3M54pR5pfgRMySiedf1Px3VZKM0TAYxcYquQCrfsEIjrxldzlHG5L2JDRXuLE
Message-ID: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:19=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> It'd be nice for us to figure out a way eventually to make this modular r=
e:
> reclaim backends.

Don't worry, anything that looks not so nice here won't stay for too long :=
-D

> The implementation looks sensible and you're breaking things out sensibly=
 also
> so not objecting to it though :)
>
> Also hopefully Gregory's rework of the cold/pageout bits can make this ev=
en
> nicer (I realise I owe review on that, swamped etc. :)

Totally understandable :), BTW, any spoiler available for that rework?
I have quite a few ambitious plans for maybe related parts, mostly
included in the cover letter and previous discussions, hopefully,
there won't be too many conflicts.
