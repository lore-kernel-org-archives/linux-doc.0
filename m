Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054168;
	b=ylGpbMtFUAVeB9hZahlft0rFQAdhlqfwwO7lso50XzoW7+k7QXx91qiYdR3JBMeh8u5I
	 rOHv3TetKYpVhJwd9SB9kVLZNXWzEvnuFdiCXbRKV7wAVWQOQDuGm6s22u32Irak8+wV+
	 dCNcS3cLr3UZM5oVmS66WHMS08K8hogycXGX26Ta1Vi0ZE88SgOzOMaBrWC/u/KsyMbPw
	 UtDsEy+kBTzDyndPU1gGGI1P5Wc+T1XTLFySLTrOP4aJfREVRvc9lk5+t/dki25nBGl4o
	 6SECs3k8xFg/wMCo5PdmzeiXCv0MQoqcI1NmSAT+v3ioHj3AQwJO5DpDhG4fUzobT7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
	b=eZvRCxsIyw7l8pc3P9M725BQQCTr7VbV1boUkVE8vh37lwX7KaniIpqZWTPP/wcsPL6H
	 HKzRZJYg3RbBTqBr6quTgnh75OqGBQMGBPdZ1h9xu0U9fjM6uNE3dbMSEoR95U1KttuxZ
	 Eg++LYYdvhzmulYNzFAZ+vqaQgUtYd+ulxn0/RKm8/V1fE1B3mWtMZ81imeg9xd7xlRcn
	 0KK6kOpip9ULla4dcatECXtn46v72bTzWz0nL9JkQarwLgR4u7X5OSgg220S2ESq9mnze
	 kssfbzy3gYQdWPcZ8OD+f1sR42rBAkF5SkYGkzeWm9D6SIiaGYLRJnNBDXs2xyWpZuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRtd+hqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960D3606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 15:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRtd+hqO
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5188e4980fso849282166b.2
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 07:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054166; cv=none;
        d=google.com; s=arc-20260327;
        b=CtDjnUz0eQ4ciPeKbihHhRE6tqyUICdC3mvlh/mVMRus/C0yDXQbaK8S3rLrYMT3iN
         Uz2UP++smKWK6RPigi/qQMzVrG6jXi+UCutZxgP+pcF7ybAXKsXOfPQklQqq6hhYa/lO
         5JawS8VsPGHIbSDuU6rdtZ7FxBdyCliClAHM1v1eKhU6NqPLJmj3HEfqkWB6hQh6u1n6
         EtmkhtbLGlHvZZxkap4uuJT2FzptQij/lG7qI6xhHToN9utRL2e4w2BBaQBXhmBrQGQu
         AD5rLb68Snnb48mYPOh6XuLTmrrc2XeQAyjhdPEwDxt1Mvbmh7N7nOqSZfAC0PS4V+Xb
         m27A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        fh=fJQc6PWX4UL5KAKLhvQD9bYbsbb271GIKQm9PoNNBuI=;
        b=HHJGKLQ+Ru3KPuTQpTy7yNPQ6pQiRx9LOH4zNQJKTE7cnMyLUFQPI8q5PLkwapQR0y
         ptLUlO5iXHL09nPDnmZb3WZT+uLKVjUYydbWL7viTsRc2BS/UUKz7YLifZ25sPe8XiVc
         R6C0kJj2ddZ7u9pGAWtfpsD1E/e4UfDRT+z2LxBsm3+GCvTtjpe9JsgHdWwq1Ihjv/b7
         ARV47bBhbOlvTASz84yLPegoMfl4bfUJhQVWGesbn9XYLkllGiiMMoy/EFgEEwyVlf1N
         4mbsEyslE2DzmkpWCqsE5eJKvN6JBtAJ6Vai4+mrqA/j8GMj3TXCuSy1u1UgVMSRbKo8
         qyzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054166; x=1796658966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=oRtd+hqO4GDwLInCqeMlBaUpLS20nyJ7aRhJcr/iAJM6vZ3rJm54GHs4y0J+N7WPOJ
         5DLqNI+CEEgzrYUR2arA4MFbM8MlfayXgWfQn/UfU09fAX2G5Mz2GGoiI5gnNmhQ5ZvD
         R189iVzv6G0aFYZ3df5fjfkLcNPH/Z5TujBBA5pj1X2aoKAoU5W5kwLn5iwBwvWTboeS
         hZo0dliUtYAIJyXss3HWygrdn1FgcCpWMXkW1gDlZZMUQlfDSBlcfKNivvx+8mLrId57
         wuCSsJch4Zre7hmLEzfENXoggwip+JcXYa4pETndHvux+gotY2XrUV4t+0pOgunGOAdv
         L6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054166; x=1796658966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=y5jcWim8AvHDceZH+9NRgJa25LiCzU73dYhkpkHSCfIUQ6+FEp+gXEWDBhBQW7KObP
         NuzBfwsv2hITRAar+PDlfmNlznIcA5MFnpd4l8AUc+xS5ffexYStRq7Img9JvHOCrVsJ
         Pnc2AS/sPMdtMpY5/DqDzNoFajZzRK5YiDia7XzQVVC4sE5ts1dhy59VoxP4eTMebj2/
         ABgl8Ph2kolo7vJ/vpIYi6Yb6h+8eXFeJ49C4ybxwTLdp6ZYFMmMRXxCev0DJYv4F7Qe
         StLioWl5vZHaclQZ1yKA+ejeVy4S68PHovgDju+TIOR9N1K31sO0hYXfqHv1TrJlxSOZ
         VEww==
X-Forwarded-Encrypted: i=1; AL+hErEFW1Tc8isnOixyfLVZRXjokiXt+iS85P1QEAyNlE8z437zKbh89jBlu68R3YdnEiyRAyJpb7CI2mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m2dB4TYSeAhFhVadPlM4bLITDHgXQuoSUyAV8VXn6x9Wr97Ml
	k398Ug4U4V5ZY8TpKTBS/D2acCszvWc/AZfbX2NExQ1afD9EihkyKK0judnSfNiQJ/sqXm8ZE56
	A7iD4mFhTiTM+DXQpUm5AxfP1cR0StMs=
X-Gm-Gg: AZFdTZfppudWlzrMTkCrQnDKEsWXIdYZdHDrDKlPHT6uYj4JXeS5J2stDy5Qb7tw8PX
	KUT/xgdK/B2AuWwkoMb/TKM18JWIisZMao/k23ngZZkl5NauZMk48o+l7GoRM+qF3xLeKutZ8e0
	jdud1ALcavnhHzEC8kAMgRhSj2eOmfPqMjII5AbK/s0EVUqjzd1rK/i96SiJCtThPfWflqE3zGT
	mFFRt4CJR1EL0oJDX637vd3v1vJIObwXgqEk5KgOsxZj7BQcVZVXLkLAGpoyjFaS0vYnCiEXIZN
	VC3fig7obr1UUIjBptJ2ftbzUZF04gDd0TZYYP5xDzJN3/y3/GtNpFIVtbgihpARaDtmmAwxaUM
	mRJNON9N72LeIGAvW9kP2Kipstfw1OxYbglVTiaPR1Dh6j5LldF3Tz1q0/WVGKRgoZKfnDQ==
X-Received: by 2002:a17:907:3e88:b0:c26:1648:a06b with SMTP id
 a640c23a62f3a-c513aae0416mr2780461066b.38.1796054165690; Mon, 30 Nov 2026
 07:56:05 -0800 (PST)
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
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com> <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
In-Reply-To: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 23:55:28 +0800
X-Gm-Features: Aa3M54qnfrSq7id4k2CWR3e5017uD6u2PbtYy1yYz8qOsNUvGAPCN5x0em4a3dw
Message-ID: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion (MGLRU-FG)
To: Vernon Yang <vernon2gm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Tianyi Chen <hi@tychen.cc>, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:43=E2=80=AFPM Vernon Yang <vernon2gm@gmail.com> =
wrote:
>
> On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > [...]
> >
> > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > index 4e85bb520f76..27ba7fa6ddd6 100644
> > --- a/include/linux/mmzone.h
> > +++ b/include/linux/mmzone.h
> > @@ -453,57 +453,103 @@ enum lruvec_flags {
> >  #define MAX_NR_GENS          4U
> >
> >  /*
> > - * Each generation is divided into multiple tiers. A folio accessed N =
times
> > - * through file descriptors is in tier order_base_2(N). A folio in the=
 first
> > - * tier (N=3D0,1) is marked by PG_referenced unless it was faulted in =
through page
> > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is =
marked by
> > - * PG_workingset. A folio in any other tier (1<N<5) between the first =
and last
> > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > + * Each generation is divided into multiple tiers. A folio's reference=
d
> > + * count maps to a tier as shown below (with one extra refs bit):
> >   *
> > - * In contrast to moving across generations which requires the LRU loc=
k, moving
> > - * across tiers only involves atomic operations on folio->flags and th=
erefore
> > - * has a negligible cost in the buffered access path. In the eviction =
path,
> > - * comparisons of refaulted/(evicted+protected) from the first tier an=
d the rest
> > - * infer whether folios accessed multiple times through file descripto=
rs are
> > - * statistically hot and thus worth protecting.
> > + * MGLRU (frequency guidance)
> > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > + *   1      0   |=3D LRU_REFS_REFERENCED: Used at least once. [2]
> > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > + *   2      1<-+|=3D LRU_REFS_WORKINGSET: Classical workingset, access=
ed twice, protected. [4]
> > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted =
pages capped at here. [5]
> > + *   4      2   |
> > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > + *   6      3   |
> > + *   7      3   |=3D LRU_REFS_MAX: Promotion candidate. [6]
> > + * -PROMOTION->-/
> >   *
>
> Excellent design! Unifying the scattered PG_referenced and PG_workingset
> bits. Thank you very much for your hard work.

Thank you for the review and comment!

> >
> > [...]
> >
> > +/**
> > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote=
 it.
> > + * @folio: The folio being accessed.
> > + * @flags: The type of ref: FD access, or mapped access optionally wit=
h
> > + * executable access.
> > + *
> > + * Used by both cache access (flags =3D=3D 0) and page table access (f=
lags =3D=3D
> > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > + * Context: The caller must keep the folio alive by a reference or the=
 page
> > + * table lock of a mapped folio.
> > + */
> > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > +{
> > +     int max_gen;
> > +     int type, refs, old_gen, gen;
> > +     unsigned long new_flags, old_flags, max_seq;
> > +     struct lru_gen_folio *lrugen;
> > +     struct lruvec *lruvec =3D NULL;
> > +
> > +     type =3D folio_is_file_lru(folio);
> > +     old_flags =3D READ_ONCE(*folio_flags(folio, 0));
> > +     do {
> > +             new_flags =3D old_flags;
> > +             old_gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             gen =3D old_gen;
> > +             if (old_gen < 0)
> > +                     goto out;
> > +             /*
> > +              * Lock the lruvec if the folio is on-list. We are alread=
y
> > +              * doing lazy promotion so in theory we don't need this,
> > +              * but for now, concurrent aging would still corrupt the
> > +              * size counters.  This is a temporary limitation and
> > +              * will be lifted very soon, so the lock here is not a
> > +              * performance concern.
> > +              */
> > +             if (!lruvec) {
> > +                     lruvec =3D lruvec_live_lock_irq(folio_lruvec(foli=
o));
> > +                     lrugen =3D &lruvec->lrugen;
> >               }
> > +             max_seq =3D READ_ONCE(lrugen->max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             if (old_gen =3D=3D max_gen)
> > +                     goto out;
> >
> > -             folio_set_lru_refs(folio, 1);
> > -             return false;
> > -     }
> > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF=
_EXEC)
> > +                             gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > +                             gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             } else if (refs > LRU_REFS_MAX) {
> > +                     /* LRU refs counting overflow, bump the gen */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D LRU_REFS_PROTECTED;
> > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > +                        lru_refs_is_workingset(refs)) {
> > +                     /* Defer eviction of just accessed workingset */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             }
> > +out:
> > +             refs =3D min(refs, LRU_REFS_MAX);
> > +             lru_set_refs_flags(&new_flags, refs);
> > +             if (gen !=3D old_gen)
> > +                     lru_set_gen_flags(&new_flags, gen);
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> >
> > -     /* Promote on second access */
> > -     if (folio_lru_refs(folio) > 1) {
> > -             folio_set_workingset(folio);
> > -             folio_set_lru_refs(folio, 0);
> > -     } else {
> > -             folio_mark_accessed(folio);
> > -     }
> > -     return true;
> > +     if (gen !=3D old_gen)
> > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > +     if (lruvec)
> > +             lruvec_unlock_irq(lruvec);
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily pr=
omote it.
> > + * @folio: The folio.
> > + * @lruvec: The lruvec the folio belongs to.
> > + * @vma_flags: The flags of the VMA being walked.
> > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > + * @type: Returns the folio's type: file or anon.
> > + *
> > + * Similar to folio_inc_lru_refs(), but for the page table walker and =
the
> > + * look-around. The LRU size accounting is batched by the caller for
> > + * better performance.
> > + *
> > + * Return: The old generation the folio belongs to if the folio is sti=
ll
> > + * on the LRU and not in the newest generation, or -1 otherwise. -1 me=
ans
> > + * the folio should not be promoted and @new_gen is not set.
> > + */
> > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec =
*lruvec,
> > +                                const vma_flags_t *vma_flags,
> > +                                int *new_gen, int *type)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     int refs, gen, max_gen, ret;
> > +     unsigned long max_seq;
> > +
> > +     do {
> > +             max_seq =3D READ_ONCE(lruvec->lrugen.max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             *type =3D folio_flags_is_file_lru(&old_flags);
> > +             new_flags =3D old_flags;
> > +
> > +             if (gen >=3D 0 && gen !=3D max_gen) {
> > +                     ret =3D gen;
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (lru_refs_is_workingset(refs) || is_exec_file_=
folio(folio, vma_flags))
> > +                             *new_gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > +                             *new_gen =3D (gen + 1) % MAX_NR_GENS;
> > +                     else
> > +                             *new_gen =3D gen;
> > +                     lru_set_gen_flags(&new_flags, *new_gen);
>
> I see that when folio_inc_lru_refs() sets gen, it checks
> `if (gen !=3D old_gen)`, a similar check may be needed here as well.
>
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_PROTECTED));
>
> The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> to check that as well?
>
> But I also looked at the implementation code for
> lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> operations, so I'm wondering whether the check is really necessary?

I tend not to bloat the code too much for too trivial optimizations..,
aging produces new gen, so a next aging is very likely to have to
promote privous folios IMO :-)

>
> > +             } else {
> > +                     ret =3D -1;
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_MAX));
> > +             }
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> > +
> > +     return ret;
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > + * @folio: The folio.
> > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > + *
> > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only u=
sed
> > + * on mapped folios upon the final eviction RMAP walk. Since the folio=
 is
> > + * isolated, folio promotion needs to be done by the caller.
> > + *
> > + * Return: true if the caller should activate the folio, false to put =
it
> > + * back in an older gen and wait for a second chance.
> > + */
> > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma=
_flags_t *vma_flags)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     unsigned int refs;
> > +
> > +     do {
> > +             new_flags =3D old_flags;
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECT=
ED));
>
> When the old refs already be equal to LRU_REFS_PROTECTED, the following
> checks may also be needed.
>
>                 if (new_flags =3D=3D old_flags)
>                         break;

Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
folio in newest gen with max refs frequently, while here we are
evicting cold folios.

>
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));

But I think we really need to have a variant of try_cmpxchg later, to
skip the barrier when the old equals the new, speculatively.

Anyway, really thank you for the careful review!
