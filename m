Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001710;
	b=2rUCL05Evf6eB7YLdnpnU6d/RKUQMzqbyaRD9I9B8zu74FxevFN1BixsqqecGrrTNcMx
	 Hvn2vLsgpzApSB6KeKrf8BzH8uK4zlzsd7XMquuVOtHs5dtza/4wrg4SV20GAEKurrWl3
	 nkdPMID136jfa1272Oxcinqg2YvLYgFKcnY/C2Sc3OIQ+Nh5PayfzPL4wr5bvtw+GJSky
	 gvocie30fhxLPRkVqIa7PjyM5tnsv9ngVx8/6NrdJYSgl05kfkK8zoiXGqTwLeXn6Cnbx
	 e3DhDAhgmYYqGu5yyjDKbiGOm/qNToAO0omvIAqxk9P4NuyRZ/yZ8mmMP7U9/558gqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
	b=Itvuf4vr0sZXXRYKy67oQTa3hp08yrgPIdF+3ZGE6QjiLOMFKk56fhBNuZQXJ6c+HdgS
	 WAir8uDnmqzUrXCMgHqNgzVG1pZqY1+e+T9ajh1mczGnOiweMA0L6x1Htdug1ycJ2ykCl
	 VuvHomD8uKmscC8ZqgMnNHbMH3LLkBN/fRO4UZDh5je+CR1i06a0fokEbVw7WHBlk6X1s
	 NaYR+95Ygxxq7GFJe6edhx4cKP3jO+fvLxws6v8BbhzvYpvJdCD04KBWYt2S1QwaebdjY
	 PzvetGe8NAGSjIwJ4tRG1W2e5vhi5y2FMAB8l8qbYfbSveMr2d/wVU9l1MhN6Xg6X9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC2E606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAlORkP
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so1661003c88.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 07:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001709; cv=none;
        d=google.com; s=arc-20260327;
        b=YFcZnYARohclUMEAi10BtIOkGH1InjbN/qWZE+W86hP6soUP90Ie5Ic5DNIuR8+Exp
         F79VrSIT6JGxOsfkGHj9W7M29EvuQaOH512nQmtqjZ9B0Ft7r/XR8dGEm3Vfbrkk2U9P
         NHEzVllQwfvtD45Cd0K9mXYjqv11OR+fDtU6xp64LMj16E94+FQyl8/x9sBS1jY+PlwU
         jg5BN+ljXPQAynvmF72o/rvLhoyYXP6PbS5gHICpqu0HSXRhr7YdblbVpircTTQkKtAT
         QPt5PdePk8yLc6fGuFS3Xwwd8fyqwD+BB08Gb2nkNrPISFlqXF2g51Mve9/JkMQhzAc3
         uuYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        fh=WkBDJFSj9Q250fUslXI683C3abarJHrg4rWsEA+X2X0=;
        b=GzedCem8Sm2BBUsg3/1z1y5UiZTK7IOXMyDNXfeCWZvg/iJos7lJFN6HsQHvkHRZcW
         PCKUQAr8E+1RvtL1S+b6La7KGz2bT8BENtUdFMKOniM4mUBvftvJldqZFqLzHgTwK1jT
         KySUK22PHez2UsXdK/wyqFckyVKhKTYHIapZwxXEQRkVTpErO1LnwJqdZJ0BgUkQABG9
         Pv6Br0pGeq0x0tRbkfkYpSb375GEPuRdyCOZ+WQdjqbdoLFxG28wtggeHqWnjoN79s6F
         8WDbZuwBackXy6vFqg+MjNduDQ+DF6RuN7p+z4OGnQJLt47qVumTrtUk/uZQ8ZkrbT00
         91Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797001709; x=1797606509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=MkAlORkPoKmDZ4C51K/oURutDv8F/v/7/bSFioSvgaWwlBjzbpaFFEUO42jyYbp9bF
         AFxU/CFzdTduIMI77djpwsNcFCY9cQuacUOR8DIPskAsa9XiwPxcVvcmqtS4insQrZXs
         twIGDPvQ2St+570z6jhCYgEE0vH0NzZ/sMmj2Prqz7wao9wD+peuGzsMk7UJZQtptZSm
         eEw3bZ/H9Uv7uEmuK5AfRQjWanMu93OJGPeEmAVbSb8D6wnlwfK9/dEuMWwtGA8SitJl
         TKo2aysODf4RBMRurVa3PdcyzB7P19TFyq58oh+taFGThdCZ5lBGpmeVYbgMlokTnxNc
         xtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001709; x=1797606509;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQE9hRL/2Mh50R2zLi3oz3VieHy6JQJs0q43HmACNc4=;
        b=LrW6MnEsORVcsm0RkuVwA/VP8MsiFZHGSF1DlIyRYEJiRIrAiLsLbs16OlKrF9dw3a
         8Sc3KiQU8w0cCk9FZTsBe8xEZETlQt077a0HNs86TsFxoenyWW+rgXW76N18LT13ggz1
         G4JaU2mYSvbFgqhciWeAs0drTEdlpY8eMDuKk+NZPKeXAmr9DxU27rEPDOlef8PaCN+z
         0WP300wYl920wjdNAUIP1EPsdfncfaMre4xj3Sq5puF865uPanwai2H3Pq114i2NV/ya
         CU6FTeN5JPui/3DnFFiJjiUn3LhrdiVRguuQ66vj6XREajpbtl7pLjo9VKZ7aKCwfNA/
         6KJA==
X-Forwarded-Encrypted: i=1; AL+hErFTxBnZgh6jFo5orUtZ+q+0+gWEgudNgbMCXUGNMzgpHEhTVf8qM8gBMg6a2E84wmZyBxXYoNIWX9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jd5B9CrFS2AQYD+g4P7mULMLR32xbmTAr6PFmFLiP/igHrjtP
	vgom9+mR4DI8I3F3s+3v3lbSwM3KVCsEHRdc2aHMT1YOegsKmPi4EQc19ACWhXFlWMJY/2xJ2yF
	56b5rUU7UYsuVUkA+g+tdFD2EQAhnr+LjjuKVnXoY
X-Gm-Gg: AZFdTZdeEXYwR5IXvjvdGB4EXYNOM1aRAWB3RCA1JNwTi7VI3Z7M4k6HLhP4D1BOX/s
	SGxttOOkWIkHcIle387qzSCAiMXOnw6W62VFu4JeiM5vjPoRx7FfHYXzJPaf9roi+aKswxCj26C
	wSeEDBggptDVB9DjKxoyCwlfcZ3bG5tnbaYKV1iO1oJQs9KzE9bmRzrko9QTkSD99nue5VT6dIi
	prw/aJew5n6wzXvBgeFkodg4X4BrwT0Lq4POmV2RpBhwe5HYfMk1qItlQ+ChcZ33aWnh1xa+1Ks
	jQYx+8Xi1npmd9CiT40gwd2yEGc1JQxCgrI6OwydYfjuH9guv/UcGPgvFq85neAYHbs8JZ+Cm3Y
	vK68r/4S3SQUtkWMf+Y8EirmdfF2i92RBlWS3vej+qNWWWSAgnHdegswHGmwbLf425gpvMdvocr
	ov3ipa32zH8I4QHw==
X-Received: by 2002:a05:701b:424f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b614ea1e45mr2595603c88.16.1797001708596; Fri, 11 Dec 2026
 07:08:28 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-8-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-8-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:07:51 +0100
X-Gm-Features: Aa3M54rZ_1OoxIk9tHfX8pE5_d8JKnLLWeVFzYDyfsWKTtI8JLoBKj5QoEkCVfQ
Message-ID: <CAG_fn=Waaf+z=CRWn_PRMtFEWzLBLX74qCq=ZXeCYsXPgP=g9w@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] kmsan: fix metadata loss during HugeTLB struct
 page reinitialization
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> KMSAN stores each page's shadow and origin pointers in struct page.
> Boot-time gigantic HugeTLB pages are reinitialized after
> kmsan_init_shadow() installs these pointers, dropping the mappings and
> leaving the allocated metadata pages unreachable.
>
> Move the pointers to page_ext, whose boot-time storage is available
> before kmsan_init_shadow() and survives struct page reinitialization.
> Use the inline unchecked lookup under notrace preemption so metadata
> lookup cannot recurse through instrumented hooks.
>
> This shrinks struct page from 80 to 64 bytes on x86-64 KMSAN builds,
> making its size a power of two and allowing HugeTLB Vmemmap Optimization
> with KMSAN.

I haven't managed to reproduce it yet, but enabling HVO might break KMSAN.
KMSAN assumes that every block returned by alloc_pages(order) has
contiguous shadow and origin: kmsan_alloc_page() only looks up
metadata for the first page and memsets PAGE_SIZE << order bytes from
there.

HVO frees memblock-allocated boot vmemmap pages into the buddy
allocator via free_reserved_page(). Their metadata comes from
kmsan_init_alloc_meta_for_range() and is separate from the metadata of
neighboring free memory, so if those pages merge across a
memblock-reserved/free boundary into a higher-order block, a
subsequent high-order allocation can overwrite unrelated memory past
the end of shadow/origin.

Can you please keep HVO disabled under CONFIG_KMSAN (e.g.
!IS_ENABLED(CONFIG_KMSAN) in vmemmap-optimization.h or "depends on
!KMSAN" in Kconfig), and drop the HVO sentence from the changelog and
cover letter? Making KMSAN and HVO play together can be done as a
separate series.

>
> Fixes: fde1c4ecf916 ("mm: hugetlb: skip initialization of gigantic tail s=
truct pages if freed by HVO")

Will this work if other patches in the series do not have the Fixes: tag?


> diff --git a/Documentation/dev-tools/kmsan.rst b/Documentation/dev-tools/=
kmsan.rst
> index 0dc668b183f6..5330d21d141d 100644
> --- a/Documentation/dev-tools/kmsan.rst
> +++ b/Documentation/dev-tools/kmsan.rst
> @@ -376,13 +376,11 @@ Metadata allocation
>
>  There are several places in the kernel for which the metadata is stored.
>
> -1. Each ``struct page`` instance contains two pointers to its shadow and
> -origin pages::
> +1. Each page frame has a corresponding ``struct page_metadata`` entry co=
ntaining
> +two pointers to its shadow and origin pages::

Please mention somewhere that page_metadata is stored in page_ext.


>         unsigned long *_pp =3D (void *)page;
>
> -        /* Check that struct page is either 56, 64, 72, 80, 88 or 96 byt=
es */
> +       /* Check that struct page is either 56, 64, 72 or 80 bytes */

Nit: Should this go to the patch description?


> +struct page_ext_operations kmsan_ops =3D {
> +       .size   =3D sizeof(struct page_metadata),
> +       .need   =3D need_page_metadata,
> +};

Nit: perhaps name it page_kmsan_ops to match other page_ext clients?
