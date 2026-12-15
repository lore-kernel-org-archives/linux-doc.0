Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297907;
	b=jAaQ+XUkZtuh5gAa5IwOfR+hEVJ2pph4NaCfGBSPUlONwfYo9xJ8zwEuNZuWDGGq+l7Q
	 GMsHCrSJTp+LgIZ833/HMxYpySXcaaJxmL02vJz9m3YAM8pdRHSEkt0FMYpUy01ljNxZc
	 7ihP4JDPYmT9yDWYwRYcMpvJCa0wQuIq4fIYpcAMQ6oh73/HAMu60tuuInpqgB7mXrKw3
	 PDttIr0DVFSXKkQUgtNbLBQKhQAK/cXq00OkNmjROd05tnPpR8iAiWxmgLA35h8s7fIhu
	 xNdalO4B7STOo7LXxeAH6nFOLNgweVIiVEyaJ7PAAYQm5FJUJXGWDbYLFkgXzXGuTUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
	b=uSOr57t9IYJZoHouk/8Z7M9k0DMPGcV5y9Bb9eOxXCfy0hnaBAtHKKJUOIGAoMFNO3/D
	 zw07DENksV5stPNg7Itxc4Rjez8Z16v5+J8W0jvdsNOaESBpUOQSf9HBJG9UrnqR7R74M
	 2xpfpvc9u0weL7YdQpAaiGrBxAuhKB7AuoSI+laiAAWMz9IEXDLtRGQFzwOlx8YPnt3Fy
	 mDSzse+CTRy9XWy9kaflhqjy3px/4RfcLoUQ0pLAhZ/5U+YgQIf6nCVjb4NgsuEvh5AXD
	 94V3JZU8h0S2RJLLAexWzeaOdifYYYE9rGx+rXALgHMsYqyaWFHHWXyhUJf5USuaqEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OevrB2qz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF378606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 01:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF378606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OevrB2qz
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b033c5a4bbso326771fa.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 17:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297904; cv=none;
        d=google.com; s=arc-20260327;
        b=M4rCX6+XGBZSb33cGv9rB+AmHLNOvyqpJjqZCKJ1cSChEnwgm2wmNKrqL/54voG3rW
         +MrmvzvNkGUQ36v9sUc+JVUTcmDHsMuoq9i/p/tR6qWxCrEKE4hDRRAc8Zn4DKaUFvPr
         Ye01I/aRJXJlp70qhky6sU7Tolr4aRM6AzvLR6sBVLBahYCRYhcvEjSOFBBWx7gwaKoU
         wd3QEOMuoKbIkE0dscNLDTYPNumCBVEwHsmHobwY/qmqYOxEUuOT1A/ZK018jecSmsCI
         oCknfp58d2LEeHePcp5z3rKci3du7MXA3645U1zKCkVZlfW4jK5o5d1czHFRlGgIu5uz
         gg8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        fh=ifFusYilrwhxhLpiLaGqSIo7cpIb0BwYLG0OEgRnEl4=;
        b=lCynmk5qQsbSY3lfXcda2xNZUPHH1P920H5i/htP++MCEVQaiFx44/SukPkb/DRj0k
         20WB4J6KRtETo8VexSGkyvlOlxWVbbEztK8gInfyWS0nVQueuL4TtTtWRAJDaSvvDLhp
         jHBg0Nnrw/MvWHfdFOU/RJHEhwNSj51Sk2wQXDR662h/efk6QL3+Y6iUlZoWHfbngjZ7
         +Kj/SeJVPuIDQ1XnjawtiAotlEJaRQdsrTjQJNaN1Nia7U8XDXPQmZ6U4IWNdxiATKKD
         zPY45X4JeK0SwaV/J+vA5VrLHDVs537F7hCeR6dmXWDVx3Trcf+Irm6Uvo7pi6zIoM4X
         erjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297904; x=1797902704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        b=OevrB2qz+9QvOjCs4KaXXh53fDQn4kn1eecay039muF1do3LasyRbTP1hOns55tlU1
         mi1z2tAoGcIXLgsFgkfnDu/s0YexG81Ow8d/hP/Q7YMxJ4IFQjdKHkdOXsBxP4yoaRfG
         vxnG9yeuK27xfxDXLq4A8R1JImti1Wn6XZoWPy4X4qIA2tqZD4P9vbCVxHFIsiyXDgpl
         1hIFJ8AIfGl9g6TLXxeNxIb7E5vps55IvFdDdPwpk4gb4CUZImewonC8e3lowBNzPYzV
         CAuZwSC9TLHU+BRsp9qylZakTgzD5GNbJw8fblO/7DLZO/DJYz7iXmOoYAlLRMF8YWGg
         TeKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297904; x=1797902704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcKuEZqOEPegD/ByyScpdp8IaB3NejWAgbR1lTMAe6Y=;
        b=OUSk62N3Y5/qnJZIkOz25HDaCw7LQQHWUEx2edlZxlQpLcHCqTZEM5BY1D8Niun4yz
         9mAD/ypNsgJwP9oAUBXISi3tUMUKFPsEUxSc+eN+sptrqKNynfC48BdoN5JSgNOEBwb8
         b05TGmppvzrdwsfDTDH8kQT4GwHTGoKynMYxUWlnGI/NjJwocJ32WRYu4o26B+PZW97/
         pQEXz0UxEHhe95IHfaLQ6he/t2XTTP9QvAvuLD13Qg3Ivlnjeal064RdG93vxOORPCAo
         QTJKjb+bEq/pBFoUolvRuyb2O93rXTBu/jv68Uuv1LiOm1fvKQ3+AbDn5jFA/CXP+f0Q
         nEHg==
X-Forwarded-Encrypted: i=1; AL+hErH31i7f073JQ2kmr0xpxk0Yinn/IGsXDXZTBmVJdaMY1hWqlfQrh58/oXQS7v8aEOfBQCsVm+prIaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHpdVadN2yU0Dp8hwWuZjJ+4Gwk7e9whO9zwpZrUd9FYI+xAMo
	bpiu9gV1mdSfLVAEY9gv4VVPZ98PofYRaQDjgA7q9vqJttYgLXTlMS2dxDEO5stVcMTjbSv9NXx
	UikDwovecPXaT1lRFV9sxc8QkkCJOeGk=
X-Gm-Gg: AZFdTZeoFVV5BOxbzu2ALRmUFU4/fH/XyqfGB1f1f9Hmovwo11klAgGv1nnD2uLUm4M
	0DmNz3KShMxpoEni1naF3FAw+mZ0rzHgQXhuzRR0upavkC08JCUBuijG6cog50K0o0jW49Y7nX2
	q6Wyq8Wq/K/+A9E/65vtxSV1nYQc01a+D7Ac0af8VWkWoUvO8MHPY/dLyDjfUhRgclWUuDqhHP5
	hA+4Gy6MVIxIeys8eyPIlt8BuLgZmE9MQ56iERnYW8l2tHAYRPWTlxU/NBG0MerRBhy3/OFfMAk
	2+MTiX/gx8dyNKWFC74ezFev/GVLNntgQ5zOtRLUX/tmusF70yhcGIiAmLrKK+kfdZAEK/4FEDg
	gt0R0LC8aZDjzvCBdvg5+JMHFvJdjjhg/FL3mwE2xvhl6qUZ1jMx8OIMDMBk=
X-Received: by 2002:a05:6512:b8c:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c53efd530amr244653e87.1.1797297903755; Mon, 14 Dec 2026
 17:25:03 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-4-surenb@google.com>
 <ax_k8ttX9QFZuWpX@gremlin> <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
In-Reply-To: <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:24:51 +0800
X-Gm-Features: Aa3M54oIG0OwjOZhqBbGzzw3QiMIWWDT7ky8kgw43RWp7g-BbVYQAYN9SmOze7k
Message-ID: <CAD0eUraxC-naXcJZJ5G9-1MgwtOtqFLsNFt_nRA4mkgHo=vcqg@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
To: Suren Baghdasaryan <surenb@google.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, akpm@linux-foundation.org, david@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:38=E2=80=AFAM Suren Baghdasaryan <surenb@google.=
com> wrote:
>
> On Mon, Dec 14, 2026 at 4:55=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel=
.org> wrote:
> >
> > On Sun, Dec 13, 2026 at 06:21:24PM -0800, Suren Baghdasaryan wrote:
> > > The BPF task_vma iterator cannot use lock_next_vma() because it can
> > > be called from contexts which must not sleep and which might have
> > > interrupted a holder of the mmap lock, so it cannot fall back to that
> > > lock.
> > >
> > > bpf_iter_task_vma_find_next() therefore reimplements the lookup witho=
ut
> > > the fallback, by walking the VMA tree under RCU, remembering the boun=
ds of
> > > the VMA it found and then looking it up again by address with
> > > lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does n=
ot
> > > hold a lock on, has to step by PAGE_SIZE when those turn out to be st=
ale,
> > > and has none of the checks lock_next_vma() performs to avoid missing
> > > VMAs when the address space is modified concurrently.
> > >
> > > Provide trylock_next_vma(), which is lock_next_vma() without
> > > the fallback. It never drops the RCU read lock. Where lock_next_vma()
> > > would take the mmap lock it returns an error instead:
> > > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> > >   iterator left at that VMA so that the caller can skip it using the
> > >   new vma_rcu_iter_last_end();
> > > - -EAGAIN if the VMA tree changed during the lookup and it should be
> > >   repeated.
> > >
> > > lock_next_vma() is now a wrapper around it which adds the mmap lock
> > > fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> > > is now called before the RCU read lock is dropped when falling back,
> > > rather than after. This is safe, vma_start_read() does the same
> > > (calls vma_refcount_put()) on its own error paths.
> > >
> > > Convert the BPF task_vma iterator. It keeps its policy of skipping VM=
As
> > > it cannot lock, but now takes the end of the skipped VMA from the VMA
> > > tree instead of from the unlocked VMA, and retries the lookup instead=
 of
> > > returning a VMA when one might have been missed.

With Lorenzo's comments addressed, this looks good to me, and the
iterator is faster too. I timed the lookup and locking in
bpf_iter_task_vma_find_next() before and after this patch, with a
debugfs benchmark that runs copies of both versions back to back in
one kernel, over a task with one-page VMAs (the worst case). On an
Intel Core i7-14700 (turbo on, pinned to a P-core), the median of 24
runs over 8 boots, [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, it is -41% to -44%. This is on mm-unstable
13d1ec07c560 rather than your base; the code being measured
(kernel/bpf/task_iter.c and the lookup in mm/mmap_lock.c) is the
same in both. The BPF task_vma selftests pass.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>

> > >
> > > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > > ---
> > >  include/linux/mmap_lock.h | 12 ++++++++
> > >  kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
> > >  mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++------=
--
> > >  3 files changed, 87 insertions(+), 45 deletions(-)
> > >
> > > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > > index e42f391a8ab7..cd5cf930c457 100644
> > > --- a/include/linux/mmap_lock.h
> > > +++ b/include/linux/mmap_lock.h
> > > @@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_=
rcu_iter *rvmi,
> > >   */
> > >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > >                                    unsigned long from_addr);
> > > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                     unsigned long from_addr);
> > > +
> > > +/*
> > > + * The end of the range occupied by the VMA the iterator looked at l=
ast. Meant
> > > + * for skipping a VMA which trylock_next_vma() could not lock.
> > > + */
> >
> > Should be a kdoc if we're exposing this as part of the API.
>
> Ack.
>
> >
> > > +static inline unsigned long
> > > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > > +{
> > > +     return rvmi->vmi->mas.last + 1;
> > > +}
> > >
> > >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> > >  {
> > > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > > index 2ee7b3b3c10b..202c715b7a2a 100644
> > > --- a/kernel/bpf/task_iter.c
> > > +++ b/kernel/bpf/task_iter.c
> > > @@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bp=
f_iter_task_vma *it,
> > >  /*
> > >   * Find and lock the next VMA at or after data->next_addr.
> > >   *
> > > - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the V=
MA
> > > - * containing a given address but cannot iterate. An RCU-protected
> > > - * maple tree walk with vma_next() (mas_find) is needed first to loc=
ate
> > > - * the next VMA's vm_start across any gap.
> > > + * This can be called from contexts which cannot sleep and which mig=
ht have
> > > + * interrupted a holder of the mmap lock, so lock_next_vma() with it=
s
> > > + * mmap lock fallback is not an option. Use trylock_next_vma() and d=
eal
> > > + * with its failures here instead:
> >
> > I think we don't need to talk about what function was considered and re=
jected,
> > that made more sense when BPF rolled its own, but now they'll be using =
an API we
> > provide I don't think it's really necessary.
>
> Ack.
>
> >
> > >   *
> > > - * Between the RCU walk and the lock, the VMA may be removed, shrunk=
,
> > > - * or write-locked. On failure, advance past it using vm_end from th=
e
> > > - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall bac=
k
> > > - * to PAGE_SIZE advancement to guarantee forward progress.
> > > + * - If the address space changed under the lookup (-EAGAIN), look a=
gain. This
> > > + *   only repeats for as long as VMAs in the range keep changing.
> > > + *
> > > + * - If the VMA cannot be locked because it is write-locked or has t=
oo many
> > > + *   readers, we cannot wait for it, so skip it. The end of the VMA =
is taken
> > > + *   from the VMA tree rather than from the VMA itself, which is not=
 stable
> > > + *   without the lock, and is always above next_addr, so this is gua=
ranteed to
> > > + *   make forward progress.
> >
> > Good to make that explicit!
> >
> > >   */
> > >  static struct vm_area_struct *
> > >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data=
)
> > >  {
> > >       struct vm_area_struct *vma;
> > > +     struct vma_rcu_iter rvmi;
> > >       struct vma_iterator vmi;
> > > -     unsigned long start, end;
> > >
> > > -retry:
> > > +repeat:
> >
> > Nit, but this feels like an unnecessary rename?
>
> Oh, missed this after refactoring the code several times. Will remove.
>
> >
> > >       rcu_read_lock();
> > > -     vma_iter_init(&vmi, data->mm, data->next_addr);
> > > -     vma =3D vma_next(&vmi);
> > > -     if (!vma) {
> > > -             rcu_read_unlock();
> > > -             return NULL;
> > > -     }
> > > -     start =3D vma->vm_start;
> > > -     end =3D vma->vm_end;
> > > +     vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> > > +     vma =3D trylock_next_vma(&rvmi, data->next_addr);
> > >       rcu_read_unlock();
> > >
> > > -     vma =3D lock_vma_under_rcu(data->mm, start);
> > > -     if (!vma) {
> > > -             if (end <=3D data->next_addr)
> > > -                     data->next_addr +=3D PAGE_SIZE;
> > > -             else
> > > -                     data->next_addr =3D end;
> > > -             goto retry;
> > > -     }
> > > +     if (IS_ERR(vma)) {
> > > +             /* Skip the VMA if it can't be locked. */
> > > +             if (PTR_ERR(vma) !=3D -EAGAIN)
> > > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi=
);
> > >
> > > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > > -             data->next_addr +=3D PAGE_SIZE;
> > > -             vma_end_read(vma);
> > > -             goto retry;
> > > +             goto repeat;
> > >       }
> > >
> > >       return vma;
> > > @@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_tas=
k_vma_next(struct bpf_iter_task_v
> > >       /*
> > >        * The verifier only trusts vm_mm and vm_file (see
> > >        * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a referen=
ce
> > > -      * on vm_file; vm_mm is already correct because lock_vma_under_=
rcu()
> > > -      * verifies vma->vm_mm =3D=3D mm. All other pointers are untrus=
ted by
> > > +      * on vm_file; vm_mm is already correct because taking the VMA =
read
> > > +      * lock verifies vma->vm_mm =3D=3D mm. All other pointers are u=
ntrusted by
> > >        * the verifier and left as-is.
> > >        */
> > >       if (snap->vm_file)
> > > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > > index 83dda71b59c4..259fa11d96b0 100644
> > > --- a/mm/mmap_lock.c
> > > +++ b/mm/mmap_lock.c
> > > @@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const =
struct vma_rcu_iter *rvmi,
> > >              !vma_range_is_empty(rvmi->mm, from, to);
> > >  }
> > >
> > > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > > -                                  unsigned long from_addr)
> > > +/**
> > > + * trylock_next_vma() - Read-lock the next VMA without falling back =
to
> > > + * the mmap lock.
> > > + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> > > + * @from_addr: the address to continue from, normally the end of the=
 previously
> > > + *             returned VMA
> > > + *
> > > + * Finds the first VMA which ends above @from_addr and read-locks it=
, confirming
> > > + * that no VMA between @from_addr and the returned one could have be=
en missed
> > > + * due to concurrent modification of the address space.
> > > + *
> > > + * Never sleeps and never takes the mmap lock, so it is usable where
> > > + * lock_next_vma() is not. In exchange the caller has to deal with t=
he
> > > + * cases which that function resolves by taking the mmap lock.
> > > + *
> > > + * Context: The RCU read lock must be held.
> > > + *
> > > + * Return: The read-locked VMA, NULL if there are no more VMAs, or
> > > + *
> >
> > Unnecessary blank line? :)
>
> Ack.
>
> >
> > > + * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVE=
RFLOW) if it
> > > + * has too many readers. The iterator is left at that VMA, so the ca=
ller may
> > > + * skip it by continuing from vma_rcu_iter_last_end().
> > > + *
> > > + * ERR_PTR(-EAGAIN) if the address space changed during the lookup i=
n a way
> > > + * which could have made it miss a VMA. The caller should repeat the=
 call.
> > > + */
> >
> > Yeah, again I really don't love ERR_PTR(), it's just begging for people=
 to screw
> > it up.
> >
> > I know lock_next_vma() already does this, and actually I'd love to see =
an
> > additional patch in the series address this for that too, but can we ju=
st have
> > this return an error code, and provide an output parameter?
> >
> > Like:
> >
> >         int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from=
_addr,
> >                         struct vm_area_struct **vma);
> >
> >         int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long f=
rom_addr,
> >                         struct vm_area_struct **vma);
>
> Sure, will change.
>
> >
> > > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                     unsigned long from_addr)
> > >  {
> > >       struct mm_struct *mm =3D rvmi->mm;
> > >       struct vma_iterator *vmi =3D rvmi->vmi;
> > > @@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >       }
> > >       vma =3D vma_next(vmi);
> > >       if (!vma) {
> > > -             /* No reason to fallback if nothing left in range. */
> > > +             /* We are done if there is nothing left in the range. *=
/
> > >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULO=
NG_MAX))
> > >                       return NULL;
> > >
> > > -             goto fallback;
> > > +             return ERR_PTR(-EAGAIN);
> > >       }
> > >
> > >       vma =3D vma_start_read(mm, vma);
> > > @@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >                       goto retry;
> > >               }
> > >
> > > -             goto fallback;
> > > +             return vma;
> > >       }
> > >
> > >       /* Verify the vma is not behind the last search position. */
> > > -     if (unlikely(from_addr >=3D vma->vm_end))
> > > -             goto fallback;
> > > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > > +             vma_end_read(vma);
> > > +             return ERR_PTR(-EAGAIN);
> > > +     }
> > >
> > >       /*
> > >        * vma can be ahead of the last search position but we need to =
verify
> > > @@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma=
_rcu_iter *rvmi,
> > >        * not be there.
> > >        */
> > >       if (from_addr < vma->vm_start &&
> > > -         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_star=
t - 1))
> > > -             goto fallback;
> > > +         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_star=
t - 1)) {
> > > +             vma_end_read(vma);
> > > +             return ERR_PTR(-EAGAIN);
> > > +     }
> > >
> > >       return vma;
> > > +}
> > > +
> > > +struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > > +                                  unsigned long from_addr)
> > > +{
> > > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > > +     struct vm_area_struct *vma;
> > >
> > > -fallback:
> > > +     vma =3D trylock_next_vma(rvmi, from_addr);
> > > +     if (!IS_ERR(vma))
> > > +             return vma;
> > > +
> > > +     /* Wait for the writers to finish by taking the mmap lock. */
> > >       rcu_read_unlock();
> > > -     if (!IS_ERR_OR_NULL(vma))
> > > -             vma_end_read(vma);
> > > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > > +     vma =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr)=
;
> > >       rcu_read_lock();
> > >       /* Reinitialize the iterator after re-entering rcu read section=
 */
> > >       vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end=
);
> > > --
> > > 2.56.1.987.g2ec0ab4260-goog
> > >
> >
> > --
> > Cheers, Lorenzo



--
Thanks,
Chuanhua
