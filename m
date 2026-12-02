Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216888;
	b=YZoyFazUUt4AP5VDbSzKsmQdS6cLBKIshq74v3LEfIiqLSgREUeHJNpDbHdUrJdO8tkz
	 qyWNxYvVtrS+cwXrb5y9PloVve9cv9OeDVzYimG8bhBnUCCp6GM6FeFxBa3/xBxHP0eh8
	 Fcs3q/Md6FTeWbENxpO5DVksRdWshcnubqXhTwnx0zVSEG9R9BghgMZUw4m1adRR9Hmvj
	 bx5pSy4jjsIP8ALOM4BHU+8UIL7wSYZr15fAxMh8LcuPIYd+ClSRigN74nmmDG0RFPMkx
	 tkRqJ1b3KGVgjlXaRpvoF14xTlz41X/o7Fjk1XpZrkYO+OtsDzIfMuGQ/TxbMg2CNlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
	b=sn9DQ/wjjJ/nd1FlBzjN0pp/LEhq8b5KSrvLu2ebcv6HwmjOxfHevdrKXLLcbjhpbDf0
	 jGWhRHM5Lq5g5sJ67HwB4Bm6iXk+En4/bTZV8wVOrr6F8PYJSI1nPgT9qRHoxy+yw9fjP
	 3NdYAKtV4l7qJ0CduCLqvG9vsdGXQ4yFEwZ/tuYFFXUARlrl9Xb+qDlXMwHmHP8NBgoFV
	 divGrqbtC+r+3G9l0ayeaRMTSQmtaTL0KG04xn/Jv31VeYSS9tba0nYFyhMspoVJLi1Lu
	 7TxamFXQ5iohrma/ruQjumxrJH61SV6JDRb7mdZFkNYZFkVIKaiFEQsXoEYPw4Mo2JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjcMh6kZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4945D606A31A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 13:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4945D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjcMh6kZ
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adef2bf7acso10222381fa.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 05:08:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216886; cv=none;
        d=google.com; s=arc-20260327;
        b=ovd4T41+DesjymIawgyXJA5sc5e3xID9BVup/kE0G1IWrw01pZH47MPAymgBuycVJn
         Lr+6XrI9WD/z7RpSWj4dfdMWrAYr9IrvPw5eKg0w+kDy6JNLCb7sBoAJl8RMJ6ooxG3q
         A9dfRSvgHvMWQkjoUX4O/iIgj+q5ETqItYktNbAma68hVOMUPYCfUqGaBgzSImuwXGG9
         oWuSNstH8AzZijoL40Tn8fUMwTMxo5bdc9QnDamzsPccS3SOBCMRQyBjtdH6z1nWz5sr
         4tRhNIdX50GfH5AkpFOrdcA785gPzk5DsBMbmJk8ir7smtMXzCj+koCSCpVZ00gR4AW9
         9R/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        fh=GbG3kV3KXQuO8sx5gOEuIQUJPxbYEWz3YWVLNONlYtk=;
        b=ZK6XHCyysSwolH6rIoPsTyoeJfR4JvBYrWGCR+KhDFwHL3/HSmnvulFo8h6T+LScQF
         weBhwydWmPhc5WUq8FX0FW68tqWC9NXOCT3jK7AJj4mY2wto8gAPCKeH5eYBSzdWM0X4
         QkhvcpnifDe61YctjE+0KtXBIjOiayY4kRV5eB91hj3RQy+BnSqFb9m7I3O1Nr3LbEtP
         h8JcQ8H9F/9Ck2i/dbtCLanjxPfwBKhHxpcT58JmXnkhXmHm5GPLHCwZumdExW/VT9rd
         ESrV9zENCHnG52L0D/+YKcXU9PhdJE95GzMVIFNtWrQuNZ2OcRr5J9EXri/QsXUdA+jA
         2dOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216886; x=1796821686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=tjcMh6kZzT/Blep9t3+FZQVqtnLzwhT6hLjUNRO0CY/4DxQKN+/zkRKpUQzFWTA07J
         2diKVL20g+kFOjNjlmVBcaLaCcK6PvGQctZFxUzrSZPUHkUFz5ELq0Jfjj7tx540F8Jj
         exNKufmp4bvHutRyZNzW26wvaXmMgarPaCQ0mXUydKRHQfx0W8yqrVFqBRXO7aSJCYH8
         UCV8SH/jXWPDDARAD7wGTEiTx58X8sprfjvJTb7yFXu+jXENpQCUbhrspr2w40WIA9zn
         J+sW5zAQ20cDcyxczUP4Zc5/CKOVKLeXRo/k61n+YGIQkmooeQ3Fhiy4tvZpVAnNafm6
         Nb6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216886; x=1796821686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=LijFyp/xzXDTWkna3du8gcMGNUym6UpCuAPiX9zd//Ns+2mw1BNzGM3iDyLkrLci9Q
         QHMkGeFA2hqMPp7zKqqHxHPS6JvYPxRZnENBgdcJxr22nuxrANHW+CIBYB+tRAFg09KV
         vAMWd+DK8bT3cJqURGYt3sdwBSwBmT6bET8ul65qdR+AIx1CrO1w1xVaJK+vgBziatWU
         uavTx9rGp/rXDx25O7L+z1XUN3pfm6fT2w5B+ztsoQdYSjSNXP6iuTkVBmOYNul3T/KP
         811VX4BugJcd25S2SyYtBWfqiWqJuWjIJc7k+ceCNWm0l/FPwjfj3SMrfZV2hafheeZ1
         JlOw==
X-Forwarded-Encrypted: i=1; AL+hErHBwhy7RKusYfyOLTUwjahVHS40mRxrThFlJ3D6/UuFU5vSOBxsZn0hGul8Rde1HOfBK2rWwL98SC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FDqXXOHEuUh6opcl1yWYUEdZlID3TrJpyY2Tq82fN37Tp/gDJ
	U8CKJKEUVZOL5oiBz2F65E6r1Vv4IJzamyF0Bh2iPbGzQ4DeGa1/DWuQc+OoifFHyujfHBo95IQ
	9Qz+JeBuEs3ZZTzvbOKlmgfcpnUtGw44=
X-Gm-Gg: AZFdTZcKseVZDOwdcL1p4E+f3NbTjAxAdv5qRgeC+UDXlmbvP68hH3ykuw0VyF85iQy
	VP++m3qSv+DR7WZ5G/BGqpdBAJs9Ndx36Yccf8VQLlgvV/v5MjmGSv0i3tKZh3wmBaJijXLRBCN
	9AST7VMxy5COmHAfkqwpZGSYS4RlEXOyluv0rJNUozwX+idnE6+7d8TpPOpeXJjiOGaTpob9tgi
	N0nyM02UMvhtSzTCSpa++RgqFc+v7OqT/DFEZEFF8J+rMhGMPARvVmhYd4+m5V4aB0eaF6hdOTY
	a115RnDOo2Vr/6tsIIVJ6mziU9Wxpksd7jRaMkT4yQQICRvgysKY/+1Fvxm8O1u+qhB5dCY+RiV
	UDf8U1QGaIaQmZFB2e12sGKH6RnrtJ01MtaXoXXhHA0uQ7heHdzrg3tRkBJLi
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr15539336e87.2.1796216886238; Wed, 02 Dec 2026
 05:08:06 -0800 (PST)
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
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin>
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
 <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com> <aw_fpcuaRgHvMhpW@gremlin>
In-Reply-To: <aw_fpcuaRgHvMhpW@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 21:07:54 +0800
X-Gm-Features: Aa3M54pKFq-i8VHyZ33I95TsT0V9TiVzLNJK2Uuz0AP9CLaNQPxD3-Glb8mIL-4
Message-ID: <CAD0eUrbLY_Jq7QX+c8Qd71tW6RiaX20KaDnVHhCYRoTyhhtSWA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:10=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Tue, Dec 01, 2026 at 06:49:55PM -0800, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gma=
il.com> wrote:
> > > I did use an AI assistant for this series and should have said so, so=
rry. I'll start with smaller MGLRU patches.
>
> Thank you, I appreciate your candour!
>
> > >
> > > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > > phones, so I'd still like to fix that at some point. If the MGLRU
> > > maintainers have a preferred direction, I'm happy to hear it.
> >
> > I looked ahead at what you are doing later in the patchset and yeah,
> > that's definitely not something I'm comfortable with. Lockless VMA
> > walks are quite complex, just look at the lock_next_vma()
> > implementation. Speaking of which, from a quick look at your
> > walk_trylock_next_vma(), I think it might have been much easier to add
> > an option for lock_next_vma() to not fall back to mmap_lock, which I
> > think would have been enough to fit your usecase. I didn't spend much
> > time exploring that direction but it might be a much simpler change.
>
> Yeah I agree making a version of lock_next_vma() that doesn't fallback ma=
kes
> sense, but I think best way is to model it on the BPF user, i.e. replace =
the
> open-coded work there with a variant that permits it.
>
> Then obviously others who have a use for it can do so.
>
> Maybe try_lock_next_vma(), since lock_next_vma() is trying to guarantee a=
 lock
> either way?

Makes sense, thanks. It will take me some time to get this right and
measure it, though.

There are two things I need to check for the MGLRU walk. In the RFC,
the walk skips VMAs that it doesn't want by their flags under RCU,
before taking the VMA lock. It also moves to the next VMA while
holding a PTE lock, so that lookup needs to stay cheap. I'll see
whether a try_lock_next_vma() that works for BPF can cover both.

>
> >
> > Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> > recently changed vma_start_read() to use mmdrop_async(), so that
> > "mmdrop() is a heavy operation" thing does not apply anymore.
>
> Yup :)
>
> >
> > [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-=
1-257f99f551de@kernel.org/
>
> --
> Cheers, Lorenzo



--=20
Thanks,
Chuanhua
