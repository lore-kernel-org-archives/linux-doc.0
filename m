Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149736;
	b=z0D+OrsPq8SZVxhE8k56tFY0WnEx4OOTqURXegLwtF3nQ5hwf5gARt2cpdyxUB1G0opM
	 jHEAuzS0779Zvzb+sO7FvRapVeFS1VY8S8TS3Eh8mmThcgtvy7mSszL9MgoN3I1bKOLNw
	 hJg7uelVZBH1Ry9E5ai8w2HkNN2V1SFAIMAxp+U7NXk5d1W7ua6POKPXcuC/2b0dIOb5M
	 o4teddoa49G9tmWGiYq62s98Zv/lfiCqxVoXsTs/NcfP3rjLGcR4fxrsnv3YMKjuta/Qd
	 hBt1tpxW56J2f94o9uP/3c3XM4PEUBLjCoH43+AdQo6O1LbemDkiTm6KbseQRnA/Ejw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
	b=HOpAtCV6es6Ge1fupLp7VV5jHUIrE0jJ5EVIDcUu6gbfg/ozPrLOEbnDlz8KmvvGOK7v
	 Rax9hqCqapImrA7Pgea4yDUZHVxJKTdetVDr8TumJbQnZBVA2FxPEGqXb04bex4dA5RBt
	 j8pweqPmkt4bZsiZB4AJSdLgDEFYFolUjhP5AIk2JpafuiLYt8ulipj/tO5zVx0SUktGK
	 IX8BWapqOYF8GdTUThd48e0fh5ACcHCkZN8I9qgyCCs7MfGRu1fXjlNvJlq1TwwyMq1C+
	 o5AjQkvuWd7pi48PWsbVYjl2HlqyEA6sF00dpsBb1IUU66oVo+zsrx5GAOaeimSJFsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38012606A338
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 18:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38012606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c513a854320so999686766b.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 10:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796149735; cv=none;
        d=google.com; s=arc-20260327;
        b=ptG681tdi7FmW4cF5ZIcteTkRNMnZW93bFDU4ZEDq+0bb7wS1efrzt0GWUKFzMqPVx
         Mlmt++QCfs1HTZ2K83BM7VsWLuhP4ETXdJ/FsgpMR4ATA8+7BEkShZimEpYeSRGZOa3j
         G9bDSBYTF8jArW3m+wjwgnAUFj+RDnAn6N6NR++HzSmu9ms9+8lDNBRN0W2kQO155gOg
         QOTOHSheDpPR7Pq3wpxzFrV7gpqrq9F4E7/TIv3c+ZzA4n9Fr7olhIANshNsbbDkxlnG
         gl+NF3bt8Zjxwcpkb8ttBAqQmololbBn49/zG/XWw77skZy/jxSGl6bGsBHr2vuMkaE3
         hVkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        fh=yB5GX86+vYpJAwjHvBQTKx78fG802uvCoHDXMK7k9aE=;
        b=GANYKQu3wlWnM9Y9XwHqx6YRbEM7hAdFN8ApqKla9pFy/I1tQZM8YJKl1GwBei9esK
         j6hIii7ajwL8XkPok3wjlppd8LzRgdyJrNBfTcSovp4Y6+vA7uVG4mvAvWdWIaX1cG6o
         lOGWI1L01XGCCLDcdzjuCwvLxQkDiAFDV7OtVOA2lX6IJ+nqLdRkiMLIP0Hyp+WIAgXp
         Yl7CpNVsfMm9O2ju17ROZi7KsENh87zHC6+GDf5UndXVlZidBTdoBVmi9El1gkNmlgaq
         tTz4wIoF7grOQTwasNxP4E+RuAGuVvUIYKYwk0yTI3OPHvYzb3/52SbCP7v44yWZciCE
         /0BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149735; x=1796754535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=QBhZF5+RpDYoY6LjFMGBekJlWqVybiMAe3yXxCVBE24l36boIBinrGkCMYEfzHwjeE
         JYtEHjZrXRk6/YPG1K2lPbDmQvAxH8fwD+5aBi4kN9HOQVHkMPdSCJVbAyV2I66gtsS5
         LAPNLQVEM3yP/B+RSZ1Homzz7ZIu0PDGX1MQQUSL1AIBj0iZlrXxX7HHozOkvQmYfvQ+
         LjH8PU5hAcP4qyMVRizKCIBiUK5eK81urNMken1VQ6fPIBJIPhXCeWk8SFEQzyV63ojf
         09OeIlCalcmMIrUkJ8HxIiJ0rgMda6q2g//rPOq3Im8r06OaH159zYKcnhoNGf7sELQi
         LS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149735; x=1796754535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=CqWgjDabqYASRSkWUzpSXpoftJFbBF/XPkaouqoLNVZiZ2KLuh4KLgrwJtImRWBkSf
         jVW3jyUPq8PSGBm86Xvfh2lTfKFOvSbQzREBj39E6RX5OZp9asJNqY89+HlkEwOoE7fY
         C3KFcn2dzZPmJts64cMHKdBD2eqwQ9ladNMPrYi8UrDACJPICcOg4BGGivGiDaZ3gVAk
         wKEcxLogby00EwD7l1cHxO7pLj362G0h9gdBP7AhCzzBDMKmWiEFdXOVIXdpozUtzXyr
         RMADh99iKXWJP7yw79e4u1xFfCvk086cn2waQ3s/t2BZNyDF2X9qovZQuk3M/x7DOnPN
         poLg==
X-Forwarded-Encrypted: i=1; AL+hErH1UuYJT7WNdDMFxvAGzrw8/LZEi5kEMpRNK2c/qEu45DFSJJHA5SX8Z3tVP2iZBC6U6sOMmyWHsrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jDtyWc9/37V9pPX0FV8BcRc2uNSDWwvxkMG/Z7JL3BJAtRThc
	PhSAcMLsvykrZk9NL5qtBseCJ4dw1oEKtWQqgyY/vyw8bwo0UyMptO4kAsryhcbAo75M0NX2KBU
	Hb4EWKmh2PEUOh4C4ZpJ6WaNaTSm3jAA=
X-Gm-Gg: AZFdTZdRoWVeqgm9m/wIUTvls83U8s2SyVdDOk/V8ZZhhNraPeqYsW8J35/uYOTxSWg
	4y3USaQtYlW6a0PVGlF9myI8to1vK65v78ztePJhWlYIlgwu1WJbR0sTFaHqXIInUxWn3SirNRq
	qSAJXLBbNEE9UfuI4vBug+Fs9XoQ/vc5O2nhi2joslXER0GtiJ6A+ewQlX77Hqct78Cnlue9VDc
	rf6+o6fPG2sE0WWEhGkchyK4Jtqbueccl0zuPjnKajDaQrtoJjgCa+LEkBOTMyYW6ZynPx7KWdx
	X25mvzLHXlFgoEdnpVUFcqhddfEC7wBN1JqEc6LZhX2J/0VCpsb9p+xceN4tyISylUGB41U4NeD
	6zngGNIF9u/+JubfNwfYLVP9f9LCFFzEISF6uQ2bg6tP/07U29WF1Ax47A5mWuhs1wZ/kjVg=
X-Received: by 2002:a17:906:1c11:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c513ab38967mr2208813666b.49.1796149734380; Tue, 01 Dec 2026
 10:28:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-14-8ffea39934a6@tencent.com> <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
In-Reply-To: <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 2 Dec 2026 02:28:17 +0800
X-Gm-Features: Aa3M54pTpAoHfuW6dSgL8Rb2cuZFIL4fUwOgcuHVyD-gV1RVIVWRU_bFaAmHdFM
Message-ID: <CAMgjq7AX66wi8YPqrkqaPQ30YwBoULT6RUEBVY5B+vRLHafSEA@mail.gmail.com>
Subject: Re: [PATCH v6 14/18] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:10=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 11/23/26 19:53, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> > ---
> >  mm/madvise.c | 54 ++++++++++++++++++++++++++++++++++++++++------------=
--
> >  1 file changed, 40 insertions(+), 14 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index a36cfe98dd81..7e562e78d52a 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -360,6 +360,42 @@ static inline int madvise_folio_pte_batch(unsigned=
 long addr, unsigned long end,
> >                                    FPB_MERGE_YOUNG_DIRTY);
> >  }
> >
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +     /*
> > +      * VM couldn't reclaim the folio unless we clear PG_young.
> > +      * As a side effect, idle-page tracking loses recent referenced h=
istory.
> > +      */
> > +     folio_test_clear_young(folio);
> > +
> > +     /*
> > +      * For the active/inactive LRU, a folio demoted out of the active
> > +      * list should have PG_workingset so its refault is still account=
ed
> > +      * as a workingset refault, and the referenced bit always needs t=
o
> > +      * be cleared even for inactive folios. For MGLRU, MADV_COLD clea=
rs
> > +      * refs in folio_deactivate(); MADV_PAGEOUT handles refs after is=
olation.
> > +      */
> > +     if (!lru_gen_enabled()) {
> > +             folio_clear_lru_refs(folio);
> > +             if (folio_test_active(folio))
> > +                     folio_set_workingset(folio);
> > +     }
> > +}
>
> These are all not things that madvise.c should have to worry about. Can w=
e have
> some call into folio/reclaim code that will take care of this?

I tried many times on this and found it's increadibly hard to do so
without changing the behavior of CLRU globally, as the whole if
(folio_test_active(folio)) then folio_set_workingset(folio) here is
actually a "workaround" for CLRU, and we have two LRU...

I managed to reduce the code left in madvise here a little bit,
though. I think we can clean this part further, later. It will be part
of the work to better seperate CLRU with MGLRU, or making MGLRU the
default one.
