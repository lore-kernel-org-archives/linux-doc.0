Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808213;
	b=dONwljd4/tfTE/y3Xe0t+CMN7udHjxZRvwoVcNXLbeJaNVc+nY7EAQQEUULtXXSbNhJJ
	 1GqP/aoArKOv2roFX0VWWTMVwpuAAE5MODz88Yuo0CFMLL3nuHjVf/tdc0+piLCwU9qCd
	 0f3Chi/qN2DQd3yla5q8JWtfsqhJbl3y3YnoKWkUTo2t3LbaWniELM8UbRABVIiX3rWMm
	 DTQQgEahgn2naZk2OFe461b6UvOd6JWd+UfN329IPP2bYJnDBpUmidhE0kKLSvcqV3X+q
	 PXEdPVOpZqpiB0lMV3a9a8rKPMeQYesl+1p6HN2wLlJbRCnL3iTBkHVfFD1v7aEplhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
	b=E/FQjJpNd+mtU0pM/D2QUL3MsMlpfelk46IsMaETkT05P1dfV3XFraMgZeJXTgiwgsNq
	 Gg60yg3e2P4geDlPxLxNTPA2EkXIEeBXmXAPDBUaleC7XdqgUACyuNRYYYEpJ0So+o+2W
	 uMF7AGLBk7BQSf3C2ABtE/LQ7RT/YN0H/lrW+GZ1VwsliLmey9Dd3dkfyCVh2zEjpkmAt
	 Kaiz/z9/rJE5NlFU4RXGv9ivIKpyOVdy2c92HuDDuptvhUTfI4RGRwSnhqwFM2L4dcCH0
	 1NcckB4sPp07N+YBatJNn1QMl3QhQ6ExAGEVacTXj31IextL0kpDIsDDs824Efy0pcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugkTtKa9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93435606A330
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93435606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugkTtKa9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so384977f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808212; x=1797413012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=ugkTtKa9iG4n8Qk2l6GUndcWB1ZVJFHlIHS8wJ6EPxE9JaY/n7hT5xryuBD/ZqGYrl
         pBKsfJlOBohFMgO43ESnRmU8ejwvygb4NDhdsRNWXDmFQrOYl0Jrr/PyzUd0E++NSs3N
         o+nYThJA7dw27swiImX1bvUw5yd4u375iW/slj4NAanpR0jCibU8lMwPvQJvuwOgu8cJ
         p3Ltm0K3CXoQheRBTNB84OuSJVMPdyaRD4hjZfSorsWPgdTfEyVDEjRS0b3kmfiQXYRI
         AhGNBld1iLrwZIOPWNomQpoC4qqjdy90pV3nX7/M2voadxLwPymnKK8pX/mdXNTxc0iO
         LESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808212; x=1797413012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=Gwi7SchPspwxfc/je+X4VLVWXdLU7lEnuXr1znxeSxd0zePZ4gEC+JvbJ9OBA7KBXF
         d7wE7g/lr1AnY0m4gGzeolYgJctFV0QEZ59YiEMn11vYxIsyYLYZEK3s4D5oas/ddNNI
         32DzEFkJZXRbvQaZjdOoXehlS8qYI8Qv4psez5Ryzga6M+qNqek8mQPh3swPEYy4Vp3X
         B98LOziMyAM/BO02DwPz5CVWGGToix7QnK2CZqKEtE6nLYYrUKoN72TTjSnRD9DSSlrD
         l7hwqZEoHnJFemVU1Wa8fBz6Tb0xi+UOFpOkJiScd90Ra74h2WT3TxeOIDkBHmUU+KzM
         hvvg==
X-Forwarded-Encrypted: i=1; AL+hErH/zugU180btdr5Hh3NgHiiLFQYsZjMmy+tSUBxHoy/RhbdEMXnhawPD5Zjgw+4XuCcvCg29kRxXE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcdMUePOyu6VTrCiQeTsiz1/VMB0+I4YB08SE0wVctX31z2NyU
	sqkosXwlpFvOYK0GO4pJGM3eTclIeqCUVxbLwRQgNyvSReTCszPPfsXn
X-Gm-Gg: AZFdTZdosHLhSLI7JU3+IeUGJUqbM31Q72HxtFIzxrf3M0EOuPSX/9s6Jbd+wRa7MGL
	Ta88a8EIcog8+gpJmPhZuoQcayXNBwe73/yuuSIq/rK4DHRmETOdlGREaxHw/TTWTZdOnY7Iph3
	cwJ8UawOtgkvzcT6+qdH1izV1s3xGpIp11nqY8ZkMyYE5vQO68C2VNT60uuTI0rDcVQ60pJypMh
	CTgqv3QEFNrXWvIY85hNfN6brFIN6QewKqcLcshJ4oPi+et/gU/XY797ca+p3rgHc4UpyVElH77
	3p25TxFqUp9rk6YWl0FARxNNBSjJ5S6mx//EFQo/Lmk3J1Fj8UjIdfvQ6wd8EKsckQik1H/jZwp
	cYxNoQIhF0HusgNKk0VLagp3JakkNUEz9iCB5t7ZY1WBirwhnGrXIkH1A0TuRgj7l2sRMbDD+uQ
	4YQMQhuouwcrwQupHH92AkYirxO5hKeFTOD0bukujklO497ZRUAURoMW8RSf6utcbt3Pv6O0F6L
	xmATZXxC+Ok3oRDx9uHJWJXpD8kner+YVhYoyZOdAwrTUfIiUurroLW/405adPRZsUmZMJq543Y
	38Jbd0RBsWul4FwZjagF06aH8bxtCf5rWDteInfRvr4iRNlVNYmIvOc=
X-Received: by 2002:a05:6000:1b0f:b0:4dd:8439:cfad with SMTP id ffacd0b85a97d-4e04aa1696bmr2588288f8f.47.1796808211632;
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4732081f8f.21.2026.12.09.01.23.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Message-ID: <b403e219-7f88-4381-85c2-23fe476cc281@gmail.com>
Date: Wed, 9 Dec 2026 10:23:27 +0100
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
Subject: Re: [PATCH v3 13/33] hugetlbfs: fix integer overflow when punching
 holes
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_punch_hole() rounds up the offset to find the first full huge
> page in the hole, and zeroes the partial huge page before it, starting at
> the offset.
> 
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
> 
> Consequently, we will zero from the start of that huge page, not from the
> offset.
> 
> Reproduced by allocating that huge page with fallocate(), placing data in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
> 
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
> 
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
