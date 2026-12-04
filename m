Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383277;
	b=bo/Y/pQKHQs27iN4fBcQ3AsJBPHlVOlf0m/NLvX0Tl1kVpmD/7V/SERJEp6FE08RFYly
	 ej6Zf4BG4sjJcjdMd79e7D8FrRQ2ZnvnMuhnLYTW1dSyItGZoicA2xxo9XSoqaQkhJW5w
	 09bIcWoail/eQIb42HizFTc+LcF4qkM8cfWZgSby9icrastVK4pUuTbhLkiwejJfZY58K
	 zdfdwFS2jcLcA2rN1wJsXnzoDhwM/yRXCaSp8j02bunI+3yunKZSOs3/6JTraFqrXoAXC
	 PZ+MfuJVO866YBBsvyMCDc1vTBZjZmt3K/yqn0BY4VeNVQVdu0f6MvrUFEYpyAgKqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
	b=BCSE8l6n02YB9AuGNMPj1GINm/IvTSXCYLaIAdBOuuVJ7fcqi6jBHM0JmL2EHMH5A5+Y
	 pDanZ+7mue74WaOgTs69BxmZ3eLLjKEtIMMGxomWC/Fft9pojHpnJEUos7qlr2Cp0Ccqy
	 AjvbMwu3IkNE+4SeD/4rPHozJLuA92dn3NLIvFaROkXacq6IGf9umGLAonmqEDPIi4dr0
	 ElFzOLseTKF2J8o/LmktJj1ewH6+CpnEt5v65lJZ2tJA4TRdqpP+EG56zEEDiLfB6BlYL
	 fF0J5LlLXSRaahipty41/99/fOxGq9JQUbh/GhE7D1UHeC8y1V3+HA9hQATpZNsM99A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tI+/4LzE";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2BE606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2BE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI+/4LzE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so3699055e9.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383276; x=1796988076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
        b=tI+/4LzEcxMExcpQm2cYaUc0HpiZIvYhIKTc0ceMXfl10HiHBIhpxAznsor+upprxf
         THyRAOd8H2+ew2nj15fjeLSa1UYmmMlG9G+Iw9GWSMp1xXKNypqh/w/n9ySkSd2UfQe4
         AVYYj1b22X+6CN/yXSWbIq0c6MAR71yhz4MwVwWcnQCCv2h9PheyW6It32eiM0qxI8oz
         c8Uj5teDJZFD1mPVqmrHJpJ7wirav+8U7JfXM2eO94Ca8Ii3kXy3uHaFYFQ3GKHp9+R7
         TzrVkSBqRg86vuI/gahaAgYhV1oTsHiAEmaio9MFC3KSVfNYPQy/XtBWZVbeaR9GJIMD
         ZZYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383276; x=1796988076;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fglGtPlPornySKUmWKmYMke/+iF+4QKkQJ+kPOzmGQU=;
        b=O0n8bfgLKlAmIe+WojwqJ8L2SzGcQB6nvwBeUrjpox0wGSVo6918jTE4ApeLmRPMFr
         Abm4arUe2flC81c76LnRwL33KNpjH+jHVivtgxv53liDFdBIkA4M+V20a1B4r7mHc6N3
         LcpJMmhuUcZN3/760JtXpe9V6ZpIyZpBxt6Qss7ss3wjkn96jyjepCvgFKM9Zfw0+AoM
         l0o/0IzGV2F+/c7K+/JNM7XCLo5kHDJnOoyyJHbLMUB/pO8Ys+wrduYcsbcyheR3aZVj
         aKZ2pxoMuuix5tvu8IbaP9mmeSsE/QqjluspVlIjbWNoyTQvN6pxS0QHMQk3DJIzNH6X
         qD+g==
X-Forwarded-Encrypted: i=1; AL+hErGTFKMhTC7Zsv3jikBtXR3IlR+l8IVrQ82DWxMrjLNNwCG0I/24fF+aKutBDEOgtS9GW+WFB9JS354=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C9RcIYue2Mdg/1eTIHGJHdtJPPVOVAmkrORq3SCLs+16NIbHZ
	4Qq630WFeZ/DWt2LDBfGYcOkjX6cTiliA3OPCngZWglZvhIywbl0dR1c
X-Gm-Gg: AZFdTZdz2b2jY0YH6nDCCZGk95goHoKxhYr4In8QJodffH3WCMku70LuzacCnDvTpVu
	y3lh0Ile/LBsl+6VfHazI2yvH3o7/opx1eYsAHLu7XSmZEHlzWO3TfDGXVb3gOAEBu8bVU/iCBU
	/4ATDOnwjewigdotBdQ/teTNEhwHkRK2F2kky0vaD911O+jbsPx2fBQczZr3ikwGdZaCWyDWu79
	5MDOBuhXZ45A4KER0c4HtMSn+PzH3WoFG546sA5kpQknV5OOicCVL8vy72U1kSe8ZRHUCxGz3Ux
	NSgLbxpL1A3EnY3PRH2lYlYIa00PLaoX103htrvwSt36j9uKLbufW2iPPyOG5iSqpHGPhZ7lEKx
	5h6LaDQ8uQrFjW8Zzbrwn54J446c7dMhnRRDyFs3owr9M9gZ4wXN9kMNYchU+KS7fkLl3p+ewaO
	bzLMFaQ9tYHDsFpmODVewCq0p5cXKOp/shhSUuNSC2NVNsfNtr+yiXjSISN0VbUqKg5o4bykQB/
	vuFtEJE2kKd/q7AdwsLQelwYiPJf8BM/98b9PcRuN49uNS32oOZc67yjvsKxoZ4vwRzR80SFdRl
	D559PQVNJB5upWobs//0C4wZcfc/hupVg9NSfHtLb8QBWzwyi8mSMbrA20W0YU/3Oc6kaLvh0t4
	T
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr30219875e9.28.1796383275509;
        Fri, 04 Dec 2026 03:21:15 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm150432515e9.10.2026.12.04.03.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:21:15 -0800 (PST)
Message-ID: <7c01cbd8-2ed1-4445-9ac0-6bffc19acaf6@gmail.com>
Date: Fri, 4 Dec 2026 12:21:11 +0100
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
Subject: Re: [PATCH v2 22/35] mm/hugetlb: serialize private faults with
 truncation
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
 <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a MAP_PRIVATE hugetlb mapping at an index
> without a page cache folio, hugetlb_no_page() checks that the index is
> not beyond EOF, allocates a new anonymous folio and maps it. Truncation
> first updates i_size under the invalidate lock, and then unmaps the
> truncated range from all VMAs.
> 
> For page cache folios, we recently started rechecking EOF under
> filemap_invalidate_lock_shared() to handle exactly that.
> 
> However, nothing serializes the allocation of anonymous folios with
> truncation: if truncation unmaps the range after we checked EOF, but
> before we mapped the new folio, the folio stays mapped beyond EOF.
> 
> Consequently, accessing the truncated range does not raise SIGBUS, and
> the process keeps the folio mapped until it unmaps it.
> 
> Reproduced by artificially delaying hugetlb_no_page() before allocating
> the folio, while another thread truncates the file: the page beyond EOF
> stays mapped.
> 
> Let's fix it by also rechecking EOF under the invalidate lock for
> anonymous folios, and holding it until we mapped the folio, such that
> truncation will unmap it.
> 
> Like faults in shared mappings, faults in private mappings now briefly take
> the invalidate lock in read mode, and might have to wait for a concurrent
> truncation. Which seems to be the right thing to do.
> 
> This has low urgency, as it requires racing a page fault in a private
> mapping with truncation. No need to CC stable.
> 
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
