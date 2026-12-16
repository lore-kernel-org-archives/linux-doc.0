Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460982;
	b=sA5FRUuSvT+PJp+PVLeRvbFqNkwCEWyEEG6fB/wPOqo0TlrZViiJuqwXaPd2KFdsmvQy
	 aSi609/tmCZDw3yYoBRD2LwfMPGPVqQ/+Yazc7mNdIPL4ILK1nfIDMS5d/QG6MGYPtZVM
	 xnoo18ppTlSSRMnlAokvmNGw9XGY7nMR5CuaVfY/QblpFh+Di75HIGVjwKoplCpJPPD23
	 x6wVHjlbXENjMrlZom9haggJi3ToAx9iP+6mPj/8/OEIup3vPn/+6Ba+2S9kgtecTw4Ce
	 L5otACuo5jE9d59E99mNMCMOIJDKXztyehONbHQkMMmD1gFISzBQ/dWSTo4Le8DHNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
	b=sUTTR3+veFxdUoBxVtJrWOfzxdmjg8GcXJnq2w0mg0kzy+Q0uFf5pHXluVYasZT5t3Cg
	 dbhkxpxmWtQRm7lONJs2ZWMOESBWzdOBzYo5jY5KB0/3E1aratxqU4ZROuixUBj2YrgoL
	 7SNUOo/QeWsdqw4acOrYrsZZomSPkNJjEBfWnxta2WYLq/byifWZYmLYPbQTfHWgSuumF
	 gShXEuN25+BD7wlxdzIrw/2GfA8qbggMkP4JkACxWeois4iBTi8PMMWudZeaAcTj4QdmK
	 ts6uML580kT+NBQp5gaidHSN/Y0P0vrjcIGcFUpOMvo6UPtrieJwvskK5AGSbFbRGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XN0KoEEq;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5582606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 22:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5582606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XN0KoEEq
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c3441515fso21857285a.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797460981; x=1798065781; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
        b=XN0KoEEqiYYktPsGJYvmk4gprCf127rPwNgHOfIkFdsiwUNOUdaC7ARdDt6Aq5Ffkj
         40tT9TSBu95vju7e2Vb9Y6lGZIpWqR+mCazbJn7pFn4BpkqCOyrasFS+Zyt4D8MF6g3I
         dSOHx1CodKgI6zFFgYjNa8dgyN/zqhy2QNFtk6CD8blWK3giKWkTIekzdLrbMAdfML+c
         BWJM47mRhdaa2iALRjFJe0icC/01Mp/kMU/g2TDMgpF/l+A3Gb0UFJlJaIUe3OgfrrT/
         NwYbhAOuUnmAJ0/REao3VZaPIM1Gm2Fw7YX8kOcqNtmYMdYSRWZN/rx3BzpJLKkwFWAt
         RfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460981; x=1798065781;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
        b=RCyh83L4YfJ0DDeSK59LDoEisqmfXCRfZNiq4ByFt1bKefv1udHp0c1SNixhgFEQ2B
         APpQF5OxTeqW9zP0U+z3oTYOnceCa1vJO+o6NZZQhSYzDlRWRsxqHoPdMdvqJAHj/mh+
         4f2GlPQeRmKDVHoSVgbBOz9/uzOh81c+Gly4/HL8rNXB+Rjj/sE5iUy9KXHvanrCc4sj
         e7GytpHR9XouFD1XPPIK9285fngdvOXoPnuyyMGJxUcgWENfsrXbCG9Y2i0n5/4o9u4i
         +M4urZipdOPPijhON6DZEQ4ozD2w6Q0ex7DPV/pzoGnJf0d3KzDZM7fsnQn0Ndg7sOxm
         HFMA==
X-Forwarded-Encrypted: i=1; AL+hErFXJbX8OzDvnAJYt1NMyNXpxpBEqCUULYHOUlk7beVymD314aWegbZ9HlPLb8lzGeduKMN6dA3b32k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHsjYz+0sVVb1fVL0kXgTfRKvB7uPIp6/Rd2ME17kgRzG7M+N8
	YHMFyz1k640QqT0lcvDwvADdwl4K1hg18nqiL7CnuC5Z+Aox6FoXXxeZvdAK+82tYNY=
X-Gm-Gg: AZFdTZeERAIgYLGQHQZxh2PrQ4AEKPZPkcarGD33IuXP2L/bdgFJcpx304BqL9e7C/S
	hMAWLQhRy7OcWlAdcvM1etOwulBw7jh32xd7Z7h8p5mUVqP+mlxDWaMRd0ttELM/p/znT+H/mrF
	UjOpPBZ5d1bBXacdjXya6bzBbVUoI41Ovf//FHkHDUjnnuUnUoyGaokuiURgbsiTR34xoWAM2vt
	HCkUcpeis8tohrYHaCLQscPY2vbkYWBDmbuQRAqZgc/+WqA514c75ZWf6NcYlAJtRZnNb/bnXf/
	2MZyzpA5LLBWkTTyROSuL1Vwd4Br93fpk9w9TdLLN0DibGm4cYw+Mig1pKbqTXsR2ePqiupahI7
	0hh3jEXYlHIK8+OuELewwmJA2FwD+atEqONPr+8EHuFrHQbAu2NWXyhS3+egQfyl12KvxtZ/DV9
	Pa4UzXINIFG1GBjN/ZkWMvh2x1FwwJYmi8xa1EEqTtITQ8f1x3ZCyySqfW00tDMFq4IQfSZh0wX
	sJugX8Wf3DheulRunXr1HHT85DD0UpzyFL5r5oAZqn+S38XVQ5zbGB54a+miNCUsvEKhNFQRhfc
	fE3XN9SB7XM7lp8R/NoovxSrclP8yXiAh9w2U67O7bNzwLigUYHSyUBSAnps3GmyYMUxlY7T666
	ARqMR/czwlm6U3Ue90cwd6TRUqKwDfWhwKcmxqk0RfgopQZcT
X-Received: by 2002:a05:620a:3185:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-94e6cb82364mr305160485a.9.1797460980917;
        Wed, 16 Dec 2026 14:43:00 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm29643576d6.14.2026.12.16.14.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:43:00 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:42:59 -0500
Message-Id: <179746097984.2840938.16235923625808051926.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> madvise() opens one mmu_gather for the whole call, so pages zapped from
> earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
> reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.
> 
> userfaultfd_remove() then drops the mmap lock and sleeps until the
> monitor reads the event, and until then those pages are not freed.
> 
> Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.
> 
> Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
