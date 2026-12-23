Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798068885;
	b=uqmMV65Yly0HawncTgCngkTt8JAr+YfQhwut79SmjRaaC4iq4+/PGvJDQ9Yb1UDeLKeu
	 9GpDG3DU7Z6OgU1O3DcVwZ8ygGkJHouWX00oprnM3Piqo8O1/cPQdx3yXRn3wRZbbOm+o
	 dye+/gdJwb9cS5Vi3ymfId03D+eztq9LNaGSVLIFgreA2cRJgKBaj7hyPk6CHMWuFJkAi
	 fvfoB/faDsq8q3fE6DRtaa5bntWqKhVgym7TTcH2aL1GSPRdyvE8GqJIuawPu8QelnXH6
	 /xfSd/ahW1Cx9zDqpHfM8nR0zL11wiNKOIoJezbjsDxOym53/gvrFMNyO6psBH3e1EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
	b=M4NaoyGvHdqmvHLwC5IptJCJH/MbN1hCE9kvbVK7WHidcJwfDm3ZEuOfU1kP6moo8NEC
	 5Xob4dB5S7JcDGqNh21Erj92zfJq3zsMLOk7VvunSphMfe15GkwbzNSgOGPNtXPha7cgx
	 Ycbk78g1bdg9m29yYMg55Kucq0Utgih+gHq0jC8ixwN8WrZ1sfNpuxKFbsFswwN83Q/qc
	 um0M/088gWY9aZScZ64pv0v+iVUpAHpqd0w1PmA+pGlnODostl8PK0hQpuVqH8ewM+QM3
	 87t+hidt2SKVyPUXUgyUHmEDIeS7SMjC5JtG8GBzftSFXBarC9MYcqihtY2vfJkMO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cjeSsCuL;
	arc=fail smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB2606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cjeSsCuL
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-560713a86a8so700671cf.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 15:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798068884; cv=none;
        d=google.com; s=arc-20260327;
        b=kokxRobHeJlWhIgIb3/WCcrvqpF2f/XsbZdF70LRIYsjx4o/CVdQo9GOnDXvkt4ZZI
         uxFXr68VhGIq5j62xGdgiF4c7xhIbf5VsodOSA7KqP4sN2YtI2csEj02sSX7Hw3FNziy
         dMFxapbsIhlnPgi6Qk5W6lMQiprIsHgS8F/1uw+mOgoft1QJprAu0LP1ug9k4lggl/Ax
         iKckeD1nwN7sAiqZvrTo8LR8dpiKq57EyV3fncQwUVMTcpW5L0xoEK/8Pajs3FMF+Ctr
         6vvO0hMurq1xmGM3OkRpj3Lmlwaw1/pilGwGr4sPBpcULbv2Mdvbl5VKSYKfqwZrp4uA
         PQRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        fh=vUPBnjuD7AywZ/Wu1T4HFVk7tK6EBkikZnLD4AkmFn0=;
        b=QEfKnWhEVBaXdCHGBzwzAiF2rrj6EbrBtx++FbOkhTE4Wsm3ujyksNK7v/iCJPj98C
         qrc2RpiBA+NhW8TliqNlWLwjnWPpl2Ja0yjORBv/UcZipdsMZaXrx9/SqZOmjAIPgAbr
         3loCK+Wm2pvtpytUz+7A6H06CCEpEktDiBxGYdRBJPayuyWRZPvK1njmcQ6atZDQ2TqY
         KPMzCyEEa/0igattrH90EKW0FM0L3iCb4uks0ToJpucpHeUT/6I2h6YQ27VbwKG+8Axx
         Kot9g+PjHCsYIApAfra3elEBlVnCVs+aqpaje1MUXfAnvhwO/FjUFB2xG2k6Dir3G8+p
         xUBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798068884; x=1798673684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=cjeSsCuLRnCKP+wE6l2n173VomzcbFP338p7OKpF6Cz9v8wy648VKAMGjv9JEHf3Za
         yQkR0JoW4tZ+OHJFCUUiPgAqw450u63SzcaZn/6YaWXDxYe3GnSr9Ziceh1UrXCWDhP5
         h48gsk9o3XOgwgbOg5u/jC2q5CUXyq6W+JesQJIJT1wJKiwucLA48g8WjAPJ8gw+Yx0t
         WX8dctPZGXM/t0iI2pXNGU96kb4+AKcSTwdckubWs9lZqpCw9xGdj/J2soVJ63slAgj7
         QggwfAyWCyvmXXeBnpjNGFncYRaM/HMCcS3tj75Ctlc7+rTQW+jWyYV7qKB2XC5jwZWP
         K4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068884; x=1798673684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=Z1WNLGESdWpFbieYUvvyldVWdMn47smDDrcKJua2QZ4oEUYmBEq1uELVOwEDXVAuRr
         Fb1Ek3fcxcg0z+VB7/YD+LZS6GYp0nrte4MkWHUESc0OfI/finpjI0azkjgBP0GuiKKQ
         nB/fkvPQJ2y3sH5FRACCt/uhZAYrBVkZlFfAuTDe/ftVm9+c8xRmwZJ7StIhhzkTrgHC
         8sesKkUo/iVbB/kF1bwbj0vtSUA5YQ3TdE+rFnvI/VO20kzYEDgjeQUAWFsQd1akIXfR
         ugbBMB8oZ1Wh/rlTB+tss5oXrLc3Ckvt8R5CruzIjobilseGoGOTyTin4/JysxdkERnq
         7rBw==
X-Forwarded-Encrypted: i=1; AL+hErFJfiLAEN5RHHadCxPfev/Elcx3RwurlUsMnK+boOTmkUl2nlWLZ2G5w/lnByHMljljmS7QFKVs9c4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyfnKMBD+Suf7kfWfU6Zq7S6GxabbGgoM+3U9Al+xVHWuKPoZj
	AtcOHrJJZ89eyTYuQXO/u6JBuE393VNBZT6n69GoNRCQkyOSKkuvhNDZwRXjG7Ys+hP/sSuoDQP
	QmPqbRvBgk4z7TRYaBFzCyvL+N2zSz4dGyNiEp3xw
X-Gm-Gg: AZFdTZfm5GAuKICyJofOsQkWjrmtzUJ3YmqLCFcBtkemeXbHgRzQ4NVrZHuzqfhe6Ci
	W1zSx3P3BEzvK2bCwNXsi1CiONMo8+LP78MSjnWKv1xRGJ84C0CitogleCWscELZwu4WZMTZx5a
	jq+Q3c6cv+mWRZp4NxK62yhK66io+TXKdWSBFNwDGFBdSXV7wm/S2j5zPIGXYKr3Wk4JRaO0698
	1YeiC8WsEjDDiUhj9d7vR5dkjVPR7Wyx/YnAM0www0AKAVWzelbPPzyC5CXGhBdpAMxlPRGb/8F
	24jUZogiKR07gAeCWmSCrr1rBtbbVIQn8+u2Te547jxMd4eztK3BnlrQqF6INcR91KCV6I+0F0D
	J3uSQ1auEYK5T9Xy0uurKhc9bKNQHt/vW1kMzJbNm5wk86InC+hNKmlrF5J1oJqW4m3mCqsXSNI
	g1lybe/cjPOKXtM1L1RS+5vJKafgex4OmhVVfNnR9fEZHcXyze
X-Received: by 2002:a05:622a:8ca:b0:55e:acdd:e93e with SMTP id
 d75a77b69052e-5608d71bcadmr29071121cf.8.1798068883315; Wed, 23 Dec 2026
 15:34:43 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com> <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
In-Reply-To: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:34:31 -0800
X-Gm-Features: Aa3M54quxBJovtjRzbxCWU_U7lVdH1QRtvKply18zUw-RdNDDZrr9j3G-VNvmQ4
Message-ID: <CAJuCfpFcYBU_AZouxZEbd=E6V2_sCUBK-po0ztfFbi=gyETUuQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:40=E2=80=AFAM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
> On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> > Sorry for the delay. I went over the patchset and I'm also not happy
> > with the amount of custom code used to walk the VMAs under VMA locks.
> > We do such walks in other places with the difference that they fall
> > back to mmap_lock while in here we just trylock. Have you tried making
> > the fallback versus trylock behavior an attribute of the walk and
> > reusing the same mechanism?
>
> I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
> making the fallback-vs-trylock behavior an attribute of the walk, but
> I'm fine with trying to reuse the existing mechanism instead of MGLRU
> having its own lookup. Aging has a few requirements of its own, though:
> it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
> the next VMA before dropping the current one when moving within a page
> table, and it needs mm_users pinned while it walks (that's the part you
> commented on below). I can see which of these fit in the shared walk and
> which should stay in MGLRU. If you have a preferred API shape, I'm happy
> to work with it.

Yeah, I know it's not straight-forward. Maybe this VMA tree walking
API can have callbacks for cases when the VMA lock is acquired and
contended to do custom things like unlocking the previous VMA on
success or skipping on contention. My preference (obviously) would be
one configurable API that can be reused in MGLRU reclaim, in
procfs/maps|smaps|smaps_rollup and BPF VMA tree walks and anywhere
else we want to do such walks.

>
> >
> > Another detail that seems very fragile in this series is walking the
> > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > this way anywhere else and I think that conceptually doing this is
> > wrong. You explain why it is safe today with regards to exit_mmap()
> > path but this sounds like a side-effect of the current implementation
> > and could easily break.
>
> I don't want to keep relying on that ordering in exit_mmap() either.
> mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> prevent MGLRU reclaim from pinning address space"): a walker preempted
> in the middle of an mm shouldn't hold up exit_mmap() of a killed
> process, and pinning mm_users for a whole round brings that back. The
> current way avoids it by keeping the tree alive through a locked VMA,
> but Sashiko already found a data race there: exit_mmap() clears
> MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
>
> Both ways have a cost. I'd rather not go back to pinning mm_users for
> the whole round, so if there is another way to keep the tree valid,
> that would be better. Otherwise, would pinning it for the round be
> acceptable? I'll rework this once we agree.

Hmm. Before your change we are holding mmap_read_lock while walking
the tree and that is the syncronization mechanism with exit_mmap().
When you remove it, new races emerge that we must contend with. I
understand the reasons you want to drop both mm_users and mmap_lock
but then you need to provide a clear and explicit synchronization with
exit_mmap().

>
> >
> > While looking at the series I also realized that trylock_next_vma()
> > should have an end parameter so that we don't lock a VMA past our
> > search range and then realize that we overshot only after the fact.
> > I'll incorporate that in the next version.
>
> Yes, that would help.

I'll try to post a new revision tonight or tomorrow. Sorry for the
delay, it's crunch time here before holidays :/

>
> --
> Thanks,
> Chuanhua
