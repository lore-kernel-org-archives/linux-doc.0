Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385511;
	b=GydPwIlT+s8f/aZmiAQYYrHmzb+6Wv7+Nf76Vf2RZNTmS1HgoJkQWoQzjZKcSFpjaNii
	 mmTfKr6h3BESeSTaHhIkzURVuPLiWpyTL3mCuHdqVY1PPHAmKJLEhNH0m8+8+UDNa1v1/
	 KsSFfEtSsN1p/EzeEG6NjvXV4kHeU/uUx/zBHNci1niCR6/l0V8iQ7blSZT5+SJVL1tSv
	 SOO0Fy+lrrhaV0gUHFMp6p0nWLVLsJbJpfH9ogI7Pi88qDAqsLZCqeIM6mPaoD87RScsF
	 fadN2KUrhbBzzU4O12El0EA36ZtUNJ1y+rVcgeSwpYTSG2AIjeqfqwiHuQ6ux7dnh6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
	b=o0DrHjIgj4cygeRjLnap7R3z2Zi//bQ6ARDiHtlBmO2IL9zAFiWLI40HiUPMuz+vuHdf
	 M5iXaFx21EXDmDuaFncFIzCtqcEJCzP74/6RdI5yxzQyLwB+Z2+tAsjh7bm/smhK5zjIx
	 3BEthbmoJIQzk3izoQntHlR6zBikh/0V/Y9TIWbmmfhcjF4dDpmMD4WlFfD6b/b3fOpM5
	 FZF6dJkcEEU+53PqiP90WPPdRTiRxuYNriiqOBUALt/wWyLnSL++pDSyQ5l9OK8NqbSPa
	 hQjQtkcNUm9pMQ6zQbk4X7nx6aToguHWfbhUIKspy58FRZNLNCfDz6id13Lsw/CUJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A841606A33E
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A841606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVGSinNu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso5605835e9.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385510; x=1796990310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=SVGSinNuXzoFuI2jq2EEZGtaUOevcSwtiEAYjcHLXqHzJs7C0KKSkfdPb1xoMx0mHU
         /XN2WgB+3a9DsIOnw78cftc7/fnqSGQA8AtLZAFYjc7EC/mU4JFlemtB22apjbf3Gf/i
         Q9xXGFYatJx8oHgutuBHIvj7Nfg6yC/5yI+RGgeIGxhHYXJwd5mutrN35KFEmZwCwxk0
         7slAQf1Vp+k0X5nXygbncVc3H/mHpeLxX9rN9OSKl9tGXpiZxMZMpRhBrJRLk17TC/db
         Mp+xxobAqLF+Os677eLBffu3pPWFXu2i/9fkmo9+Z/I6osXcvTBCUD25l6tRueRdo4MI
         +mMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385510; x=1796990310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=YBbav0ljWqqsZWIh7D02AokPmLEzvqqyOnxYeu9VfJB6gjv77w3nX4h4DZMfnVFE2H
         qu8rPDgezILKnhl1Ht9mN+mCbibg7vQsC5mnQIjCVZzqyQ/SUFDqkaxgWSByf9hrOSgo
         txx0JWv8YZxFTOcpt29IuTpShMJ0KdpOFnXj5SSpuUuWvZS6IoFvD7R1FjJF2Rb51ENN
         wN4Rhd4S1WVIgOODjMB8/8RLnbJLT+kmnUzwV3NPCK2I/86kTslsoWLSNKBR298MKXAQ
         uwY1qA7i9gxZnMicGXGaxD5rHdIANohMTmegj4zs6v1v5ISPSApHQtdjG2W6N5cCHcur
         FuXQ==
X-Forwarded-Encrypted: i=1; AL+hErE7ITloey52LqeGaZfiyo2VEEZbvGqtdyE6VLYyDDhxWuVB7ShuN4U97oPfXVDYb1he8vI7Mkosc+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DdL3WwjDTKLQMqo10SS/6s32Hw7L313Ut5E2eQHW9KWZo6yjq
	j1TUOEdCLqDg0kKsjYdYXAbI7xosy1knrcdDrJqIwvvaCY8Yogm2xDDA
X-Gm-Gg: AZFdTZdlVbAB93ZhCFPexRHBC+O+Aw7PtsGRSIUoI7j/U3+d4D5C6O8WEIfhZvi9XmS
	xQj2XEggHEIRbUJIyXKLiD+4oN2YHBX3W7qFpIVB+MTOSKeNy0pqkIchwogx47Rt94RxBXDhF6+
	1FvfdP9UC8fMPJdNYanrsV2dlzOhWuni4iqmaoX5KvBMdg44yxRCBH44UDdVbwoDaQ6EctLqDk7
	47EmMEIFg0MOYz7OVZCY6iTvqnuB1tAw6vccF1VZG5C6zS1U8Go8hV+a6mAzGNVwlf0NAPNjncw
	2QECkUEi7f94XWSuHLk5qAbVIJUB6hrSLH9Ima9kwNqG7v+a7OFEPC1HFAgNN+VZ3VZxfsLSe4o
	x1C6qgEtgH539E1C01r7sa8vQcPgO0detGfqRnOU6dW91gbFHdquLd24T/ROZwodQkbBaXkKlTc
	+wsP4QeZf8DZK8Ti+toAu+Xtk1hN/3oFr4D8RUZl4b0956EEOiZpIrUhwqAHwzGqJUgxOZg8zN2
	4pZwJo3FGrAJqrz+e5y0MVYixLEThSeuh6Rc7p8up5z+I3xn7jz89XDxIzwYgLL2Ws4Q5T2ipWl
	VD7/8/aeclZJ5YH8K1C/mjOO8qnHj7UtY5SR3s3sX6jDu9u6rykWfuXaBdnT8U4+gaGkxKhPBtc
	3
X-Received: by 2002:a05:600c:34d0:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bbeb602533mr30376805e9.0.1796385509866;
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm48432435e9.3.2026.12.04.03.58.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Message-ID: <01912241-753a-4a89-bd8d-49c5a870be3d@gmail.com>
Date: Fri, 4 Dec 2026 12:58:26 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 33/35] mm/hugetlb_cgroup: track in-use folios per
 cgroup
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When offlining a hugetlb cgroup, hugetlb_cgroup_css_offline() walks the
> list of all in-use hugetlb folios of each hstate with hugetlb_lock held
> and interrupts disabled, to reparent the folios charged to the dying
> cgroup. With many in-use hugetlb folios, that can keep interrupts
> disabled for a long time on every hugetlb cgroup removal, even for
> cgroups that never charged any hugetlb folios.
> 
> Let's fix it by keeping in-use folios that are charged to a hugetlb
> cgroup on per-cgroup lists, so offlining only has to walk the folios of
> the dying cgroup.
> 
> Process in batches to not keep interrupts disabled for too long when a
> single cgroup has many folios. Use batches of 32, like reclaim does with
> SWAP_CLUSTER_MAX.
> 
> This has low urgency, as it only matters with a lot of hugetlb folios;
> let's not CC stable.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: add lock checks, add HUGETLB_CGROUP_OFFLINE_BATCH, simplify
>   comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
