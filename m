Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384124;
	b=kaEmWfSOwofnsQVpYQ12xjMqAhP6o/SDFvJ+U+QU6unDHBgIxjJqlw33Dbg9V4xqaurm
	 CdMMxaQd5xCLorsUq7xB54APYiyEMw9Zy4bI4uRsvPwoQSWo6D+UcjAP+5XDdVD5vGn7Q
	 Ei3JJHOnk11eyOmcx6i1494BbzWsqTAZmLHThuatb7a8xul2+NdYaAjQkwdZ+tHwLyISS
	 +DrNbKzEiyZH08X9a0GcRiWWy78bfrDKJVUOaeCE+sYFIndBaBrHBmby8RSG0hS3HUhPE
	 yyfGhKm1syk4JV8J/Ked4VBLGyM89nIJYoMy5h22oVb3AoDaqHRsiM2YzXY2p1QAiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
	b=NK6DXtSoFkCZiW+Ba3xh9Wlf9ZBGcfj+ZK4txf8HW3uC64YetRguvkRY4WNfodxbGcwM
	 N5l+WatRC/BWYDOBBJ2XQSibjwDo2bgWMCeM1kpPyWHovSQcTyFLBc6YbSl9zllaslK2A
	 hiRPp3ixCYHLLnZLosEB5nKj6qUAW21GJHwXMPIuV4TO8N8OiXUFc977McdmcaVVStA6z
	 43kWSKVN7lhscEVdcATiweWeSpGeLmgE4phTBi64DJ+QCZ7EhYBw5xX49PuCTfRYQp/19
	 eiuQ+hRAY8r70JVgtT+eE1VWHOcleZ2ZEg0hoqdpBwJh6iFZgJVGwqvlVG2sYpymu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSrPiKZJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3532E606A335
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3532E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSrPiKZJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so672570f8f.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384122; x=1796988922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=MSrPiKZJdoaTXMkTKk9StM8LdEckZm6znXnSUKKiGJXic4Ut3XzPlWnw04N3uIIRNV
         6NGchELBbKAuQlscFHovOUqBP3QTKS8VmBfgKhP0jvIGhZOasp7v+mOvbb5yYJ9bfg4W
         qAc4p/cTpKAFhAeLc5UtId5NJhmA6FtYZSChr57C/MlwgDZICqqPEcuTcEPPYpE2PZWu
         rYyijxZfvoi3a5rBXVM99m7F2wDLF6DM4vUhWkxcEkgRMyXZ94xwY9EEVJrO6o81YhlN
         EyPFqWF5n+weMokJ9CRvosyIgSDjEsfFg7u1Cxawo+3NenL1JYgJuvtL+MMNml6A7Ki8
         9ZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384123; x=1796988923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfjQGwW9bCELn0V0eRImnvaxaltl77IQaHf0PSsrNcU=;
        b=aJ6D3c9EEsUMx3SNLepfVyOtDGbq3WaFi0kyVTKej5AAZE/TSqxauoHn9G17QoPIQG
         Telf7lr0c5x6ZxFp8bsXdbCe4I05xIvrfJJ/8ib/WHHfV60AMRDf7DS/L2hoFDg+sorg
         eWB4+dW4+nnhLcCsejogNHcJ9UZYNaQYJBIqQP+ceWIzGY7Jwefp4iUJpbXhxUNYU7Sl
         XwNaD7Ctuve8DDdSgxM4hsbiw+0ey6pvY2yfvgDzeFpAUBk1s4aCTmM7HwIQI5eZlqH1
         4FBrg6jVpiODfLALpfxZJP4/eXu/NqkeQkYDW1Z81YxtpIHjKUb/iNNAv2h8TSWPb48r
         xQfA==
X-Forwarded-Encrypted: i=1; AL+hErGnPLeMpV7+orTmW92l/UFE3KcOD14uwN7uAJpp0Vit/f8PWTZbwlKszGwg0mWzQvrlf19hFyLJ8Ow=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LDfHKFcaZv4Y3oX6p9wN3L4G9wphk92KGEw6ovxpp3xs6f2k0
	1JRI41CS/tqvhuAyeDknEOJV1IhopyNEGESahOkZr0UFN8NKwKPKo8Na
X-Gm-Gg: AZFdTZdG4DCAg8hTTadgyCNjzp12OLMTWxROYtTEW7rR+TUSky3kFt4w5CVQvsFWP2e
	i1aBQnpkva3b5vuMRIMpYMfLWFviT5VMwrsbzYMxcEJ2svjyb2vUmq4I2+R/Ja0w3CXsFFS9bG4
	5j5Xy2mRmjDD06V0Og0TUQULl7xAtygGPqnbqQYvHesQFSb+zFVkTfl4uF12JQo9fFtZbYz9jc1
	B15cJhmtqGkdFHJhNgI4CUQffAu/v/NPaOBwjTN3ALblMqqhszbdq52Ny+65sufhN3BsXhZKgDM
	+D/XnuQrAz/2KDXc2A/i+E6x5VwIEJ/VWYu4Dcs9CX5TKUVAgXtcP7CYzBlRkpyMZ0GiXnIcB8s
	HD2vigFZi7uazj99ZyodHV7yrKB32RblL/sdzuqRADWVWj9WQJT+oyCkXBVgDFA3/98hLs7QRYw
	rrUw38ZPPwwKObN9iQszlNwpnVN53WvcR9WnO88+wBm/SnSAJq4fv4Yp6cdUQZXR247GNc0Q8z1
	8hywft23hgBf+bw7Uo6mVTaozmMm6xKi2MabWcEZGJdQGxEsrTKCjUMFxSCweiVzkZEkydQ/atc
	KUNjLUgONOc3gHfPu3fa5XbJC4mollRkXIDxX+YrdqaQQnE2ZIxfKMk=
X-Received: by 2002:a05:6000:290a:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4d37dc90c3bmr450812f8f.42.1796384122504;
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm5050149f8f.33.2026.12.04.03.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <24ce3352-f78e-49f5-98c3-cbfba8a0a957@gmail.com>
Date: Fri, 4 Dec 2026 12:35:18 +0100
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
Subject: Re: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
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
 <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_pmd_shared() reads "pt_share_count" from the ptdesc of the page
> table that maps a hugetlb folio, independent of the folio size, to tell
> whether that page table is shared. Only PMD tables have a valid
> "pt_share_count"; for other folio sizes, such as 1 GiB folios on x86
> that are mapped by a PUD table, we read whatever another user of the
> union left behind.
> 
> As a result, such folios might be reported as shared in smaps and as not
> exclusively mapped in pagemap, and mbind(MPOL_MF_MOVE) and
> migrate_pages() might skip them.
> 
> Let's fix it by adding hugetlb_folio_maybe_mapped_shared(), which
> combines folio_maybe_mapped_shared(), documented to not care about page
> table sharing, with a check for PMD table sharing only for PMD-sized
> folios, and using it in the affected callers.
> 
> This has low urgency.
> 
> Fixes: ca1a47cd3f5f ("mm/hugetlb: fix hugetlb_pmd_shared()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
