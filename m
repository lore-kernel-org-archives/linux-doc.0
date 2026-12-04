Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365998;
	b=dhpHAeYIJeRltJRvGEExtz1N6Q7AnHJCDG2HAL54xuKVe+bTWci2VZO3Qgduzel5w9Rf
	 SGIE22uwSdJuCUBW1MbJybXF5NJhtlQhIkfkGKN7dcZCoCVJdAcGCFoMgUaXfsK25E/Q2
	 WfP+1VdAUk/KMAL6TptYg3Pkf55NA0FiEF4MhUQHZzX2J5KrYhOrYKcCnK5CYp7R9e4i9
	 Ibeh0EB1dFBo42aL12X8RdcucVEXVZE2ayp17MNbBOTLUPQ4zYrcapls3dDJZgLsnd0Tm
	 bHvOD90hjxVrgJJMYuT8IzvcAgwSg5Ifm+d8GT5rwTgtu2GfA0AjeJaSKWwV/o5KJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365998;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Qf8sVPsekorg3dcPfDDAm34p8cXmMEFKeqLxHBb3Trw=;
	b=tw8bB6GJjh4KxtLAgs0LsdWlg1EZFrv+WKcTM5FUs97qIWaFlbAfKAFiXJ9oHWoyNBEn
	 UH4syy/aZNfBM5FXIUcypz0QolHUClcB3GDDQeGta7UdmnCfCrzyvmCwtGuGGUeUEkbyy
	 mIqyhioiUUJfO47vT0sO66OsTzCnBno6AwHEhxpJ31w4r9HjT39P9xkaSsREuEACSx2DO
	 j0aBVakGQx4nMgX3c97Sr1R8fCmSTRC1gZK9Izk+XJH84d4jM5bPR6A2NMN2ix8ih8UK/
	 w4ZHDHNk4I/M7tp+np/AosLnPiRRpjpNIBt6rPNkgtBQGmfzCn2JjtWLBAIWOUAl7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fw2yOfzS;
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DAF606A33C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 06:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DAF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fw2yOfzS
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qf8sVPsekorg3dcPfDDAm34p8cXmMEFKeqLxHBb3Trw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365994; v=1; x=1796970794;
 b=fw2yOfzSno7MtGQGMNiwOmGil0Cl+u0ydB92H+gvJsqMaQD3D4XZvy940k6GrznRKaPuEVoi
 6dmPbS2jlgz2Ns15QBNuViAe14pLYtYMDsCqIbsWgrwU6+eH7frAZtMIZTRWlnV2jziX/l6eC8+
 UpNUA5UK1BTEkSNlP5tNChBs=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 71b091847c13dae9;
	Fri, 04 Dec 2026 06:33:12 +0000
X-Mizu-Trace-ID: 71b091847c13dae9
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once
 PMD tables were shared
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:32:48 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <77794FB4-129D-4080-8E19-40558AA0A9DB@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> Sharing hugetlb PMD tables can leave HugetlbPages in =
/proc/<pid>/status
> too low or too high, or make it underflow: when (un)mapping a folio in =
a
> shared PMD table, we only adjust mm->hugetlb_usage of the MM we =
process,
> not of the other sharers.
>=20
> Accounting this precisely is not worth it for a statistic, so let's =
just
> give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
> MMs to LONG_MIN / 2, and report negative values as 0. Later updates
> cannot realistically make it positive again, as PMD table sharing is
> 64-bit only.
>=20
> Document that HugetlbPages is 0 once a process shared hugetlb PMD page
> tables.
>=20
> This has low urgency, as it only affects a statistic. Let's not CC
> stable.
>=20
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to =
/proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

