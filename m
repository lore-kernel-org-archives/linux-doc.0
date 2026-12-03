Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339663;
	b=L3W6jshPGUOcSQb/mruuBCrVGO+JRr5qk2G3V2B0oiQepIuSA+8f4ZsUEGIWwtjbVMyJ
	 /7nE40jE5WrSOLPqs+KAIzexFqCewcT2g7U02SFoNUbKmH80nrcZrzhbsZ0dyrHcpD8+A
	 7fd++TPU9dbdM+GaCEr/L38VFS7CiVIAFGj69a/SUYfMHNB3tCaHaKYxCNoXdd/3JRTR1
	 zU4QFfl4JD/S5Vpt5O2+Qa3HjZKqgdFH0X37CZPIiuiJnaZykZzhG0AwqnioYqD0OZ4nP
	 YT0F3YZF/hAeyPqynjnNTC+XqRa5+rGZz1qi2NO81376DWnXKKfJuhQ0+4kLzp8JThw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
	b=Mg9HhW/wk2eHLOH9Y3L8UbkBnbxNEom5u0NBfkz7R+oME2DY/KIFKtplY3OX3KLgTJYC
	 4/pAM3bQ+lDAyKdqCQucRXTsbonBQ/8IHGa8edO0kW7acoXzFVSuZCriXR6LWVuhBokBK
	 X7r/KZra7JkV/6rFzdEewllHAah/DcA+fgvfL4Q9B5xm9IZfWh14G7mru0cofv2NuMLTL
	 uPQHmttU0AisE9Y1kGgW2q/8E3XW+YHI7WIahjdGmrZ9aWrqFCXFfsVxMv33NQuKAtUds
	 TYsLPkFjyLnfSY5dVUrDelFZDBjRSeIDfmKn9r+VJKObdB7ux3gmzN1KDDngRzzeyRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566CE606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 23:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso1712615e9.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 15:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339662; cv=none;
        d=google.com; s=arc-20260327;
        b=Go8di9nhuuGa8YzZrmZvbQ7pvqK0o7c8Yg0Oz10ERmGyAEheYgK0FO7SfgzS7Frzsh
         Wr5zLdQPZHeJARJLK0VDrJeya8uQB1bBui6rYOkW6r9guHhsGO2bIR05gve2l8daFBfy
         W+M/1T3kpDmsyAYADaUrMEMzVIkdksFJFT9HY7juFq6ipLTNHIxGXzUo7WCcKHcdxwrT
         Zj76rZny/FZ5dzQ0EHzunyJ/qd2Qz5cGMisYubZLaSunLnbsTpBbjiMK1tZBqx9/2nHY
         IDmpztng9o+p6fPrsdZC1Y5j4AkSfaL4DpWwuQcAkvvzd8SDrjB5dVUkD2BbdmOKO0Y6
         w/fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        fh=LvocNJPpAkfNtmrDlaZgirYbYg5jYkRVhqdu7ZXsK2k=;
        b=B2+0eDyYUjC+PnSUWxI/zLQT9ORscTvpc/5Rhud87cZZMHoaz7LNEnuBzzuK0m3Cms
         Us4CJlbCo7m2NcfYg9bN8UbECkVeutB1DPOOMC4qsVxefsWCUNvvXG9m7J8WsMi1I3uL
         kXRNLClRpKOoZNqvdkYsCMWBsgk6U3qOwevApo3RDV0dsyPNjepMrzQ7W39eHHnDOge5
         tXu6SgBhgWCWeDMEQrb2QO7QMmbhb5DG8ZgGszk3YDanuXLSoZBq7wAwRdlIGLoLQoJR
         h3EhERhyilv6EcqTgZILoQGJpFyO+d36Cz9tzQX/GIo202Ntp0FBpSfspyDWfo2Ubbmt
         CGfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339662; x=1796944462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=giBxcuMAHIeHzQ2ysprtHB+8LO/8Hb3HULN39mm7qllZXTx3Hwd+pFMxhuwwAM99GI
         ZTDCPneQJnY0qkFTliFP8FpiQ5ckyv2x/X3iLN79fW/5k7jkOraDuB0BbOi5E3ide3tU
         9ttcYFsfvBp8jxZkjTneO9poYfiY6WTaD/LTfx8fftyuplXLciT4q3hN4IWuX4cQkaKS
         0UZ+1YUVBMdtBz/gT6YFBJTxWpEeN8reM9ih4WJ5BDkvLznTRpJ4DUfBsdIDSMq59OBC
         hrd2FKIuY11+4EfPzfzkrTxgrLfyeSSDGXKObyypeTiB63ACUsBQCfAKMRswXSfxWelJ
         GDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339662; x=1796944462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=W+GOoJsC21qm5M3MuSwTdgJVomgSy3zi67oav53EzdmZZ6G8XOKEWa0xG001RMfvHw
         6KY339huX4EPUd07D1f8xEO7d2T5BqVrm4AatDOVYtVigjGIY6wRyuwBPBqsr1786BcL
         miSq5zasycZMtBVw/c17IYn2hzDzC6DYBIkAf0aZiWhQEzZSF7rNxscOvlrnJaFoP6rD
         VQ0ImRWvsc8Tc11lHUKb/raOGg6/S7+cbMAoQ6ccbTZ4RixE0BZkVM0jSrXKCIE6mZWx
         1dEBlrbU+1UnNFKOv1mWELgZTeEWtJw/YirYsbErjIL9VQKV3NGnyOJP0pk/cnZE3A6B
         i5fA==
X-Forwarded-Encrypted: i=1; AL+hErEqhtJ0402zXK2NY3NisKIbnzC/pa1XevdPG+f71Zxwzg1qZhCcHI67yCjyRaWh77+zPZ8Vzfaimf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s4jUzmAa13Vr62/7Qdm4+oP7uxOQOv3GUFY9xjeZi8zOfK9Tf
	L431MCrb+dOnwMawe+1YU4nqRidVHE1TnA3trXBqDRWQCxG7TclGr58xHaDcvCilL2irUfridPR
	e792qX7T+GoyFq71wq3wr0MCrCPg3Z0U=
X-Gm-Gg: AZFdTZdMMpB+CyibxmRg1gJTAqV8gdwuZ20FknKsZ4t+4DP9ADygpFGDDxkh/9DWzKB
	E2K8m0xUXoau/JUqXoIHWELxEqInOXhxIyEoNIGPo3gZr7nRY0AlSXgzAKCUyPcR3LPX8Fueb6c
	ZI2vajO8X5wdvFzbArExm+1wCTve/KvZQkX1fF+Fn5Vc47eNQvAmT/f5OQQ09FavvkRlW5QhI2W
	9VT3dgvXDThcR2BpIMJuOB61nqN/XKlZ+/Zb3Qn8TtJmAYAkoXLQFe/lRVlHoKTMjZh/54SyPO9
	G3J2+fzJztijT0ZRtBdpiMEyJDAWjeZtHx0FU1Jyd02a6A63g66yy4UC8Jd0wDXPzl1/bLepcO/
	mJR4+OKMeOHKpDfuVzDGzjF3KKU1C8fMpdV7ADHboaHNZukhGaVXYdZfSq20Nx9BnlMHXeKGFtN
	J5VDR09mB7pYVgcRAtEGJBExBuHeTxeePjRrl+k1qJAf07Ayr1qHgLLwStzbbz094qdunZB/qSY
	g==
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id
 5b1f17b1804b1-4bbeb879e24mr2897985e9.13.1796339661800; Thu, 03 Dec 2026
 15:14:21 -0800 (PST)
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
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com> <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
In-Reply-To: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:14:08 -0700
X-Gm-Features: Aa3M54pwlo55isSsEnNsikiEsnNgQE1gmbUbf_2F6xltIF6sNu2kg4SnnjElpQA
Message-ID: <CAKEwX=P6CY9W0dRqRDc-o-jy3SHPztSL-aMjiQWkVAccY_+hgA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > > II. Design
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > Patches 1-15 build the optional vswap implementation, roughly equiv=
alent
> > > > to v6 in functionality. Patches 16-20 then make it the common layer=
 for
> > > > ordinary swapping.
> > >
> > > I assume that if we decide to go this route we will fold these patche=
s
> > > into the series (i.e. start with always-on vswap to begin with)?
> >
> >
> > Let me try that one first. If it's easier to review then I certainly
> > can give it a shot.
>
> I would expect/hope so. Thanks!
>
> > > > III. Mandatory vswap
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > In the v6 version, vswap keeps separate virtual and direct physical=
 swap
> > > > paths.
> > > >
> > > > At the last vswap sync, we discussed making vswap mandatory to simp=
lify
> > > > the implementation. Patches 16-20 apply this conversion after the
> > > > optional vswap implementation.
> > > > Anonymous and shmem swapping use virtual entries throughout, with s=
wap
> > > > counts, swapcache and cgroup ownership held at the virtual slot.
> > > >
> > > > Physical swap supplies disk backing and raw hibernation slots. Its =
swap
> > > > table records reverse mappings to virtual slots, so backing reclaim=
 can
> > > > find the owner directly. Compressed zswap entries live in the vtabl=
e,
> > > > removing per-device zswap trees. Initialize vswap automatically whe=
n
> > > > CONFIG_SWAP is enabled, and move virtual-only fields out of physica=
l
> > > > clusters.
> > >
> > > This section should call out the extra memory overhead when zswap is
> > > not used. More generally, I think the cover letter should call out th=
e
> > > memory overhead for zswap and non-zswap cases (I believe the former i=
s
> > > 0?).
> >
> > Yeah the former is 0.
> >
> > For non-zswap backend, it's 16 bytes per entry! For the forward and
> > reverse map. We can get rid of the reverse map, if we can get rid of
> > cluster readahead, and implement a different scheme to do
> > swap-cache-only freeing. We can do it as a follow-up.
>
> This is per used swapped out entry, not for the entire swapfile size, rig=
ht?

Yup. Per-used entry only. The reverse map uses swap table
infrastructure, which is dynamically allocated (i.e on demand).
