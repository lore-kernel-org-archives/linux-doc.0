Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269310;
	b=pSDuOqWloryxqMGMK3yHK04Qo5zAhQgqsxReksMrGkPItZUCXquvEU5bW8Veui61FqWD
	 frkQ2B/hp0D7xfbwJSt2TwmgshN6lRCDVjYfH2uvvNb5kK+5V4ZesOoGNpNtbgaMuvPcy
	 i6tn+cgEbHTPmO4WK9ExYCQnEoCdQ1WbeC6Us3yU71/cE2PjEfItFdGT79TsB1mjh4fNL
	 Y29TzT5szff6i8JgTjw9jvQe5VbJLgiLrpuA3DjwF3VqUVtbVJ6gZ9MDBl2mVWe9bHY6U
	 bfJ4A43cnqUSjBVgZX6+iVHoY+JszDYCfnl1kAZHGiG7EVgCy7lgN9eQWYiBEciW7uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
	b=cXImrxYEmmwecvGSltrUeYq3I3j0lx0w8Y1yiju2lqKKBYES15AJOSg9Ph3XmmIXJb8S
	 hLiCrXPafQY1X8K8uRDkruNGYCaMKNqFL1GQv23rsOeAlLGH4OdAz4RGreF/t+h/HuUXg
	 Foq99E9xcVtQBrafPL7gSw8KhFvTQWWiYj/GmpXN9wMhdX8kfYU3kXZ6mlk4S4TGgrPj/
	 RNWb96Hdr+Osj2ibrhz2Agsi37eU88yyrczYGMrKNXbBv9VySGsY343eLRIARJVtRrUuS
	 OdReqzajn5Ym4KjjAkTxEOjsS9VzZDgVec6YloT2Ex9fBX+7lQ/1PpbDuxnWDfdj8Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vpqqr1/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB129606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 03:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB129606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vpqqr1/A
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so11889011fa.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 19:41:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269308; cv=none;
        d=google.com; s=arc-20260327;
        b=D+AaZDE6AFKSksIlZ69DSSFuiwdqaBeWSUf6g3KmJe4DNNzY9FP83HIoEVuoeT7JDu
         rUsE57i2qGpGGqwOwdtMEUR6g7HXGnLNTbCsLl1pxd2dQ3i+vCrb6UNYIo/IMhEervUu
         B3phdaTK8LCvlmd+5jvk3AfZyZ3cOrCoh37Tn3+OvazKeQEJi4FHhHRi5e31XIwcFR2M
         n97Pd08vPnf6pL7TcPjCwC65c1zmjJZxcIXEP41JsFeFdrcngEbKR9Y/mRuGFjScHv7z
         DMzp7ve+7yG5ewuisiYHO5/jzUFoF5TQh2i3sYWzlR62pKp/2k6q649PE3/Jef1udH/w
         jCWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        fh=rLdlqsUW2HF2SBiI1z8Mxs/fVKL/RvVzHN+e3smvDLw=;
        b=ZxKy3zH8Vbl6icgxK7BH8YK0wp4JQvmUak2dkVDWVQx4e9VhmeMVx9zntsdCciIRvH
         tyW/SIxs2X07PfxVSvSwhru3IzjJFUexLSQdzWHtGrdQMUpzR19p0omTarrSNSxpnNav
         zznBedVJ0avRP9CTxItbUIRENR4mbO0nKl5zRDKjAG/Ddhg+ZawoZEUTIlMd9i83pzl5
         P0Kjxha7dDYsnbA15iseB/SZ+dW2hoflsigNojINZjE+oPO6gjhY5hj5julPOqRAKpmJ
         RYnEW1keb/5HOGGXdgmfolH0MBvfBF8nWF2HqwNGG/1Fxga0euCR1g+DsJD6vmmMj8bS
         kL8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269308; x=1796874108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        b=Vpqqr1/AfgeN2A0tmOTg3EFxP64TZqmuGQLL3kno1bffMSuk6nUej7mN6nhTQIs6Nr
         fOBnhC9dgrlBbH/uDYQRVfd+Dop1EbalaA2f2IkhFsdsJCLJEMqvAwUVhLYuW/6jr6oh
         OQqyYMvWJ8RgiJtL5Toga/zvWqhTC76F4Ln+eB6ZHi49X815rVUOAR9ocGvZxfk9mNql
         4hJytd5UdqfGyNr+lcGAoR3XrySndx/0/up7WFAYIr8wBQ6OfVbW073AudHeBCDvwYls
         8dkmNcfB68IDb5lm+b31v1XyUwX6f2uzp82qOPloGLGel84we9kWTxUwCQyCcZmE/si/
         wVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269308; x=1796874108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        b=EQiNNoE/KKAsGAr1NzIzHAIYKTa6Hz6tqYcOcfNMt46qIyBCLt3jtsrVO/AkaJMcN0
         57Vt3fmasCOkYR/pywMpoKz/ncV7Rx7j7ILmWxWPV7QeMWePFImR0j3ya47BtRB2GUE4
         9J5pOVSe9MQcwJooBMuXeb8GSk/7zyoi3TwZHZTSZ7s2f1CzRGmzc2feS291vgEU05iG
         LoimXmcG8mkBvf3YUjplMtZZNzPm7dpxB1j/gSMzLY6zIdBHXe3unPTtxAVCbAIsObgk
         sqyYA7Dh2nswOTPT/bySwvjR/EwI0kY8Q9Yl4rGcu+FahXA0Vn942+nH6ZAy7cOidA3v
         YXPw==
X-Forwarded-Encrypted: i=1; AL+hErFCcNNWhwfuB4VSFqFwDaa+Zt63VHOb3SZASI7qIZBZ06RuH+hdaSLRsEOWutevBdDNQhrZwi+Cf4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z86yQBCckXdJxxPr7GoVNcfudh4Op7yozORXdf9WM0N8cIdFZLu
	XtgmMdzaidxlH5eIDNCZSWD27JEGMOBcm4KEysngCFRyWrPzeGRr0VJ9oCcDTlK9T0HwRQv/au8
	bi+62EbNnQOSMV1hI8sN3M4Ee0Uoq+Gk=
X-Gm-Gg: AZFdTZduabQSl4ZiDq3f+sVmEyHZbL+4kf3/3f7vpGAwgdHUnFXX47H5HnQ2RQJKd5W
	2HNF+UmSkkDDbBMeBvXW24Mv9Mr58pO6xE3AGwWpougLkCVAKWu8vdOULh0KgMnIev4snWClMTs
	JUHg7tUzkN6W47AXdcsVpsjKC3AsdN19aHoO6tZQHwug91xgPhLSgIivCUpqVDVzOkm45yOKbKh
	jYkHLGmsAI9wNDy2/chpAX9b2VjU5+aEYgO+MFVkRinq/DUo/nVJAd0ij6yzsGp0QcIzdDZ+ELP
	nNC1/HBElY7RvyQ/GQ9uPhzV9DjZFhkHUzFdUfzTklCbrn+ws9LeEE8Wv9xUENZeI/d78HWccLT
	eL+dMeO6onfMVJNK8dkRPk1FjgX92Ls5SihLkfQ==
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr173374e87.3.1796269307843; Wed, 02 Dec 2026
 19:41:47 -0800 (PST)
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
 <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
 <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com> <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
In-Reply-To: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Thu, 3 Dec 2026 11:41:35 +0800
X-Gm-Features: Aa3M54rFZTRJPS2AHkNLVUQ9CSEvyyuEbXlGNXJ4mIxfxsUujjDk5AEWw8heues
Message-ID: <CAD0eUrbtc=6c6hdWZeOCJGh=E2qdn1=EezDPoETq41VyRKMZbQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: Barry Song <baohua@kernel.org>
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

On Thu, Dec 3, 2026 at 11:07=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 3, 2026 at 9:13=E2=80=AFAM chuanhua han <hanchuanhua802@gmail=
.com> wrote:
> [...]
>
> > >
> > > >
> > > >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> > > >  1 file changed, 5 insertions(+), 3 deletions(-)
> > > >
> > > > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Docume=
ntation/admin-guide/mm/multigen_lru.rst
> > > > index 9cb54b4ff5d9..431013f098de 100644
> > > > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > > > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > > > @@ -122,10 +122,12 @@ the former is the largest and that of the lat=
ter is the smallest.
> > > >  Users can write the following command to ``lru_gen`` to create a n=
ew
> > > >  generation ``max_gen_nr+1``:
> > > >
> > > > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > > > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> > > >
> > > > -``can_swap`` defaults to the swap setting and, if it is set to ``1=
``,
> > > > -it forces the scan of anon pages when swap is off, and vice versa.
> > > > +``swappiness`` overrides the default value in ``/proc/sys/vm/swapp=
iness``
> > > > +and the valid range is [0-200, max]. If it is set to ``0``, the pa=
ge
> > > > +table walk skips anon pages; if it is set to ``max``, it skips fil=
e
> > > > +pages; otherwise, it scans both, even when swap is off.
> > >
> > > I'm pretty sure we don't scan anon when swap is off, as
> > > can_reclaim_anon_pages() returns false. So please drop the phrase
> > > "even when swap is off."
> >
> > I'll drop the phrase. As far as I can tell, though, the aging command
> > doesn't go through lruvec_evictable_size(). When swappiness is given
> > explicitly, run_cmd() passes it straight to run_aging() ->
> > try_to_inc_max_seq(), and the page table walk only checks
> > walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
> > checked on this path. My test ran without swap, and with swappiness 1
> > the anon pages were still moved to the new generation. The old
> > can_swap text ("forces the scan of anon pages when swap is off")
> > described the same behavior.
>
>
> Sorry, I was wrong. I was mixing up the eviction and aging paths.
> You're right that the aging path still scans anon VMAs.
>
> However, please avoid saying "scan anon pages", as the aging path
> skips VMAs rather than individual folios, whereas the eviction path
> operates on a folio-by-folio basis.
>
> > If it is set to ``0``, the page table walk skips anon pages;
> > if it is set to ``max``, it skips file pages; otherwise, it
> > scans both, even when swap is off.
>
> Please replace "pages" with "VMAs" in the above description. Also,
> please mention that shmem VMAs are skipped when swappiness is 0.

Will do.

>
> static int should_skip_vma(unsigned long start, unsigned long end,
> struct mm_walk *args)
> {
>         ...
>         if (vma_is_anonymous(vma))
>                 return !walk->swappiness;
>         ...
>
>         if (shmem_mapping(mapping))
>                 return !walk->swappiness;
>
>         if (walk->swappiness > MAX_SWAPPINESS)
>                 return true;
>
>         /* to exclude special mappings like dax, etc. */
>         return !mapping->a_ops->read_folio;
> }
>
>
> >
> > So the phrase isn't wrong, but it isn't needed either. I'll remove it
> > to keep the text simple.
>
> Please keep it. Values from 1 to 200 scan both anon and file VMAs.
> With "max", anon VMAs are also scanned unconditionally, right?

Right. should_skip_vma() only checks !walk->swappiness for anon and
shmem VMAs, so with "max" both are still scanned, with or without
swap. The MAX_SWAPPINESS check comes after the shmem check, so "max"
skips only file VMAs other than shmem.

I'll keep "even when swap is off" and make it cover "max" as well.
The text in v2 would be:

``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
and the valid range is [0-200, max]. If it is set to ``0``, the page
table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
file VMAs other than shmem; otherwise, it scans both. For any nonzero
value, anon and shmem VMAs are scanned even when swap is off.

--=20
Thanks,
Chuanhua
