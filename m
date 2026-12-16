Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438351;
	b=0hrWQRrRE1GPoqjvpQGpo7E8pzfKqSED2ATeJ7FksTh8NfRZhlSbid4LbQhcGpfKWYXt
	 AdV9XGoXHKmr/5hXCxLs0eluyxAGmdXTz15feY0dna8NyBW9rieKLg8W7xV9tAOVWI28A
	 ZOi6QaYpDm5Rvlp+4S/DWl5nMsC2R/JG0S5dSu0aEPlNeO2yV0Vpj8BMpzEwxVJEaLNnn
	 SqR4yENIH9aLBVnXRacfBhx4FLX8Gsrat4a4bjhKPa4rBC0Qsj1Itd7x+DzrO+OjCOif6
	 HBvsTE6CwXp40kjFg6FpmIRkF/6QpCDa558PZRBqO208Ei1ImJturG7ic7OrPOAl1OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K7Ik50uVGpC+zcwo7ypRCQBLr7vqdtvCk1HPdh3rdTA=;
	b=cxql/9iB6JebHgNccANk9HyYggeduYUs5rESUMbf1WrtvafbkudNy7OxNKoCbv2Mq+VA
	 8/z/uhw3t5ik2PsVkNQLL52weq8a5mu8b1S2Xo2GunxdIoZ0l9DsW+8ZuFDxZQbnud+DJ
	 sBX6ht9Nz7PVIenw0ZTvKo37bPM+urRyM6D6b1Oje225EzEA38Ozc1QKqBQNvytv5p0FA
	 ShHqJhL/7lcxXROzm3KKsFMg6mwiW2KcRE9zrz96QtcAJjlcWutGvvWUCQULAqsAnrwd+
	 xu7hSz8b8mkb+lzesy742aaE8N4xV6jgRoEuUQl/0OX4lO48xFFvbB5qv1/dU8J+DNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYZRbnIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA16E606A333
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 16:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYZRbnIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81EFE1F01562;
	Wed, 16 Dec 2026 16:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438351;
	bh=K7Ik50uVGpC+zcwo7ypRCQBLr7vqdtvCk1HPdh3rdTA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kYZRbnIAaDRnBEkDH8AwvdVU1MyXSof2dvy3vY0wjhpcWthLfZ7CSPt9prLekcxZr
	 L9IQPuwhcqh92aJxHq/tGKBtPrFyeJMvN0l6frJ4/hemJuJQnxHaA8kxUM4E4fFRNL
	 YyDLc7Uz5f1xVJYrUobvlDYKiMATqG/EAIUCVM4aDgI26qqrCGi1/OjPMcGo8qZNxw
	 vGr2oaGvbmWJ8czotZEn5PLNl0ult5bt2RwcVtQ+dHhorH7ykJiBCrTsWZxCLHm1Pw
	 MahCayuCp73V5Izu7TBQu+/jeU6pRJgfLS2E419tcYjQGQm9dWBDHC3q12cL8wqfby
	 O1uX/nCHcsfkA==
Date: Wed, 16 Dec 2026 16:25:42 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Alistair Popple <apopple@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
Message-ID: <ayK61Dv2ranPSx2A@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
 <179737044096.1830275.8311621630636361233.b4-reply@b4>
 <ayHG_6L-wsbC3LEi@nvdebian.thelocal>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayHG_6L-wsbC3LEi@nvdebian.thelocal>

On Wed, Dec 16, 2026 at 10:08:32AM +1100, Alistair Popple wrote:
> On 2026-12-16 at 08:34 +1100, "Gregory Price (Meta)" <gourry@gourry.net> wrote...
> > On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> > > From: Chris Mason <mason@kernel.org>
> > >
> > > mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> > > for both mlock() and munlock(), but mlock_vma_folio() only checks
> > > VMA_LOCKED_BIT.
> > >
> > > So when a folio in an mlocked VMA is migrated to device memory,
> > > remove_migration_pte() mlocks the device folio via rmap and nothing ever
> > > munlocks it, leaving NR_MLOCK too high.
> > >
> > > Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> > >
> > > Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> > > Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> > > Signed-off-by: Chris Mason <mason@kernel.org>
> > > [ ljs: drop documentation change, trim commit message ]
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  mm/internal.h | 3 ++-
> > >  1 file changed, 2 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/mm/internal.h b/mm/internal.h
> > > index 7f360bb2b6ab..823b35ab638c 100644
> > > --- a/mm/internal.h
> > > +++ b/mm/internal.h
> > > @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
> > >  static inline void mlock_vma_folio(struct folio *folio,
> > >  				struct vm_area_struct *vma)
> > >  {
> > > -	if (vma_test(vma, VMA_LOCKED_BIT))
> > > +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> > > +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
> > >  		mlock_folio(folio);
>
> Makes sense to me:
>
> Reviewed-by: Alistair Popple <apopple@nvidia.com>

Thanks!

>
> > >  }
> > >
> >
> > clanker test said we need a matching check in munlock_vma_folio because
> > of this nonsnese:
> >
> > When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
> > a VLOCKED VMA:
> >   zap_nonpresent_ptes()
> >     folio_remove_rmap_pte()
> >       munlock_vma_folio()
> >         munlock_folio()
> >           folio_get() -- +1
> >           queues it into current CPUs per-CPU mlock_fbatch
> >
> > Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
> > than 0, and free_zone_device_folio() never runs. pgmap stays pinned.
> >
> > seems like we just need matching check in munlock_vma_folio?
>
> Agreed.

Yup, also agreed :) doing this in v2.

>
> > it generate a reproducer for this so it's legit.
>
> I read through this code and it looks legit to me although the impact is worse
> than merely pinning the pgmap. It's a memory leak that means eventually all the
> device memory could end up allocated and unfreeable.
>

Hmm really? Claude says the batch drain frees it in folios_put_refs(). So could
just be a long time, rather than permanent.

I'm not arguing though, I fix this in v2 by making it symmetric :P

--
Cheers, Lorenzo
