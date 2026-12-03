Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338836;
	b=3+mK+yUw+6K9ZyJm7PLn/lklq07qvt4WjuTPnPOHopmn3PrDRk154IEagHHIa4enZkEJ
	 I5LJU+n4huHrLQxaRop2lxokrVfmPOGE2VFRUOd1+BeadegvLOtnsXX4B10P+bNSASuMT
	 I6m0BzHl34r9u3CM9GaslOWCbAGY+EeAon1RzfRj/MDeP6n4TZSkMvPsfsopmZaEO9uyX
	 aCbmMMD+kXvq7WLzp9ze8qHRzC5abd9T4FXUOhk5D6mBPJz7Jy623Rq0XRYCYIygbTUB6
	 T1K0fIeb5j2Okn4F8yodr5iY9WSJrx6cAUzvA/xStg5LdP4Uj/LtuW1kJ3zi4As+9OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
	b=qypVnf5V+HcUGn7J86MvtzA6YKkAAPjnxarHdt4wLnK1jgqtVn/VF0Zm1c7yjbbTvlCc
	 ic4NXOfEViRhxx7+4hj1Q+TpHMEavT/hNi307k652L1m+CwTlSFMkjIeM6QqWz1KAqMui
	 Cc9DtimxuS/AjdUTi71tVcz7umF4MJ1BTV12O5/wIifRxjBz1Bo9PdNlrwePV9nCaDr5S
	 +IebUFSFkr2bGagLY71KxuVK0gz1IwWmEi9yKIEhWCyVkNc8D/Otk8sLIS6z95IQgyIry
	 k/xsl4gydRr0EgvyegSJ3W99kqOqFdIPEhr4tOLHr1PyIIV2BENls73Y3MDXbzhKNNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm9HLkQB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC451606A330
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 23:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC451606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm9HLkQB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so1824125e9.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 15:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796338834; cv=none;
        d=google.com; s=arc-20260327;
        b=dGtV56wRyaqMUwtQtbuELeaupmYRoCvpzI08+s/grKwd/bsO4afv53lRssRoZXIqAK
         gVilRnS0a+i+k4HCjjamTpPOFnrBIhceNu2mMChDl/aa1sgkpXlWw2cQb8cXnMp+1+aF
         5tGCUJfZswmeGQ/waiczf1ZcioMWF4BhesYLWDiH/F+TW1qooASWCuXZuzArhWtAFx2q
         QoEIgSQh0i56WSDkCjJrvSjWBOLBa1KrX6Bsg3+VAytdYjsu5TwG4RX4LWJgUxnfoL4D
         PM8bNHRZbdlNQCrvIjMK4G1sGJW96YGCOZv35+b/qglmBuyNjfxDkbj1PuIcyG9cQUT8
         ujng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        fh=PRdItnCUDyLYfbM6I51BgfRQ+0FWPOnZ55eQE4EnTQ8=;
        b=dUTfszWr3G5BuQ4dwMWBD6pDwsTGbA3Hyv//wWu2rn0nxez0jvZ59qavarpHP65WIv
         Hm4ClD9Ovi2OCCMiCH/xBr3njrX+O+zdbaXpDMnjUsWX2TWPRTWRw9YlVL+Xy9pKDRmQ
         DC3WOd1YFUxwXyd4MD6uuOBxowvxodzo4bSUTGUsACfQgkxTXJBZdzNLgbrzPzh9nphh
         2MnSNaaeeWCSF/GrE/UgKKsdD2FAcZY2Uqjlvqms4U6+51tyqhZg3m9Qfwp8mcdl38A6
         gwwasXdZ6KG4c/RP3tmZu8UQJmC5nwU0CYrF7u2Ci96Eo42j8Zbd72jEpZ3QPQ9QNKo4
         ytqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338834; x=1796943634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=qm9HLkQBKU5SLntDF7vhZRBq/CGjxbh0+qNe3NBZcYDY7Z5SY/91vfXhao5qnrocCf
         AqbmLl6AD3i4c/lygDScwpu3kC44XkDqEWANA1BtgCADtNz55HDLQMK+fVwkRUdhpi/A
         CAuMt2fwm7aaKWCKub5t67sGfiu/fll6fourKP4mKhaLzEgAM697wAIvoHlBZaBFxA8r
         wBb87AKkWLjVFBaDztc7gqczOC2S5X4l7agfTIEZmqbTHchIwLE1yn99LCZ5Bwiq+Aaj
         eTDR0ZEzhKfmb7PZ80VbGNOVYs1HD2BRsZpho1W/bYMWKGOwPyq3HjkfwCNJtcXbLCJN
         ejrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338834; x=1796943634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwUE0y9LN9QJR7+OiiVllktKvjO08S+2YCxMlk7WPxA=;
        b=IqXDT/Oe5i03CanTfJefwt79aEdcKVBubhn81CGnYGpkbROZ+6NuBAVCQP+Xdfo/7B
         VP34IhF+g1gBj89JL3Y4f+gEE4zv6VRecDbtGhkY3llrGG8SWRbiElNwDKeDFAPSeabM
         2ecQcIcAxZNEcpe0RFYTvstbpfHVugjb8dAQTma3J2R0yKnR3lb0SwaSGUAOz5ydcqdZ
         kx/ubyTKuMr8U6xSsjRXqHH/aGvdiukj7XRvLAn0SoIeerWuV0tiSCGGSq8oCBAJsozf
         x7uED3vIghKHWni14cWt/ntNYajfDcEDosTazFXod+KGcjIbVDzlp3t0XoxJksLH9ZGd
         q7vw==
X-Forwarded-Encrypted: i=1; AL+hErEbXzVGaKLGZZwU8e+csop1R/frvC7rCsskouroReZuziJsjqPRnnQbGvWbHsrSs3NHlxJQMEd55G0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0KDuyoGdOmMHFjDhiLuV0MFkCxDo5XQGTVifbtxqtVLHMTRBz
	VTiPEcHWA/50hkMQFXYihZgCg7ZKdhvGyiJ2xUPezQiST71mFG42IYpfmDVvbrobKHQXB7MgxMl
	boEQ0ItJhkUC+wd29Fto45JBMigj7F9c=
X-Gm-Gg: AZFdTZd91O8zg0tBtkGEMn0XCEfimoULM68mzVLlDrDtDGgSX45Z7N1jf092lASV/1Z
	3wNZ8AJeK1KuD5P0vH6MdIKIDN07PPHEPtga4ymX9qRumLmN8cUZbv9ihJohMZvOykEMFsVrj0J
	4EWWSj2aeScIYdBJPQYnADAHBurZJi1pxVtm7FkeBGjxHCUoWbuyY92/x248GAfC5630DtdpRpS
	kD/T1w4wc71ItM5c4uDWy+wA8leYFE+HBRG4pK7GHq5n9ZuUOaHn/wiV1Yv/gYPK/e9oDE1oLG0
	V0vrrEel3qUwWAQiGFr1tT3Iu/HyivivkcQQxnROShxMpk5gkl93KM457nXobRH9itB4VOhXvqj
	YHu2sm6IszS5naR+t+t5XXkmCIvPzfAE7/ihta4LpgSno3XMS+Y302OTVcx68RR3z/Oi0rD6S8d
	vpjFZp3p3JzPoE9374yt0kL9hH+rM6mozxB0L4HofLeOEERITjQkcR
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id
 5b1f17b1804b1-4bbeb6ec6a7mr2472795e9.2.1796338834065; Thu, 03 Dec 2026
 15:00:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
In-Reply-To: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:00:22 -0700
X-Gm-Features: Aa3M54qftdIhJeUffvOrMzMc1TBVYRQTN0SrYkFlXtYUWrzziKiDXTxXvsiHz9c
Message-ID: <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Yosry Ahmed <yosry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Changelog
> >
> > * v6 [v6] -> v7
> >     * Append five patches that make vswap mandatory after the optional
> >       implementation. Keep all swap counts, cache entries and ordinary
> >       cgroup ownership at the virtual slot.
> >     * The mandatory conversion removes 437 lines net across 19 files.
> >       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
> >       excluding definitions and assertions. Physical cluster metadata
> >       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
> >     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
> >       the v7-compatible VM_SPARSE variant is evaluated separately.
> >     * Restructure the patches for review. Keep I/O preparation ahead
> >       of virtual-entry storage and allocation, and split allocation
> >       from the zswap/zero backends.
> >     * Split physical backing into allocator, backing-lookup, swapoff
> >       preparation and final wiring patches. Register the physical
> >       backend with the virtual layer.
> >     * Walk PTEs and shmem for physical swapoff. Extend cache-only
> >       backing reclaim to allocation-range scans.
> >     * Fix cgroup v1 accounting and failed zswap writeback rollback.
> >       Register the vswap statistic only in swap builds.
> >     * Enable 32-bit with a one-word vtable.
> >     * Expand the zswap shrinker benchmarks and add MariaDB read/write
> >       results.
>
> Not sure what others prefer, but I usually put the changelog at the
> end, and only the most recent one with a link to the previous version.
> This avoids the cover letter getting too large.

Acked. Will move this to the bottom from now on.

>
> [..]
>
> > II. Design
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Patches 1-15 build the optional vswap implementation, roughly equivalen=
t
> > to v6 in functionality. Patches 16-20 then make it the common layer for
> > ordinary swapping.
>
> I assume that if we decide to go this route we will fold these patches
> into the series (i.e. start with always-on vswap to begin with)?


Let me try that one first. If it's easier to review then I certainly
can give it a shot.


>
> [..]
>
> > III. Mandatory vswap
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In the v6 version, vswap keeps separate virtual and direct physical swa=
p
> > paths.
> >
> > At the last vswap sync, we discussed making vswap mandatory to simplify
> > the implementation. Patches 16-20 apply this conversion after the
> > optional vswap implementation.
> > Anonymous and shmem swapping use virtual entries throughout, with swap
> > counts, swapcache and cgroup ownership held at the virtual slot.
> >
> > Physical swap supplies disk backing and raw hibernation slots. Its swap
> > table records reverse mappings to virtual slots, so backing reclaim can
> > find the owner directly. Compressed zswap entries live in the vtable,
> > removing per-device zswap trees. Initialize vswap automatically when
> > CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> > clusters.
>
> This section should call out the extra memory overhead when zswap is
> not used. More generally, I think the cover letter should call out the
> memory overhead for zswap and non-zswap cases (I believe the former is
> 0?).

Yeah the former is 0.

For non-zswap backend, it's 16 bytes per entry! For the forward and
reverse map. We can get rid of the reverse map, if we can get rid of
cluster readahead, and implement a different scheme to do
swap-cache-only freeing. We can do it as a follow-up.

>
> >
> > IV. Benchmarks
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > Highlights
> > ----------
> >
> > The largest gain is with zswap and its shrinker. Host usemem throughput
> > rises about 47% and wall time falls about 32%; kernel build wall time
> > falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TP=
S
> > rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> > falls 12.0% and 6.2%, respectively.
> >
> > Overall wall-time and throughput regressions are mostly a few percent i=
n
> > tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> > SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> > These overheads are a tradeoff for simplification: ordinary swapping
> > shares the virtual layer, removing separate direct physical paths.
>
> Do we know what the specific cause of regression is? Is it something
> that can be optimized later while keeping vswap always-on?

There's a couple more places where I can optimize. For e.g, on the
free path right now I'm separating the reference dropping and
uncharging options, but those can be merged to save memcg lookup work.
I think I might also be clearing the zeromap bits twice - a simple
check might be able to shave that one off too.

I can perf around a bit to see how much we can reduce it even further,
but FWIW though it feels like I will just be overindexing on some
microbenchmarks :)
