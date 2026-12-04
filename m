Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381766;
	b=yRg04G4w6atmDz6i0yf9fnuCqRgwtGlip4xC55mDy+6qROaaOKBnHmUY+Ww+9fBI7hZA
	 V+WQnlbVR8+850Jnt6mBc+0HcfXDSmxRbU6LHp2GsKyBJpCT3RDUIM5FVaj3DPCKViB9P
	 bwGpiT14U7czWeg1jFkdzzSoZMhH2T0TmcKpqYvlZ2SWQ/T3PlDOop7VutcDc6Xv+UIsu
	 TjIRuEbs2ezIrjvPtCU3saJ9RrGXpZWi34OCQsW+mZbA5yoNVlR7zTOlEJHNyYFe3vRh1
	 YUYLjdZbhU8aYvqSwrf7UJAxOvspVVA6DbjYWWPrmf+20g25umAFfGheSrgqTF1Cl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
	b=jqQKXASK890CtRB7iqdCrbbo2eu13SdD99hX1a7f/XK2FB1FfOqg5xEDuZUitxTYbNgE
	 KzvHYa+nL7w1zV+khlwwyKNi3uRzbEtdLoNZa7K+O17eafcuRajw+HhNuJOffg+/DDdZQ
	 mVDL23sFoVYSd+BH9ViJdHku5BYHRPmO/rwSy9/uh0M233p+jfJtxNEkOXRLK8BUFXHiZ
	 8zCA3z+cY4S2MPkwtmPwL47SqhdJuJYRoLfJIJ6IuHmaHat/B3Q/YWA8gY/Q3jVwFEuBd
	 qKUDhUKuz6To4Da+cV1v4eX3i5EyA9WcztS/2gkGU3i/p6/FgUMQGLKKrpk65U3dryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C6606A336
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80C6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso8720675e9.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381761; x=1796986561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=rFwG1ZKCeheU1CMtyxC7bubg+Z+lgQB6MIkmS+T1/gmZSH0t+xTWIpblvGTc1I4tIP
         D27xua7lPT4bEqIw7d5xFlasBrxjuZ9QA41hersywls1EEGhE6FYWTSLC2iMFBw/PD3S
         rtwxGXpJebZCCzU1nwCEGsRIE4i+SDpIU5phFZcVEe8CoWEyYdnum5NOkwL9VNpi3am2
         MH7x4ebc3jQ3LQ317ZXV2W6nUuo21aH+lNI24RAnKSiuAfeze1IoZLtqOwh2NWPp1peX
         6atZsF6NtmGIvUGRKscExDhoCD3hJD3wm/H957wybkIaK5VkKLaSej3O/tXdWQwQJTtL
         iRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381761; x=1796986561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=2yFzU2+/66x4WSLnbMO23DRogFBth6d3JN8HWoRBll2wf4FEPieQgYTRdWEDuEtbwn
         d2dpFztt8JqS/D8cguVrcL6SfOZVmkjjF3slealfIXBs+au3fAofDzVIoqkoltHiFhLz
         RgluCrCY8mXUpp7hGpiWmQ+7aXLSF1QyU6bw1try1RM6y/HW3MFOjEwdKftdhNl6lFmE
         ZPi7XQEa+5GvpZCfeqYs2YjbKzIkMW22lCqpUNiWRxiaEKIhFx5r4UzAR2UL4v3y5I+b
         hJNahClGfLoiFETGnM79PgScDhMlEFvrSwd1d814ZmlKej46eSgCwo2qpocShku9f7KD
         Vguw==
X-Forwarded-Encrypted: i=1; AL+hErF27KuBDAEzIZWdEESNCEomGKSxLuR0G7ujfU2jeti7yB5c5+lxXzOhP8TlL30cU4nlUIUfBn29+hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/WxSWpSRBOwzhEl9FNoqW3vQCt882O39O3+yb+cXPmZaVjymH
	PoGtbCJ3VXx/bw2vBVQJLKYi+ADqtIvrpepZud6n6RTk84RorOpuMeYd
X-Gm-Gg: AZFdTZfsAzF+1PNsf2oZM4QkCQsPQACX3o13EBOIl5fDsbsU8ZYy4IeO+NLrEJepJb/
	aY1uN9wXx9k/vrxdWAglDnLOeK1G7K0hXhhak9GdM06XVmHPnFxJr3OpFHvHaNcKbV6NKNOB3nA
	Js+5NQvrhUbmjo0Uw7QMN9/tHF2JxoHUnntmvtFOSs8MEOV+avDSwXmdorllAaqolPcaA6tUXMl
	OheW4Jr2JoGCkmGtROUyxC47Se6/36hyCQeRhcFc301+V/voRsr8IqQqkouT/VTCv4aXnWwzl6k
	iktrbtxIx3W5AaaBtnC+4/zBUcXtqcENo7OydSYX310cMSkO2tlNj204m6E/vJBqKDvosidQnY8
	pZ91dWX1iWZJoX+tWBDbrIiFhCyiUpI75kQsU7lF+G75dhn4X++S6U/+TyC+7S4FexNZoGfwimW
	0TFOadoGUwe02gxZB5kaR3ejQwC9Zz1K2l2YEtq6VignPxZ8Hy2rjo2eToWhYH5oam12cvDpbHG
	P0VOTWp9OBaHhZYUwkQxzyzv7S86txBPlTRLaxxt9VYyNlabeIySZevGGxsMh0na1zQFlyGgluS
	pL2danYWPPvZOlXobEvyQIoZoDnVdcYS5Ffjrjv0qIizawSFhRe5LRc=
X-Received: by 2002:a05:600c:c16a:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bbeb89cc31mr23838595e9.20.1796381760828;
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm140385865e9.1.2026.12.04.02.55.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Message-ID: <a1ad6b0d-976f-4709-b642-bb6180f9add4@gmail.com>
Date: Fri, 4 Dec 2026 11:55:57 +0100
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
Subject: Re: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
> ("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
> vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
> clear_refs never clears the soft-dirty bits of hugetlb entries.
> 
> However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
> CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
> without VM_WRITE can then loop in __get_user_pages() until the task is
> killed, with the mmap_lock held for reading:
> 
>     __get_user_pages()
>     retry:
>       follow_page_mask()
>         follow_huge_pmd()
>           can_follow_write_pmd()
>             pmd_needs_soft_dirty_wp() is true
>           returns NULL
>       faultin_page()
>         hugetlb_wp()
>           set_huge_ptep_maybe_writable()
>             no VM_WRITE: the entry stays as it is
>         returns 0
>       goto retry
> 
> Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
> treat hugetlb pages as soft-dirty.
> 
> This has low urgency, as the loop can be killed.
> 
> Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
