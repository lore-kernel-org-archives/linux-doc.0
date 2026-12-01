Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158884;
	b=GJnmOzttfz9ZzX/97Ih1Q/HKT5vbWoS5PUck2pWCKSIsRAz7/lnyt6nQgX7IFjY4Z/6l
	 YqN16c0vEo4f9vzCBhLVMSXLPPuza42XKOw4NTqkY5aRHT+HTgFTXmrtrzjCg1HEQhcUK
	 CLgbaLuE7XqBQNuuqx4XxBIURv69zNxCt3glwM09aJfSQOoN5NkF+8jYW7gZJUZn5+Q0H
	 ex9Us8EfA6qYww8f9J3W3eSwy3/OVQ4yHleabaKnx5/eNhQm7pUex+DQZS2Z9cCBTNKFv
	 Lf4qd9ZM57EULWvNUz748bJsVy0zqiPT1EsU9uoMAoC/92mXEioYQm4GqfeIYtflokA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
	b=MMX86ADcwARu2hhuv6gxqDadpLVrkSQOgf9K+gvWqOxw8Cb8nzNyqUDsVTh2I+XlHJFV
	 jurdN1YPBX35mCDc5ejNJL6C0fQ5OcQgL3NHOKACGoTyLz6Ny7Hzc0Jan8vZzRheDBMqd
	 031WXhLkj2MAAHFUuBbhjVlT7fkByqK+0r65kk8pXEIuWQzSlYPeXtQnYqL30cq/uuEm9
	 CnLcZVTCjGH5Q0MsObmPvYHyxxWL1S16H5RyUDBxOGoKc3F/1zvZHLhFIBhPVnjAoElQZ
	 ouPMS+8u/wYpPJNsetjZiqBfJU2t+Il7zJm8PjFL3b6jj6iyzY+I9gqrJR5BskFbSdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2EF606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 21:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so16161cf.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 13:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158883; cv=none;
        d=google.com; s=arc-20260327;
        b=Jqh/cyU8fh/THoL0Zt69WJ+713CP8e70dZNfCjp7IxrUEgw72Qai0utCZ45Gvp7zDn
         vzzKBe3YlJl3KuIL3s1n4WYLvmUBy6trGIc/wHjXX/AvZcabUdHwW0WLi/DBYlh5AbK5
         ZFYGyuezETwNeEBgbaWP7ZQtGoc2I3KndMNqV1rQzi5XRAncnt29HqYaro96sz9OpvKS
         yX43GwWTncMIG7cIVAQUVZT1o4L6VTkLYi1pjdYkWvONap0s+MJTTg3A02QVuy2yTMcU
         G+ZL96OsdXMRYcbhmPTWKpJlg4IpwVD2N8xUCUBDddwuH03a2+ExPcTSoAvDkx12pjdy
         xOuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        fh=QgFl4gXROgUKmkOp4f/ZDAsk+paudCimr9/QEKu+N4A=;
        b=O4k84Hh34HHPwK53/95ph2NmVpy7KjRmH0yfkPYRd0v/ZJ7r4gV/6MKGPvrrSoVvVG
         MRdr1hTHYuSFrCsjCiTOyvftyL/4o+Vcc9hBHqyCb/c9JMU+LOYGNp7FOGG1pARl/wsW
         hfA5JMZLpIm/mB+rBo4vmACqajFYXFfBq0RpWTS5LbjDZcELNACtDk6qQSiBqDmzgcV3
         KhFSNGtMMkBCNKWEYeM+3EhQIiEB5PrTK+/i1nqKK0Y3Orz19O7jlYxwsrSIip8MADbN
         W1ksauIpceklgznMEHTEUtXmE/lIvEtarQtDEobxKG+nKZdpfgH4mzYErJf/eFis46sB
         eohw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796158883; x=1796763683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=a59REJNv2RxTDV2aaUwL9v3oCdaWpXwot0pbQYNsXLtyHKDycfkVn7g/baZIJE4+rF
         KW+N2hRvUKCitMiQQ7uv7dUBKGRzs4HImoAwPSMzBCIlz/6RzLLrIoEGzCRSD87ioxF6
         MnwYIR+vDLaEoaJ6lUsttZBekqSO6dHWAzknXTbSRJoQ7n68Vzzi54aapptVk2NKcxr+
         BNf/0s/VbE8grGfygopWqu9x+nuu/xlvWzoszFxVD3pVe1Uf+z3szN3d5YYKae0JKOH9
         BuwKUdWLckAXPMErbJJCksbC9MoELB7TmCXntEkx0cwzusj/kCTK8GGWMk9BDqT3TC7N
         /b1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158883; x=1796763683;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=M3OCc3dQzSyR6pLpbT1d+lOwrbBdpmlMIo4Cxy/ZOGKTw0UDBr1ozJW4bBvobVH2gz
         X6wFey5X3guQ753d0eTYN/dPBgxzp2KHI1POkpgbNTKCVG40wqXL3joHsCnqH+WGm2f9
         UgTn3zypi2lELxHBmJ4TApWQzjzOm8alUT2Wbh8ORpogRWfFewCpQxl7PXCcZGQNRfa8
         0nMJu3ldv6uDhoWTl4xMR2ILHD7VKhZZvTAzK6KRLJ34GJZMrKKatDBPFaWSPvYFO14B
         HbYRKbddVhfuxA6NnFYODivbem4VkaRqYOXujZ1C3Vp0pwhv0Kc9E9m4OTYZAv9qseTD
         pORQ==
X-Forwarded-Encrypted: i=1; AL+hErHN1vnFDNWvXNcFyC16yEHz2/awozjiBBAPmvLFOS8kyHmq7ho9sOtVnrvcsaaB69bbjyN+nY8Gdw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c2EKHC9EUacR3/SziId25Xl1TULdc2gl2c3aTUx4rcOwVht8G
	GLxjPohu/WsbEBSx0zgc1G2pT67aRaaHd55dEEJ/CmvPmbgmifKFYbijtNhoqdVX3TbpH2Q0E1P
	4armIYbvFtNis04IAgeLPdbAybFlQWFC23ZkaUEwO
X-Gm-Gg: AZFdTZdSgjf4xJ3m50/sDRHDxxFoW5UuEusPqq8hPiz6c3NpG78mZsZ9DuYv+MnGfaI
	RbXHOtQD06Mtd+wQ4loyvkvVpFWWJJi0pxBDk/rr7QY7yvq4ABEBeFJ+VtVB0H38oQq8vS/fyYf
	SbM4HpzJxO4AtaYQGPVaO0ZGcZwcrmzbX4Iggn7MWztUfndJOyuxKGPeq5eDOXma4IetddSuYWm
	edwM5nIbVQ4PPvkTSypJZLVnNF5ibgh2W9CEBUVjmPCbgo1tgSihsKJ7lh8mfO1BwtmMNKRgfO1
	L5yWeuX+2Tz5wbRV6lMIm6UyvAEdF6KPCgee+sgnRw2+U2nPxSp0K0YHCBTYB6EaoNAa2TAumnp
	ngRESHT8r5dxG4F5fFOMnfGDD7d+eD3auJ4HWfr6L/Sg6uLnfVV9S0o4u6mZyyPMIzs3bOnP6Gk
	58lFhEHGR/dL+66QLvrptvT4nyKxc=
X-Received: by 2002:a05:622a:5817:b0:536:78de:775f with SMTP id
 d75a77b69052e-55d8909c85amr187818431cf.15.1796158882574; Tue, 01 Dec 2026
 13:01:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com> <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
In-Reply-To: <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 13:01:10 -0800
X-Gm-Features: Aa3M54on20LBUA81GLfFAyF9UQtZ3WhWp1ra5T7_a-TScDQkSeyAoWxXBMvMEWg
Message-ID: <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> Hi,
>
> thanks for the review!
>
> >
> > Right, it does not block on contention, it is designed to be used in a
> > fastpath with a fallback that would block.
>
> Right ... which is similar to what the hugetlb scenario wants. trylock, i=
f it
> fails give up.
>
> Just like giving up when trylocking the mmap lock fails.
>
> >
> >>
> >> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock witho=
ut an
> >> mmap lock already held. For now I'd like to maintain it as that.
> >
> > Completely agree.
> > This patch does not introduce a new trylock functionality. It just
> > exposes an internal function, namely vma_start_read() to the outside
> > world.
>
> I disagree. It exposes a reasonable function for a reasonable use case: t=
ry
> grabbing the VMA lock while it is guaranteed to not go away (munmap etc
> impossible). Just like trylocking the mmap lock.

Ok, you have a point. However, the way it's implemented here isn't
what I would call robust.

>
> BUT I agree that making this available to other users that might just abu=
se it
> is not good, and the use case is likely not important enough to optimize =
for
> this at this point.
>
> I'm sure we'll hear about this again if it affects real workloads and I'l=
l let
> all of you figure out a better solution then :P

Perhaps knowing how the VMA is guaranteed to remain alive in a
specific case would reveal a better API.

>
> Thanks!
>
> --
> Cheers,
>
> David
