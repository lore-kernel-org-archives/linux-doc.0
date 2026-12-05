Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472920;
	b=D5drAsvwDzaRg8N/6XnxjQKL/ISR5aGnj+gLtnqpayeXjr3JMyzDBMIeSesP0X9rDcjj
	 BPzeA/iCcquCFegG8YGbRBMH6SS7FoxhD6NXVFtJWgOAfc+ajxXBJdw+0DJrIrtAKPSIt
	 YnJ8awfawUliKgelKCoRe0vldg1ZTtk3HNuVLlavifJ+Nsn4wxPTp6FeUq5BuZfaa+0Ol
	 zDoKpyupgnm4Iqt+L6SlatuefKacwzZY6UR5k9hh6YS9xI27vLoQ38eJg2wUDgZfEntU1
	 BKAnDf27M+8JAA8y9eG3q5Cwgvg8QOjZqeFOkXdUl6gINbHobBS34OoWa7a4gc44QVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
	b=WrzHC2WxFhYnOl2LCK/UsOw83mi5eveNcJk0iyBohogTxqMNTUgioJuEsd75A+b++69u
	 mQNRhDtgCmTw+a6eB5K70ztn3K8e83l0VOF6qtcT/zOc593Y80wpsUkzjGTz2JNgVy/UY
	 Vk2Ovmzw6ZNdWivRNzma2JOA/+vnmxyIF/evwdSxlA234kH4SyNOOI+kgnC5bCfMNgPAb
	 JH+ee/3njqKVLY1M7cHp5EYrGBqWwds8qJxsCzccVxHAMGqxpL7ELyubRIbtGMLVaAdem
	 snwpkmmUzI1+JR6V0sIVpOq0pmurwTzwynL6WpkqBxFAkntcyafERcf2rEShYAcjy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItzA13Ia;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AA4606A334
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 12:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AA4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItzA13Ia
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso16893865e9.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472918; x=1797077718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=ItzA13Ia08Bw/W9IUsfSm6ad7oZsQbk1MSxtd8fX8XUCF9AhOLxrFxUtKz1dVgu3oy
         gWczA1n0qsvWGBlkTNHgO2npk5aM07OhSd7lZDqoFIsubVcKSH3Dm0owJoyCEgQKWirL
         Negyjld4v1+C6IzSJ5Qbgs4EGR5qO6PvGMNop31DmcyWKCvFzELa3W6+HHzWS13WmT6G
         +pSCyMhetKmkYlqCttdpmhdbGSgIfDGv9os309qZs1usxixxSMRIVnFpXCUmcd6FZgQW
         YetuAHlqFhqf2ya1rRFJt9KYlOiy0M5ZgdaJVwS8kgkZEnXlR9mDToKpJEuDL+fcB8Lb
         Tw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472918; x=1797077718;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=y3+PWwit8TP0Tl3173mok/Wl/JHxwP82eWr7IQtflgA6B0li6/pNc5DPfFqPaDupFQ
         fbfMEmFHodhfxufk3xKJL5NSGN46TizmVbC+jA51g/MXSbYcslXIQSjrccOzuoA/fo8K
         KY8Vr90zAeBFxDSW0BhBah5yRITeIfDjbj3gVP3kJ+fOLcXmn7ZPOQKY0z6u38jiI/zZ
         DBPENO0gOAvMbunxg60zSts0KoXd47R8nxxOkDFWbAaFlnE/k+t2uASItJFFtTLUTpHy
         kUN6R2Rizu5RPQwsM6jVxUybgWVb8r+lX6fwaMmfi01PEb1gunZeyZCtdqLQnpeV8Hfn
         6Qug==
X-Forwarded-Encrypted: i=1; AL+hErEUEWmF5gSARhjM1SGYwH5Vw4s7SsW6Ew8/DnNr7TjdmjST3evUjVTxfW76ZkwP+5pQHSVeIDEX+FI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bHgF/84E1t81QZtMTDZCkU7ygnz94hja4Ht0Jxw6wV97CUEGy
	22ePsdOR1N+pdGIQprV+GFbxcfUr5YqsLGfLc5f2NTVdNlm2kaiuhQRa
X-Gm-Gg: AZFdTZej6EPD0FesTksCu93fMqfwiuo5qHD8Gmjeg5wDksOTJANihmd6sNxQO1NIAGv
	9Zjhm9dY/hZYoNZQMwo3KeDI8r9VK6MvQuAxVuy17S/AqJl5zI5dRv86Q2300IHmaAZjwiE/DAf
	5zVBr53EBS8PZykWKRuNRvTsFBN5k/XNfGyLO+AX2yPKgBDSevUgj/RIJQT9h9LN83Jf4WpLB09
	FjZCVwliKSo/M5E4YhkGZgCIzpBeyE5kLm9jEG3On3D4JlwUB0mI60/iRjV1hWczR/xTrUYPUW6
	jqpDBK1hIPF6L53UWsb/QGhBzefw+i3lxdrIDRo3SGiiR1nQrpgl7/97eQfWgugjQ9P7QAuvNWU
	/0JL6v9CvbPDm3mR/g9iEhTY2IAU+5hGESnvL2iNUKS28HG7aUbWeMVAp4rsrWGyVLJdtVXthWx
	mUZIPWjiMK1DblMbQKNwY3XdPJ5utFJAX7mlNrALzR1Ck5TZO97xy0k7LlXElN+jJLwN2jTUXwE
	jD3Cpb8YCoGh/9giwcmHQxWRqW4pLsS9/voNL5XU3FTo+tdGlbFwKq7I9o4bg3JjkQPzJhtrQUf
	tJWzYuBBtRjtUUKd+2NyejEWjr9VEgCjmwzzxNHnQQdEqrBSDEExTAg=
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr86426595e9.3.1796472917530;
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm10020067f8f.14.2026.12.05.04.15.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Message-ID: <63224c35-36b9-4f9a-8918-c34d6631770a@gmail.com>
Date: Sat, 5 Dec 2026 13:15:13 +0100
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
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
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
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
> 
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
> 
>     vCPU thread                     kworker
>     ===========                     =======
>     __kvm_mmu_faultin_pfn()
>       hva_to_pfn(), FOLL_NOWAIT
>         hugetlb_alloc_folio()
>           charge fails
>         KVM_PFN_ERR_NEEDS_IO
>       kvm_setup_async_pf()
>                                     async_pf_execute()
>                                       get_user_pages_remote()
>                                         hugetlb_alloc_folio()
>                                           charges the root
> 
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
> 
> This changes the charged hugetlb cgroup in these scenarios:
> 
>  (1) Kernel threads that fault on a user mm, such as KVM async page
>      faults, kvm_xen_set_evtchn() in the irqfd work item and
>      iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>      of the root cgroup.
>  (2) vhost kthread workers, which join the cgroups of the task that
>      created them, now charge the cgroup of mm->owner.
>  (3) With cgroup v1, threads of a process that are in different hugetlb
>      cgroups now all charge the cgroup of mm->owner.
>  (4) Processes that fault on the mm of another process, such as a
>      userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>      /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>      target's mm->owner instead of their own cgroup.
> 
> ... which should just be the right thing to do.
> 
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
> 
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
