Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798070373;
	b=CpnetNK/tiXsIKHSURpmh5kKVZkeTkd+4BO4VB5uLLYnckzF79O/ZHmX8HpBDGxsaERw
	 7WWcuzlDpLK/1b0s9fr1RqbMQf7Xz1yvgjUpAP+NCS0OEyDiN4mC1pKiUfibVG4luZWWs
	 RZxzBngWJM0mNDCkaCqhNKufTONkrGsQtGY7f8Kfrk5GMH9/UZZphd9n47qIzOy+4WqTo
	 FnW0d7fpoSCKh1aq6MgABh5DrpAS0XBHsQyLOFULmU4LKR70vKKkCb1oNXR0MBB20pF9w
	 ToqB7qg9IOA0Sq6ECQ52IBB4SOddF6cxy38W4/Z8kPq4VXN0T8Z1ohhWPPJsZNDD8Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
	b=yFYf7OhyhXdph8YmQpaWp/hYtSSC0FqKttvB5uyrpo1pE7oEujGj1LV1nYYkdRscdT2A
	 DP3RG/y+qSsiOSJfk/0TR3pKewpe3ZLybN9YQZ5VBpkNqlu1zGGvyA8NO7Yw4Fb/iR7nu
	 paEjC8P/pndVpdDE7lgYBYKX8xEKlaSDXXBCl3VcmksjePsn9UVYVX0zCrzJbmN40X/Go
	 FbPApnXfEaGzkEsY+saIsP3ZN+d5DfwC9dDbUMNYRm9aflGpeTkVrPGEUQztBxfDxik1P
	 IYSf5CY7+ywJ27I5rQB1D6SdI//hQUG3mGoeZnc/yoEaDDyJ10tnqga8w5vRzd/V/2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw+j35tu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF4B606A31F
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw+j35tu
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560713a86a8so704041cf.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 15:59:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798070372; cv=none;
        d=google.com; s=arc-20260327;
        b=KPzZEvEguTFx48yhUWcPNiNqsif7OF825Vn1AJMSR6EpjDBnfp/4mdyWER9nWyKxB3
         ZT68UCAb8Btbvg6ac1fcFVUvg+Cc/px0Xjvg6kqEZy4oi2egGLQJZeg5DOzwv9Fbt8Ny
         KY1lxAB+HpxzfRqX85cv1YP0B6hqvj0RjUT5qkSMz6cxP2rqXur5MCxRYRLV5tkqaS/W
         bsG3ylqDaQs4jZ4G8mU8EcBCvVyFkyyg/P2cDCcve9jaDoJqMNeMWL8nSzsTErcDlVs7
         vovymnrKxOT2DCVS3VByWZGT0Bh9NsbUIb/nRKB7JhV5cafMIi0AjG7K4Jt8dCTYdXeC
         /LLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        fh=iwy4QrC0lZB5f63/wFfVBqyS4M23+psfGLey4pfTLdE=;
        b=idQV4xiycQFXGRNffG3cH12QOw+B5lRIpYEboO2UZ6IQhRU/bKxKLU37QnidXf40L7
         TPwAeGdZdFuKBBBVGUoZJkfnO2YT9Nn+1iQwd+jYDw+T3ST7p12wSQyGqoZXrLN1Y8rU
         yqqNc9ttJBfDQqHFuB6EeX4jJorBFZs+A3GaniGsBWujx6N3j+4Up0KGrUjTP7nvqgFL
         xzvMOSoZo334AiOwh6eaPS+dMTzrRSLjcKtxMfZFq3RCcWyOwPucYe/J3+sqowiK8RVL
         we0MNhF00bdZxlEK1JBEv4/CgV9JKNQM+4Psyc9Kr6ADq2eiHlT1vS38JRKTc+Xpjr+s
         1xtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798070372; x=1798675172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=Yw+j35tuBfsVKQDe5yx9gnc75WY7wm1GHRXar50S44FOCJNYSYwHsqoR1SW0ZDNz8m
         sO7hBzy9NbzdARzN9LLoAkvJPc6pnD5BXypEdUQyavLwKcDXsyDhJzikL+TF1TG737jN
         mSI9A19D8bf6lK8SxjSngGF9Rh0ISMFOOgGEh9Sa/e7fPcm0BwvoiWKKwhQkbv1YbOC1
         U77EJpy0NzaoS7tu5/OHx7W7XnnQcYMiOu+Xoa1dbfXJQDFk2zY2p+rkZpEK4fug5QCD
         iU7nkWetu20sVhrPckwGSA8x1ZU+V08M998fQvPkBOTMwT8uEJEUQ8iRc1b3uTbTxPuo
         fe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070372; x=1798675172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=wW1PqlPaeFT6kbvLmJWzSkBGat7BKuvvFB1Ag/0FSfstprnYTs7X2UReZ89D1E+3ej
         3HRuorLKhivgdrfAvKWlXlFH0xVxdvxo3Ug9dKMjLhWTF9I+lJyj9qSYDYAO65P+THm5
         75cm521SoUenTnObHDUFxdBZlL1Wn4/WzaYEjeVIji+swSjCK2Opf7d8crjpVx4It0zg
         4VMb4ByoZ4nztgjAITE0QnoqTpt/TkJeLSduq2ztl7CcKrq/Ax7UOkj+Lz8norn0cZ4q
         Zrf6Ab2mPyg5A+Em5Okn2gcU/JyJF1BAq28V8U0bnvHhZ6mv5EVwQiwxR9Tm+6re5hBo
         QgJQ==
X-Forwarded-Encrypted: i=1; AL+hErFIjRNiLx62PEuYsuRPPvGF6UZQGzzWusMTiWJP4uCuKT+DROHm2hsOMuZZJzy85NXiXJhbaQJfkcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz7gbyzhudtolhOonejKoH/pDN/caDzROhJ61oEiCNT7V7FCeC
	1cD9ymcU5KYRVrvAUMP0v5P9pDg6+qzWiyFiJ1mdXyBXj3+rgHvY2Xi8hinRU8VlDDC8QbyFidQ
	70qnPJBvuhobbbtbEqquc+1vi1FKUSxM+b7eJTu+g
X-Gm-Gg: AZFdTZdkoY/sv8v/7+cGOiBwVVzGCipUpjRuFrffAATVfpgnwv1lbpZtMJYhBuskXqK
	lXS/uljzkzgkz/ka8bpdnajJLy0aLC2oFnaVxvOSAl8axWKQlY03AvG21H59levG4SF7GP1UtpF
	1xZSvgI6I9gJuDDNOv6YnJS4WhT4ALOiIs9fFZ3NuHY4mvh/1bKs9gKJUoR5R2w48LSsOfaubK+
	8JRgHlPE5Qrud7APFrf2qpWt9+R387ru+HeFFkjG4MlP72Q2uDuksOqteRki7cbuAuRaiqD8aAh
	kqr0CagjqGUYyH3jzd0ujEMK0ZH3JR9KyO+gw0UzCPLzw4Orpii3PfajAa8kloGMhRZSSsDb9L1
	Zo5PpihOP8fUsCTvUgSiQKM+L+bGd5oaHxiRy2zOZDK05mavGmRZFYnOIqXVwHSVB8oLkpRzBSQ
	d24gUBX3voLheAaOYWe4T8P/8KOu7rpiIaR4a8Np4zFoGn6Q6IlstwyvF0yFF3jEN4CIrYvg==
X-Received: by 2002:a05:622a:90f:b0:560:81cc:bd97 with SMTP id
 d75a77b69052e-5608d6101famr30005071cf.3.1798070371660; Wed, 23 Dec 2026
 15:59:31 -0800 (PST)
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
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
 <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com> <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
In-Reply-To: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:59:19 -0800
X-Gm-Features: Aa3M54oGPfm8uQCokBIZPB0BKTwzdjsLfEbf9Mn0fDW8UnmIfdBZ7z4Am0GUzqU
Message-ID: <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Barry Song <baohua@kernel.org>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Kairui Song <ryncsn@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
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

On Wed, Dec 23, 2026 at 3:42=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmai=
l.com> wrote:
> >
> [...]
> >
> > >
> > > Another detail that seems very fragile in this series is walking the
> > > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > > this way anywhere else and I think that conceptually doing this is
> > > wrong. You explain why it is safe today with regards to exit_mmap()
> > > path but this sounds like a side-effect of the current implementation
> > > and could easily break.
> >
> > I don't want to keep relying on that ordering in exit_mmap() either.
> > mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> > prevent MGLRU reclaim from pinning address space"): a walker preempted
> > in the middle of an mm shouldn't hold up exit_mmap() of a killed
> > process, and pinning mm_users for a whole round brings that back. The
> > current way avoids it by keeping the tree alive through a locked VMA,
> > but Sashiko already found a data race there: exit_mmap() clears
> > MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> > walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
> >
> > Both ways have a cost. I'd rather not go back to pinning mm_users for
> > the whole round, so if there is another way to keep the tree valid,
> > that would be better. Otherwise, would pinning it for the round be
> > acceptable? I'll rework this once we agree.
>
> I guess we could do two things here:
>
> 1. Pin mm_users for each round rather than the entire mm walk.
> 2. Check if the mm is going away while scanning PTEs and stop aging
>    early.
>
> We already do something similar in reclaim:
>
> https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/
>
> It checks mm_users and check_stable_address_space() to avoid
> reclaiming anon folios that are about to be freed.
>
> MMF_UNSTABLE is set quite late in __oom_reap_task_mm().

Why do you think it's late? MMF_UNSTABLE is set at the beginning of
__oom_reap_task_mm(), before walking the VMA tree and zapping VMA
ranges. So, effectively before the address space is freed. What did I
miss?

> Since false positives are fine for aging, can we check
> SIGNAL_GROUP_EXIT instead, like we do in __task_will_free_mem()?
>
> Something like this, with RCU held and mm_users pinned:
>
> static bool mm_likely_exiting(struct mm_struct *mm)
> {
> #ifdef CONFIG_MEMCG
>     struct task_struct *task =3D rcu_dereference(mm->owner);
>
>     if (!task || (READ_ONCE(task->signal->flags) & SIGNAL_GROUP_EXIT))
>         return true;
> #endif
>     return atomic_read(&mm->mm_users) =3D=3D 1;
> }
>
> Thanks,
> Barry
