Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796185222;
	b=24Jpe4Ict13FDt6ASBVpQ2HiU2iicwbwkZ1KeU56OIQAUvHsloWdByPfKxUEo9q0mCcf
	 7IWlZkZdSOAS4ruD/hVJNfS0CWDAkuVwo33hlGUbRRWP+nso+MNaf8tkF1QzThscBiIq5
	 a/xWm5wCMg9Qe8nJM4rfXLZ+SClbREUnAlwVU3+DlpBjP7hUn1dgEiZ1jUYnueUa6lKOI
	 03NeVaVU68namoZdfttMVrH3yVnkIvQSj/sPG8r5lVklLrM8FAYgt8ZTm8TQuTrRTfH2x
	 u0wgektpsUi4vwtW+uKTnmHRg8TiSU9EMmihonqoJ4gsjKn61pk9N/RWAb+z9agYnTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
	b=aYDP61LRXM15anO3SgTfUHSTCM0pxSTSqscJ32SaRbHwTMBRH4QYfWMjGnr/bhYfomvA
	 TFwTbnJp9PZAY1LPY+ZJujzuNUmdbYRj2T8PU23zqkrpdbvyBmy5A4uqj079+z6yvo7cW
	 LWBGirFn3M5VWuqXqUsEjfb3v4bfXYCViXc7XZQ11jYKJVk+VY9G2cRLmAjWCXc98vTE2
	 8PLSzqRpLDuqgvLZrcWokjSqEN66nq+/B4cjgHzt42HbGz3IvC1DzGoLEZbo6mPfMhYHL
	 aYVaTmUbRteiW1yAWA51a3tfDa13jahYY4lsyFLEUyywPt0qsvc3F5AISTjdlq2sSMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3NTBkTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC2C606A332
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 04:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC2C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3NTBkTe
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1080870e87.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 20:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796185220; cv=none;
        d=google.com; s=arc-20260327;
        b=TwPewWa3hOkICOsq0Brt8fVwMbrl0kFuxIFq/hPmgRObJTG2AznTgNTnKnhuD+sKoo
         tWBcrVnaGmExf/iBxgVaXKOfVVPAUGvdnkas0Fa4PJj0QYH6yG4e6TGsWTQ4s8amOzhv
         vnfbV3zeLZ3Jx0r7mgdmQTiIT85klkZF7kReO1bzXILdnwyo5zJ2h9kAiQhbdMiXoZGf
         ef46lGXbcc2WwI17RMEem4dBuCm7c664E0zLqcKpYTHK9c0iRcnwBvbqTOGCNmWxd5Vt
         zQe9Z7Sxh20nmrR/UuAcWbxhLjzGd8DUuovqTT3Cc9zJJfGH6Rdhudu0eBsGZOGpLDjm
         qP8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        fh=SLxLzxbCZrPa3/hv5uEljVdf12q18PngpI2Fqnmb8go=;
        b=XJzUrfe1PHmVsZoKRYEM8xJ5z68KRT6BJAr4bpFrTELZVggvjrny/p1/VIpueNRCRt
         J03Om7PkvNtJpNXQQLNhyEwIul1vpY4v6LcV0AHNxhnJ8l/S9fO0EypX/iHMdwVqFRbJ
         UDp4gNyiuMZMG6RiC7Pa/JUw2z3QCWaKNbI15JSgZPBr5l7NN/QjyqxLPmkoiNol821b
         L1niCarXEKjb9j7UmuUl3bt30c9Zgn5nxGG7awM5BTCgI6YHnqZDUGhvNOj50rit3CrS
         mPQ9GreFEi0sRJ5KY6/iLTgH8NeCcyZNcVsZ8upN+6y1D9emXcBDfwQ4U30U8o7JbZSN
         1RHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796185220; x=1796790020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        b=O3NTBkTergiRe+2Nyns/Cbd0YNwdrn1W7zYO9mQKy+qvJ2yfsi/6eaUvr1nBVVXxRU
         t4gXPeUwk0U/qANcXJpZSqEvqjekVsqqgIjVf6U5DkBfp0avkceB2X5Q/sx2ut7vGAa2
         TtLV/dez+9teJhu3lvuFnABQwbA1ThIxgpDK/iBPPUmOov9Mll9gAbnvkwRmFsafDKHB
         MVh2e/65DXsy1hUCIg6JceOcKDLF9qH9DoxWiijq73EkBQjKbd4ixrwQJHDVJqZL5prJ
         Sr0Vm9n4jhIWNuCJjr/UJVOcQ6wgYWX0joXn0l9DJ3Wx0453FGLe7XU7A6NnTavhtShu
         GeFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185220; x=1796790020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GR3JwPIR4ysAYHWA7dZJx3NDOh0RT8eXMHG6tNH5rk=;
        b=QjS87m5ezDJhBmtilP+bLBgivT8Pe1IX42GJvsjHvytDhlRxTgoceYxOIhAYh4dnVS
         AA9f93gXHTL7n2Dcwx/GK/J8ubHOLf/4d5GzNb98SOB9gFErGV+6AJzTu5STFuNzAf8n
         ifxA1Kv+/urWK/OxeLGybZ1k97epwVzC95Suf6aUKWh87k4m38DBJP0uOGttOV51Kmsq
         6Yk1vfiKxGWP5iW5nvA3ewmkIVqDGRT/U7x06+Wr/L/Hu4bpMIESg8PuFB9zOpv99VdY
         wziQXgXzr5VoLoNAvZrBG0yxOnzEvntBvOlLNb1kB5LzndqgBZ7MtG76DyM3vJSgBRrV
         ZvfA==
X-Forwarded-Encrypted: i=1; AL+hErEVrzTLQnTD/keb/UDQ5GWWJonltFACbJWGMT5ApU3ZY4bA/AT3wBdYBKzfw3PqgOlJ+kqfNtDczTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s3WTUIceFOFSCADifYt1kE+5Yp3I/MQeSu85fiGHd7bxrxtP3
	l8p/P6XwmUP4m8BZyizu6nAd0homnPMqoofLyZ/edHtU3uNg/08JMrU4yfnwMW/JunVdT1yfWE0
	3DHaJZ+TH6Ll/Elh/X2wGPDOkOfkk/wA=
X-Gm-Gg: AZFdTZdDbxFaI8I4AWSMFLdIQwJRx2xt1E8QtA01HwlV2NIMx9i9Q5F4EvLaCRegr4/
	rbYT1Qi0pIQV0K94WcGO4A6Dm0xvzyC8JiqqOQ/wZr21FBW0s0YfhOoN5F9Y4t6aEdDInWyZTeW
	5o1Z1HDU4gOyQD5D2zXT7wUMeCbTcEYGlHbWQxi4JfSYMTYna12QXSDL3FuBjXSUXaGsCvc5cH6
	NRkuftjzUO+eUgqqruSc5rjOMaW8Cx7JGg0wiB87H6k2XakhvAPxjDKWYz7SzJSEg5fhoBQYTEq
	7XefR+7yUAF6r4RSVnmHRu054cp8SuuU+/qgEoIz1uHb2/+BcF+FWXO+7v+glNmgl3JEDqjtyRi
	vWYzuJyI9VAFONJAL8nlyq7c8tna3z5pTNCUblVJV5Bg5rebyhowS0pkV1TM=
X-Received: by 2002:a05:6512:12c7:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c1bc6bf385mr13713829e87.2.1796185219773; Tue, 01 Dec 2026
 20:20:19 -0800 (PST)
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
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com> <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
In-Reply-To: <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 12:20:07 +0800
X-Gm-Features: Aa3M54rMyx9TqNgZTwExZ7zJMGFN9-zr7Im5GrBJyJm5LEsz9PpW29yDYOD9TOg
Message-ID: <CAD0eUrbPkMoe+yf5-zGQq1QF1cibN-8ARDv4g+9gLjgrkaj-6g@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: Suren Baghdasaryan <surenb@google.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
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

On Wed, Dec 2, 2026 at 10:50=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gmail=
.com> wrote:
> >
> >
> >
> > Lorenzo Stoakes (ARM) <ljs@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=881=E6=97=A5=E5=91=A8=E4=BA=8C 21:24=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> NAK. You're not doing this. Any of it, sorry.
> >
> >
> > Understood, and thanks for taking the time to reply.
> >
> >>
> >> On Tue, Dec 01, 2026 at 09:11:31PM +0800, Chuanhua Han wrote:
> >> > A later patch makes the MGLRU aging walk lock VMAs one at a time ins=
tead
> >> > of holding mmap_lock for the whole mm. The walk only tries to read-l=
ock
> >> > each VMA it finds under RCU, and skips the VMA if its lock is held f=
or
> >> > write, rather than waiting for the writer. It does so in two places:
> >>
> >> No.
> >>
> >> >
> >> >  - While iterating the VMA tree under RCU.
> >> >
> >> >  - While holding a PTE lock, inside the RCU read side critical secti=
on
> >> >    of pte_offset_map(), to hand the VMA lock off to the next VMA in
> >> >    the same PTE table without dropping the PTE lock. Waiting there
> >> >    could deadlock: a writer such as mprotect() takes the PTE lock
> >> >    after the VMA write lock.
> >> >
> >>
> >> No.
> >>
> >> > vma_start_read() does not fit the second place, and is awkward in th=
e
> >> > first. When it fails, it leaves the RCU read side critical section,
> >> > which the PTE table mapped by pte_offset_map() depends on, and the
> >> > iteration has to look the next VMA up again. If the VMA has been
> >> > recycled for another mm, it also mmdrop()s that mm, and __mmdrop() i=
s
> >> > heavy enough that vma_start_read() already defers it until after RCU=
;
> >> > it should not run under a PTE lock either. lock_vma_under_rcu() and
> >> > lock_next_vma() build on vma_start_read() and, on failure, retry or
> >> > fall back to mmap_lock. The walk cannot open code the locking, which
> >> > relies on helpers private to mm/mmap_lock.c.
> >>
> >> NO.
> >>
> >> >
> >> > Move the body of vma_start_read() into __vma_start_read(), which sta=
ys
> >> > in the RCU read side critical section and returns the other mm throu=
gh
> >> > @drop_mm instead of dropping it, and rebuild vma_start_read() on top
> >> > of it with the same behavior.
> >>
> >> No.
> >>
> >> >
> >> > Add vma_start_read_rcu() on top of __vma_start_read(). It returns NU=
LL
> >> > both when the VMA cannot be locked and when it is detached, since th=
e
> >> > walk skips it either way. The caller mmdrop()s the mm returned in
> >> > @drop_mm after dropping its spinlocks and leaving RCU, and, as with
> >> > any VMA found under RCU, checks that the locked VMA still covers the
> >> > range it expects.
> >>
> >> No.
> >>
> >> >
> >> > No functional change.
> >>
> >> Not true, you're creating a brand new API and expecting VMA maintainer=
s to
> >> maintain it indefinitely.
> >
> >
> > Yes, it does add a new API.
> >
> >>
> >> Also to give you free review time.
> >>
> >> >
> >> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> >>
> >> No thanks.
> >>
> >> As VMA co-maintainer let me just make this simple - I am not intereste=
d in
> >> changes like this from unknown people, at all. Sorry.
> >>
> >> LLMs have changed the landscape. Do smaller changes first. I have no
> >> confidence you understand any of it.
> >
> >
> > I did use an AI assistant for this series and should have said so, sorr=
y. I'll start with smaller MGLRU patches.
> >
> > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > phones, so I'd still like to fix that at some point. If the MGLRU
> > maintainers have a preferred direction, I'm happy to hear it.
>
> I looked ahead at what you are doing later in the patchset and yeah,
> that's definitely not something I'm comfortable with. Lockless VMA
> walks are quite complex, just look at the lock_next_vma()
> implementation. Speaking of which, from a quick look at your
> walk_trylock_next_vma(), I think it might have been much easier to add
> an option for lock_next_vma() to not fall back to mmap_lock, which I
> think would have been enough to fit your usecase. I didn't spend much
> time exploring that direction but it might be a much simpler change.

Thanks, that does look much simpler. Something like this?

    struct vma_rcu_iter {
        ...
        bool no_fallback;  /* return -EBUSY, never take mmap_lock */
    };

    lock_next_vma():
        if (!vma) {
            if (rvmi->no_fallback || !may_have_skipped(...))
                return NULL;
            ...
        }
        next =3D vma_iter_end(vmi);
        vma =3D vma_start_read(mm, vma);
        ...
    fallback:
        if (rvmi->no_fallback) {
            rcu_read_lock();
            vma_iter_set(vmi, next);  /* caller skips this VMA */
            return ERR_PTR(-EBUSY);
        }
        ...

The walk would then skip a VMA on -EBUSY and go on from its end.

>
> Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> recently changed vma_start_read() to use mmdrop_async(), so that
> "mmdrop() is a heavy operation" thing does not apply anymore.
>
> [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-1-=
257f99f551de@kernel.org/

Thanks, I missed that. With it and the option above, patch 1 would
not be needed at all.

>
> >
> > Thanks,
> > Chuanhua



--=20
Thanks,
Chuanhua
