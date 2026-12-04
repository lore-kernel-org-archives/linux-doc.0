Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403350;
	b=cILVGYX6LoijkFYEJYSTrHyONDOUmplUxDofknYHNFKzSWyRsLcyMuiIKCRPCo7cFMfw
	 vF6Hv3EeDWKKP4bGOctAN+mYTlcVqgjhZZje8I4JcWhiZqVAZ1GIF0/f2FhoVDYaM82ij
	 KrFxZElirADAJYkzsbcA2iWzZDPNXV7VCwVYhYGdDgGImk3muH/gt1gYtMdXjixu18Py5
	 zk9WAR+5fsdSpLqT8HRWrbswXal1mtUp7NOxJSFWMqrOj8MYq44k0KN728YsnGC/6fdJ2
	 TUdM28Pff9llVUQ5IDifKP0Bc2p0jsnhRCN9cu0G25+l/rqo5lNIpZGx0ZxYrSpA2XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
	b=X7KssoNeHMeV9Wk+mykuY9T2E7+gRoo+Ek74C/TpUD8xdAMpYH+cES1lgdNlnKH9Aue/
	 ZOJWV9F5bEzdp0qOmNxTYbkmPcBN4MJew/f9TEJxijKHNNjFiLkLOYqtoj69aLyoAjPxO
	 zVHR+Bj0BveF2Y9Ry0J/hOtHRd0s7VQM9I3ogXVS3ueT5MftFOeuVcLH5JdXYNpw/fSuU
	 pC7ew8RB2nTZqHlFhQz3BEp59Q82GxQs9eO/ugmuSiQLxgI6+dnK19iOfTEoUY29lmm8P
	 evcKYeXd2DqP9ZFpIsMRNIOkksAIUTgm0QqP0vlDxOolBB7TLqoD5IEBXfIviXwmnlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qm1ZhksX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064AD606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 16:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qm1ZhksX
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so116776e87.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 08:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403348; cv=none;
        d=google.com; s=arc-20260327;
        b=JGUaTVmpmgcZtiIwPg/xYdvrCvPYWnaqfd+2oRuZ5Tb8/0Q7BnVZejxFtQLRJ8EYh9
         uWsghZdw1XgpIhrBIoPfxs4sy/oBQufXyoX5gplo+KCWaeazSISiMziFYZ8x1SsOA3A9
         xOaouiNm7WGI8PPK6UnRir/LIIiqopAFyRlyIpJfwlwtrk3s4sd+3QQ3BuweJeFiYkfm
         ykQ6L5p6BFIvKCXpyb5YB1lZb7SxbwuBhoBrYOaUsITAwBIbvb74agui+9w+eo2FR7tl
         LJpifRL8JUhP0FGRzQa8iEiuLra3C7zBw83dZiwHIdTaHBVLdCjGW2pzXqzNH7p8CNcA
         xf/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        fh=mpzzvlhUe7iAW6A2bfeE4yyaltaJB8T7xsDD3WrFH9k=;
        b=WqioPoFtZF9reeMmAfZKv1iBsXXie6599Q0kAAM5/cF9JvCFgHqc5kNiv9Vd6HGsIL
         GeHQgJcYdVexFHMVOUEXM2eAkcsw0xBmumRCmTZjWZQx9VVv/Do8NQgnd+0t2Yj7CSMH
         JEjK7wwj9i+uAAjonYJd9xO/tX6jL+Z58y3TXmURn42h1PeYcRUR8IRQ1eEuxxLaYLll
         /a2zUpUD+McjU2cepp/gaLUq42VlWii+SFAqdNhqaLywkKWU35D60LLP2DA+63fSDz3k
         KzYHQgrS8YbwLLWBLOWG29W58Ds5nyKSoByL9wsvmCL9unPifrHDWosEfap2wdaKvWSz
         rcJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403348; x=1797008148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=Qm1ZhksXCyT+ILAx4lKZxBPsr1+OYNlEovG3n5nuPpnZ7lqi5YcHkM7OgVK3zSLNJr
         51D9jwuQxgAU/UmOWDBkg577GM3/gcXmAAXDgcZBd4Bc8RP1EGK9bGz6asyX+T4CqOKz
         Z5tafZAXtPEDsMOCNF2MMvx68ewQ00c0UuIdDfXpsPr7h5IsY3wsR04nVYtXGpPr9Dnr
         D+QOGy9o10aTwWGaD9UNJHaT+O+N9XCp35ZVl0v58qalQgYA/6BWyqsKW3K+9MFYOSTC
         u6wogythafwsuYgyVErQ/kXB8rZSfISJpWTM0vlmTnbP4ZRTnSu/71uuFCLqk55HXEVk
         oMpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403348; x=1797008148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=mSufOREqMTrBuwdaM0SSu57/tqaQp7ek5ZzuEbgTvTyr6zFUHJwo0w/y0a5yG1xN4Z
         UVvRpw3Cd42XUN0yACDuQZLNJoliLxN21QCf4fyh6Fn1AQumbycLPrMysNpFzWogssfO
         B8ATTzKfkj3TAWCURyjEVkM9aRM5KEm9fw70r0ZxS3V5TX1lF5xnFP0oph2anpLHseMV
         w67SKigDLpEcNmqwa95OF/RTrGL8d2WwBlKrdw3l+3zFYe2snvPOGvD2c6Og2LXHXUz7
         2KyxI2GfGE9AFiXfBvDnNgLNBAgKk1d/0qohyIpLPj8PGhPwpF18ZXMt7GzhhOljlAV0
         Ojvg==
X-Forwarded-Encrypted: i=1; AL+hErFqb95Cbf157ReNLS9q3+KoT90kAKeYC2xklkGWxNuBTqaCEi9mLz/mw/lgQ1+mPYzU1EozN50AmIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bpM+HNbayid85APNyw7EXlB54rKrb6BRqEW46+qBVo9qTd+qI
	CzwFgukIlIsez3m+eWPbEPBvNCLusBZDksfVOn5LqmD3PWh3AnxqUuv0lDIceLArS1gxTJep03e
	mTW0/Uc5Ef2Ab+Dva4LSxblckPebpiMo=
X-Gm-Gg: AZFdTZf9M2V3/Y7UV88WLjhZj8vKOXm2Qd3H4Y/n28OjcZyGiKHNHFyU1nhrtfrMBXJ
	25smrhjkLhPUq/M+vcsoO0TRyWjPOcYrsmbS9YZuAesGbCjCNc/1Vg32HPuZn9JAvbjwL38Cgux
	16LZFf/VLWsxr73pmq2PKOOaF5ODzWEKKVLhnUb7HAPEJdm2o1712i+EQWWPq6eeTeX9cwSbLqp
	+1M41Zkr2r9A1ON34sGcG5kX6kg4SueaecumWMraXpVgV8zySujdBiuTWqvi5hbupXb28NKOA9o
	M+fYV3UIw1KAI0fJQMfhFlpCwLoNnG/rfJ0yUIvA6udFxNatkbP8TyBL1sC8D+SIF1P6iaEdAMV
	W1sxnXnVno2HbBOjIBLwa2ZnnjTuzACGAdEBVVVL+3qivoLNQiBDEvR3h+6c=
X-Received: by 2002:a05:6512:671c:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c38ba11e8cmr95049e87.1.1796403348063; Fri, 04 Dec 2026
 08:55:48 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261204103856.71027-1-wangzicheng@honor.com> <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin>
In-Reply-To: <axKhUdzhlqgs4DNY@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Sat, 5 Dec 2026 00:55:36 +0800
X-Gm-Features: Aa3M54pahp-597xAqJmdz7o1RsRLyqJKjM1XlcR5Ly9j98ETF6qktN9PdK-rQjA
Message-ID: <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Barry Song <baohua@kernel.org>, Zicheng Wang <wangzicheng@honor.com>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorenzo, Suren,

On Fri, Dec 4, 2026 at 7:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 06:43:33PM +0800, Barry Song wrote:
> > On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.=
com> wrote:
> > >
> > > Hi Suren, Chuanhua, Lorenzo,
> > >
> > > We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> > > SurfaceFlinger and Launcher) and have a measurement that may be
> > > relevant to the try_lock_next_vma() direction.
> > >
> > > In 3 dogfood user traces we picked for this problem, each with janky
> > > frames over 500ms, a direct reclaim task doing the aging walk holds
> > > mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> > > waiting to be scheduled; the aging walk itself runs for less than 1ms=
.
> > > Each trace has thousands of direct reclaim events inside the jank win=
dow.
> > >
> > > A finer lock narrows who waits, but not how long. The walker runs wit=
h
> > > preemption enabled while holding the lock, so a round can be preempte=
d
> > > mid-way and the lock is then held for the whole scheduling delay.
> > >
> > > Since the aging walk itself is already fast (<1ms), could we simply
> > > disable preemption during the walk's lock-hold window instead of
> > > changing the lock? We are testing a ~60-line prototype (no new lock o=
r API)
> > > and will send the patch and data separately=E2=80=94mainly wondering =
whether
> > > you would prefer bounding that non-preemptible window at PUD or PMD
> > > granularity.
> >
> > Hi Zicheng,
> >
> > Disabling preemption for 1 ms is unlikely to fly upstream, as
> > that's simply too long. Now imagine 200 threads doing direct
> > reclaim, each in a different memcg. That could result in a
> > cumulative preemption-disabled time of 200 ms.
>
> Yup :) In general we don't disable preemption unless we have to, and in g=
eneral
> I think when you look to a solution like this it's typically indicative t=
hat the
> abstraction level of the proposed fix is wrong, i.e. you're asking the wr=
ong
> question :)
>
> IOW this suggests that holding the VMA lock is the right solution.
>
> Since (as I gather) Suren is looking to provide try_lock_next_vma() and u=
pdate
> the BPF code to reflect this (Suren - let me know if this is accurate), I
> suggest you wait for this work.

Suren, are you already working on this? I'd rather not duplicate it.
If you are, I'll wait and build on yours, and I'm happy to test it :)

If you haven't started yet, I have a version I've been testing. It is
modelled on the BPF task_vma iterator, takes the caller's vma_iterator
and an end address, and never falls back to mmap_lock. It is called
under rcu_read_lock() and never drops it, so the iterator stays valid
across calls. The VMA the iterator found is locked directly with
vma_start_read() instead of being looked up again from the root, and a
VMA that cannot be locked is skipped.

Once locked, the VMA is checked again. If it was detached, or no
longer covers the lowest address of interest (e.g. it was split), that
range is looked up again. If only its end moved, the iterator is moved
to the new end. So only a VMA that cannot be locked, or one mapped into
a range already searched, is missed.

vma_start_read() still leaves RCU on failure, so it takes a nested
rcu_read_lock() around it. Since Lorenzo's mmdrop_async() change, the
failure path only queues the mmdrop, so nothing heavy runs inside the
caller's RCU section. If vma_start_read() later stops dropping RCU on
failure, the nested rcu_read_lock() is no longer needed.

Converting bpf_iter_task_vma_find_next() to it removes the open-coded
retry loop. A debugfs microbenchmark of just the lookup and locking,
locking every VMA of a process in turn (one-page VMAs, so the worst
case), on an i7-14700, median of 5 runs:

 VMAs     before     after
  523      31 us     17 us
 5023     343 us    197 us
50023    3740 us   2272 us

That is 68 -> 39 ns per VMA at 5023 VMAs.

I could send just those two patches (mm + bpf), with no MGLRU changes.

>
> Another point to be cautious of here is that a pure-VMA lock walk of VMAs=
 is
> very fiddly - you control nothing about what the _other_ VMAs are doing
> i.e. have no stability on that, so you may observe unexpected things in a
> traversal.
>
> Suren has written a lot about this into the VMA lock work around /proc/$p=
id/maps
> (in both comments and commit msgs and what is asserted in self tests) so =
I
> suggest having a look at that code in the meantime to assess what would n=
eed to
> be taken into account in this approach.

Understood. I'll go through the /proc/$pid/maps work and its selftests
first. Before posting anything for MGLRU again, I'll write down which
concurrent VMA changes the walk can see and how it handles each one.

--=20
Thanks,
Chuanhua
