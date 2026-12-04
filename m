Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384952;
	b=OIkR+MOFP9SQABcT0ilQKqFyaWDmvc3DKltfqynEAomtXy02RX24c9wExkshmicgMmEm
	 idRpQwSHzgLJQGkcX8D4qP8WfsJguyGUDUjOQ59l7a2kOIndnHFliJq08vR5YZ3QkM6IO
	 nmitMaY0/6WTHp3/Lr6Q2acnPILhkDeavCqPJjZPG1k8VIdJBsHcytOp7prAT2xaTfcAQ
	 UZfKEVwE6HAg3oItqBQfVSIn2VWp5vY6mmRKAYa8pA+eFkx7ILn9w4Spm1p9RyPp0l0uq
	 +AMToNqlA8TxdJfinWb5Eb5O+C2CsQTV4Nj3M3VM8TfcWVeLSmE/8KCUgf1iv9SeGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
	b=lxC/WVsbUUOIjZ7eSYT99y5MmvE/qlEAWFBC9UYLJfTwDhdKoR+cLx/W/lPEUn9l4o3E
	 2gqEWWV495aUvr2gSZUQ4Zc7lPT29BHcKR8x0SOWrGeEpil3MUkK9dLxSBuSbgoExbrRW
	 HLlbtxXUG9x2sp2GbZy4DNh70wRcLucHGqMwWxxKLQOAor244o1NZjnAAd+nTW8dGkLO+
	 hyrpnPiiTokDpS7Qd7llGqvLzFD1CTwUN8BjkFfS3jRUHgEKlNviv02uZ4FIxcMqfY2G3
	 dw3CLr2vBJIDLfZQmltWYH+9Bvg3e/bWuzxi4yIusuJJNwZzU9vHiDrK4bEYcZR/wIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvW7tKGm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D31606A335
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D31606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvW7tKGm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so434904f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384950; x=1796989750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
        b=OvW7tKGm7rfar4IM5Kak8Ldjdxko0sq4dcym4oDYErnxtJe5azySq67qO0K+eEA7yD
         CHS3SFB/CHTKcEOlvnXPNEYHI524ARq18GwBsRBs5dfR0VkeyTSXMzeQu20fjE0bq9f0
         6mPDKdLbu4yaUCehEAI4aqtPEWAW5E/TvPwo/t7PgvX9KZ84YOe6T/7DmnndETebdwsQ
         UzALO2B63BQ3tFkFAj4JKzG7e7zrqgqx6/444PZxOztPjhrleJDL+qMu4QtuTTWhavMF
         AQcJnlt+AkJwaO+rf64vNKx01sESR1wEuFl/gooHUhCd6fJRMf3UdzBn7UsoKhMFs9VO
         Jbwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384950; x=1796989750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+68bfPZNSBM0lDhOU40By2g0STDvJj8CefcNMk5wE1M=;
        b=Uhy+g9xNF0EhNnemdwpgXxTk9lp/YI74yDbcxMCv2jGKMVXLUv5tLHnm2O5T5uKZX8
         ONTqjS/qxh4TFhSjMeU2zHQhMuCWaAw7rCzIsCWKEUWKKbjDhLGt9x/d0GiVTxCFXu6n
         2NX5BQvNwMiHE+FdsUAtyTwZ7y5j4zQz0l7LVagz78mA7vUvMrSBm88DFERASZsV1NZq
         iH2b4JiGnzdFs33f1WpJjIKnFMSOAU2mxzJ+XBCyvU6kmJGSHTxij4KYS5wuJXBV7IQC
         o2UMheqovdd1FFzcQa/J0tYDDfyw65iQSNt1DjDT0kVxCwMRTNO20DxD1JlPLvG6HSzd
         ep4A==
X-Forwarded-Encrypted: i=1; AL+hErEr4cDolP2W+QyRMwkm0SzfE21GUD02uXNsRYcKy9NEgYvAGgSBZsuKQlGijS6kJURthgRkmXINAV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nO1YlzWHeBgmciOKGa4xcspi4EDk6KaBElMPRFVW60DWkdrhS
	U+yX78aP0XwrwpLQ80Qr6Hw48Gwdvupksg9K6MeK+8WWljNqCRFzWZEF
X-Gm-Gg: AZFdTZcm1z/NBtHjnBEDQ5xPQLWVn76sea4nnnyfYwQrAmLWG2aoSBP7tzGd0+JWP4B
	cIo/dLmWyorm9wVvMyKSjIACQjybwbza8iFu0YjUtRizienFbSQf8Wq1HEYZmwzoJdzqoUy73ay
	j3LsfhxSN/FKg0m5CKDq9C8zSCCYBjO4Z2NDh1gIMi/fnoHM9ODHHMBjVY4ZxZBJ1MDQBn9U7RE
	TRBhBCIIpmtSo08Udhst1b2gAcQFcxkwybPe/DBNuiL3orkoDyNXb5yDxfF3Ms0g3dH3xATQrjj
	gxqYI/6p555KY+OLWxon/aA/TQme4/JjpjSF/kAg9ThcmDoW/Hn/+OWfjKTzDXuLYBMO5c2JHCw
	CZmjWvMXWnu4v+t5tpKWLhCPbB+H5xYAVqxbi7Ns1ocAkDNKxbtBvBPsurAR2Ahc5D9oDiwd8Sn
	4HaIhBivf9ctdtWFIC9gy53rBVxMc5NhTFseI8Vh6YtuUrVtqpcD6wP01CJE84Raps80chUVooB
	E7VeAdOXyJOzcXGm6wFp507e7djrQTGwyuZWI/g8jFbdn1tGiKkFyjwTbX7+lPHHdxMQA4e150A
	/nkaCytG0OIf9OfE2YyxtWlVJbOMaNEFKoRDI7yTJfraf/8TWfo8AzPj
X-Received: by 2002:a05:6000:1884:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4d1ea887511mr3941874f8f.41.1796384949666;
        Fri, 04 Dec 2026 03:49:09 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm4827470f8f.7.2026.12.04.03.49.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:49:09 -0800 (PST)
Message-ID: <837b6aff-4a85-403e-a271-45f2da9bdeeb@gmail.com>
Date: Fri, 4 Dec 2026 12:49:05 +0100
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
Subject: Re: [PATCH v2 31/35] mm/hugetlb: count migration entries at fork and
 unmap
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
 <20261203-hugetlb_fixes_2-v2-31-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-31-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> HugetlbPages in /proc/<pid>/status can be wrong, and even drop below
> zero, if we fork() or unmap while mapped hugetlb folios are being
> migrated.
> 
> There is an inconsistency: when installing migration entries we don't
> adjust the counter, treating them as if they were present. However, when
> copying or unmapping a migration entry, we don't adjust the counter like
> we would for a present entry.
> 
> Let's fix it by adjusting the counter also for migration entries in
> these cases. Add pte_is_migration_entry() like we did for other softleaf
> types already.
> 
> This has low urgency and given that this has been around forever and
> likely nobody cares, let's not CC stable.
> 
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
