Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029645;
	b=K5/3N18zWkQPDoNF7EVzzHJ+fGjIB3necxJVqPGMbFDlKhmC6lWhTeXliPoqip2YrwX0
	 dixKD3UMZ+G4iv+1jZP57gkCIQJp7L8/Dvd23vU8hI+MsrwnLzNgnhF3i3WMGxXm8BGUa
	 FktnacVi+TTafn1zagK5xtmk9aMorN+1Uq3136Akj5qiV4Y+WFgtOZj3RhsiWkghaOg0Z
	 47dlUYQ3WxFI1eJ9sFzamgGoxsUpbxez6p3+QsXer8nmypOvF+cC0e4yUGd32IaP3VU1j
	 uRRciov3jxLddvfCCrp5+4olbYPrgJ+WYP7WZsjzh5VF5llBOIUQ6SZT5N6BbBLxeIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
	b=qAXPtTz/fD+obrx0paOxpZ6arjHN3zvtnF+rX6oKXwDmY8XgTVUFjmGHU3C1RkArouUo
	 KUwCQWn2WOw9cug1kFVczDA+r7y/9Zw9mHO10QqdlBUx3xglPqPbTJ5gW/O4xwY10IhLx
	 l0DIj/kNRhy5YjQpT2dJYf4ITcBcEwvz1Ru0bkD0Ol+bBNr7LZlUceeH20z3Smh9fyBzL
	 VDJcEH9/epMYmlylPvBRYigq7UuHtvMT5TxuGrE0bdje8gcMj2irO2WIsbmk2sWLw6D4h
	 fbmdSjST+FJZ8vRAz5fnC8cmQYVi/axTX85FtYt2jhyo1FRdaekSjzd344Le78KgsCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avbBz5X3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415EC606A31F
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 12:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avbBz5X3
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bca9e73e93so1551771fa.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 04:40:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798029643; cv=none;
        d=google.com; s=arc-20260327;
        b=fcSkTrMTa0hxkdNkXWp8O5JR1xrS4/Z1TfJXDjOUO0/kwSdayQOejQdWnp9FFecwMp
         7+nW76FGOmDjckBRjJcBY1UpN6YuBdOG3PbdsujzdANNenPJMzDXuF1s++zSegFm3hBs
         aFuaFqUy9mTbZV3Ud07+21WIOax01zRKAB/hXPmhj8pzhc2Pm4ZOZ1ESa36MTot2JON9
         JTqHrYF/OjlAHevJMIfMp7ziU8brQ6cT9ZTZPpnWGVVJ6YJeQbaFkIUrWcSEjPRPJmNu
         XnjNUHvgUjpjTwyouCs92E4bWe5sCimZg2IfmmiAlULenyzu+taOHdhP8rnI23l3u7gG
         yjLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        fh=T0D2Z2xj7Mm2qjQHzsPwQ55jxPrVT8CNqusb3pequIw=;
        b=D4IHZRLx6TWSVOK/uXv2VNZVaMD2pkfjesXItD44Ua9DgpwkQCTjUrs2hPl0YyzRoy
         AhrLlOu075v+0VOU94Uj0nYaALSpgX60lPoHdbyg8jAlChsibpRyYgwB6HO8pkzPVzJb
         0S11zxSsdLto0LZUPnn+cfjWu/oy70o+HOv7Z1TZqZPODfDS1afNXjx9m2JlhT7Otkj6
         ldmA2vnNwv8JFMcsaa65/ZQ722/t7u+XI9G6lhP0csXlM3jKmXnpsKmamLDXuT8D1L5F
         U/lxneH1xX8G22sqwvv0l4ivQrpMTJX3OcD+MyWyHQHiCsehY5lFQfl+3c3W7Gcg7FcW
         5cig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029643; x=1798634443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=avbBz5X3ksWnQrV+U+JJiCU1bnqYX7OTs8c5aLi2+R2yJIIaSSMU3/LSGpZIXvCST2
         cacTIWy2vAnVfuWvS1+Hbs0gLMrPHl1CMQhlEG0J3diCaMu2bPmfVhf7fI9if053+3Gh
         Isc6YgI8cC4OMjOIBN8f3Sr7Wsxs4B1gWOhCkJgMYM1OA4IgG7emS9YaV/Zx+ZBkxPqn
         8OGulFLq6+XKcZSOetmwChrNh5yAIAous/RQHCcJpQvktn3GRMWVKpbneoyKyugGYaZK
         j8xZ0kM6K0VcAlHuspa+fCSNzp8Hz2YR1Uz3UbuZvNSA+wx0QMnrb//dGL6wAIPgSPe3
         6bCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029643; x=1798634443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=sahLQfoDIpeHX2atD7ioxLIwoxuZreLGsWO08NANDiaBkdwnqZiJsc+uoMu6zgsqAT
         inTipAwp444W4YpHNhPIENFb9p6NHyyONTBcziXv0Q6F+e2l4eGXuG/+bir18z/oTxu2
         VE0WlayU7XePr2p6cD1UF2wavgA8gbl50mw99etoqgDQrbX3QpiF1YzLhybgYxLYp1Ij
         KJQM0V/4HC/TBGeV7FH7XDkjDEvCyUMbGB7nup6XLs6u42XWh4sY9K/Db/eg7HptFVEr
         8WDRNPEDRKF4vE0ZTfwPccOfmEE+sQHzZeRilNqVYMv09HThE6WIBhXyk+FtpC987hrB
         +y5Q==
X-Forwarded-Encrypted: i=1; AL+hErGV0kVkyKnbvjjZtc/mpFASMFOecAK1MPikg+LBNLJ5xejyyLOMuSdQ5C+n2hWJV/0HWyPv/ki6lyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG32nkA7uGil+s1eT3qqQJa/BPXEAyRfBe7/N1sXFXmikaB0t91
	0QgAd6l+iuqQZ8pRQdfzzYV1Upa15mFJNi+JGD6OWxyQQyWQPBaWhoa1A2pntZiofB1luEU/Nin
	waDZVUHyuVc85Qal7S/MyB7rBzTObRtQ=
X-Gm-Gg: AZFdTZeLL48CbG/eJHrYqnvL8ar2qQ+HJp/b8fCUNcRD8h8owQqeqPTUIhwr0SD3CSb
	GerL9CY/PeBrTHZRzcmspdCmL3EX0cfwyVCbRyzh4qJoGfiF+pGfVs1OuiC89likOiwKx3fCu5A
	8443+4fy8mf0MXw1Lg8Lt78aRql7ZnaV2nAErSX74qoqxHpozTRfU51Mpi5iU5RUCla6OqSlqJ9
	T3qO4NT2g8zdhcpbgzZh9SAk5rjgquXIIOXEb6C5RGFxiVlKphaBjTo7ReXUrWuS6c+DzBj5a2n
	RTwBssw2ggTvtjQj0clbEuETB1tpZKrC11Xz9tM0LdKS2Y1nKJx95C8Kk2F4IJGf84MJyQp7C1s
	uFkyIuDX/azdJYhvs6cTf1HCnB34yBoQVLabmskoqvl79E+WAhRGCnTFY4yOFdtEGgTi1ymku0D
	2EYvh3
X-Received: by 2002:a05:6512:3d94:b0:5c3:9d9a:1b64 with SMTP id
 2adb3069b0e04-5c5a3d2b0b9mr1577661e87.5.1798029643039; Wed, 23 Dec 2026
 04:40:43 -0800 (PST)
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
In-Reply-To: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
From: Chuanhua Han <hanchuanhua802@gmail.com>
Date: Wed, 23 Dec 2026 20:40:31 +0800
X-Gm-Features: Aa3M54pImJa-RbY01eXC2EQS07q0a2bFbnBL3vr8FwrDTkqOdz7OXW7oIqSkMV4
Message-ID: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Suren Baghdasaryan <surenb@google.com>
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

On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
> Sorry for the delay. I went over the patchset and I'm also not happy
> with the amount of custom code used to walk the VMAs under VMA locks.
> We do such walks in other places with the difference that they fall
> back to mmap_lock while in here we just trylock. Have you tried making
> the fallback versus trylock behavior an attribute of the walk and
> reusing the same mechanism?

I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
making the fallback-vs-trylock behavior an attribute of the walk, but
I'm fine with trying to reuse the existing mechanism instead of MGLRU
having its own lookup. Aging has a few requirements of its own, though:
it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
the next VMA before dropping the current one when moving within a page
table, and it needs mm_users pinned while it walks (that's the part you
commented on below). I can see which of these fit in the shared walk and
which should stay in MGLRU. If you have a preferred API shape, I'm happy
to work with it.

>
> Another detail that seems very fragile in this series is walking the
> VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> this way anywhere else and I think that conceptually doing this is
> wrong. You explain why it is safe today with regards to exit_mmap()
> path but this sounds like a side-effect of the current implementation
> and could easily break.

I don't want to keep relying on that ordering in exit_mmap() either.
mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
prevent MGLRU reclaim from pinning address space"): a walker preempted
in the middle of an mm shouldn't hold up exit_mmap() of a killed
process, and pinning mm_users for a whole round brings that back. The
current way avoids it by keeping the tree alive through a locked VMA,
but Sashiko already found a data race there: exit_mmap() clears
MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.

Both ways have a cost. I'd rather not go back to pinning mm_users for
the whole round, so if there is another way to keep the tree valid,
that would be better. Otherwise, would pinning it for the round be
acceptable? I'll rework this once we agree.

>
> While looking at the series I also realized that trylock_next_vma()
> should have an end parameter so that we don't lock a VMA past our
> search range and then realize that we overshot only after the fact.
> I'll incorporate that in the next version.

Yes, that would help.

--=20
Thanks,
Chuanhua
