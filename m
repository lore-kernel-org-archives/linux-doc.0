Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267240;
	b=T4KpFGBEhC820bw3Wb93ZZHbZrnTxsN8TdI2+xxyd/G0pAtiByfbUdFspcX383PuU7nt
	 i3sIy33MrPGZHSlGHiPFfwwPkkO+qNRb9btHGSQG3xwkMOr/K90L9MTnacHpX2fIJUCdS
	 garjeVPCxEM5OboD4BKFWwNt4Tq1NqaUDIu2iM8iGd9kcYYvn6FGiTmFlFhyzkXTKuXhC
	 DpR00JwRsaQuwLN70oMmVhMx5kxiVftQspQLqPJQYvE2inVMkpTxX0z+wrxYrpIF7nbuF
	 ddzRG+OiVFyP7xSq59vyp8IdwlOANQad5rsST1xexPdcE+0HDq34IROa5ctMOXr+SNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267240;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KTF7aIrgS8fe36JgTaI4F40zX07VT1L6zqTSX/SyMjI=;
	b=PEqgIMFZ+0wqYXsqwXCbm9iA2WccGAbg7ez3N2u5acpUAKEq7P7owKlZd3AugmH3pNva
	 Zzm8eeI5hCUGRbAeKBdn/nT2NFWYGxu90Q//8y1Cag2pDVcSIvaqm/69neZY/TGJZrQ1d
	 ns1ml5koz3KC5MtFG2x48Ek0OQ6YWsOFUgYGzyOyXA1bMbOH1fRHFxOheCSIHMcMvnzU0
	 wcl0YR+cCcpqzZ+gK+TQa19PurXDFqQOxDFRh/EWhn/g0WV5I4fZA+Jq0QZfd41PV7FdL
	 TFK2pabVCaFImmJ26sLT9teUBWu99Pem0dcZw09zjL8G3m+3xYd81rzhDkxmBDOHUWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K20g1MGU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81AB606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 03:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K20g1MGU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 835F11F00896
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 03:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267240;
	bh=KTF7aIrgS8fe36JgTaI4F40zX07VT1L6zqTSX/SyMjI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K20g1MGUuXfK0KooAdhdWTWQHomGMu4il1VX358mFQvClST5JmaDrpTgKMMAZHG6d
	 X/98yq2js/D5tEHt/azv9RJfqC8OLBaCQT2crQZD0OewOVFyFJqRtG50e3lTuRHTa9
	 7UUJ00WnsV9OHk3JQ7B1Wkp872yLMGAm2x8rSHHsfx9AWJWYUlYrpC1Fo9TbPJayty
	 ER+I9afn9Mne4MTukwk8NrtnlpmqEb5zcNm8EWMdfLXTBKM/EwZzEupLFUR8v9mjD0
	 Dj6RsfXw3lzW/uknwsk6DT8ec7zlfxEJm6PvDZGU1D8dAmI35TW7DGqjKnLKj9GfvD
	 gp03Ri/TNJIgw==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495e8ae23aso1118078585a.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 19:07:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFG+3Nv38/pnkQI3yrNDkzWO3HnxOVPkPf/iCrMqwdQqW5carX6w9vWzVeaaCGl9huDvtDZ1gmren0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uWuvMOGtz1rs3di/85/EviHExvkRXAOkRWqX5mBtu7yXdIDaW
	Kcn+OX6/OrB5CRFQ04BX9NDjqPEt/OmlFFxmCmM/DUQhLl+KlLXv52g2b6ACsfBhLZhWyefZ2yn
	nf7EiEPnQ04l0Vr3oo5BnI2PlXb/VlkE=
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-949bab78b0bmr7730836685a.71.1796267239922; Wed, 02 Dec 2026
 19:07:19 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
 <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com> <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
In-Reply-To: <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 11:07:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
X-Gm-Features: Aa3M54rtigg3bi7X0Ud7a8zxKEmy3UYV808MorZONE3tNQMehY1r9KTAv2PBgoI
Message-ID: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:13=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
[...]

> >
> > >
> > >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> > >  1 file changed, 5 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Document=
ation/admin-guide/mm/multigen_lru.rst
> > > index 9cb54b4ff5d9..431013f098de 100644
> > > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > > @@ -122,10 +122,12 @@ the former is the largest and that of the latte=
r is the smallest.
> > >  Users can write the following command to ``lru_gen`` to create a new
> > >  generation ``max_gen_nr+1``:
> > >
> > > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> > >
> > > -``can_swap`` defaults to the swap setting and, if it is set to ``1``=
,
> > > -it forces the scan of anon pages when swap is off, and vice versa.
> > > +``swappiness`` overrides the default value in ``/proc/sys/vm/swappin=
ess``
> > > +and the valid range is [0-200, max]. If it is set to ``0``, the page
> > > +table walk skips anon pages; if it is set to ``max``, it skips file
> > > +pages; otherwise, it scans both, even when swap is off.
> >
> > I'm pretty sure we don't scan anon when swap is off, as
> > can_reclaim_anon_pages() returns false. So please drop the phrase
> > "even when swap is off."
>
> I'll drop the phrase. As far as I can tell, though, the aging command
> doesn't go through lruvec_evictable_size(). When swappiness is given
> explicitly, run_cmd() passes it straight to run_aging() ->
> try_to_inc_max_seq(), and the page table walk only checks
> walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
> checked on this path. My test ran without swap, and with swappiness 1
> the anon pages were still moved to the new generation. The old
> can_swap text ("forces the scan of anon pages when swap is off")
> described the same behavior.


Sorry, I was wrong. I was mixing up the eviction and aging paths.
You're right that the aging path still scans anon VMAs.

However, please avoid saying "scan anon pages", as the aging path
skips VMAs rather than individual folios, whereas the eviction path
operates on a folio-by-folio basis.

> If it is set to ``0``, the page table walk skips anon pages;
> if it is set to ``max``, it skips file pages; otherwise, it
> scans both, even when swap is off.

Please replace "pages" with "VMAs" in the above description. Also,
please mention that shmem VMAs are skipped when swappiness is 0.

static int should_skip_vma(unsigned long start, unsigned long end,
struct mm_walk *args)
{
        ...
        if (vma_is_anonymous(vma))
                return !walk->swappiness;
        ...

        if (shmem_mapping(mapping))
                return !walk->swappiness;

        if (walk->swappiness > MAX_SWAPPINESS)
                return true;

        /* to exclude special mappings like dax, etc. */
        return !mapping->a_ops->read_folio;
}


>
> So the phrase isn't wrong, but it isn't needed either. I'll remove it
> to keep the text simple.

Please keep it. Values from 1 to 200 scan both anon and file VMAs.
With "max", anon VMAs are also scanned unconditionally, right?

Thanks,
Barry
