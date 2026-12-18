Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611667;
	b=m6OkwHWht7lYY3I9yhzxTTR7tPGsuEQiJc4HMAXDadSWfHaI6dpkzptf90w8cYxflP2+
	 CdHfiOFD7cCqKTwxD2jxGWz7sHJVf6HWJZOpm+hi/oWEWIF49F1+ue5LSjKYvKBp3Z9ON
	 zaSmhF1vH5X54rcdmevDxviyIZf2pjQFk0DZbJl0QGeaUhDIca5+Qa//8qiBe7GhvGXOH
	 No9tUJdiTbzt0Ai40U4lcG68MSx90Nu4t+8G+bpaC885U+8nR6X5ssDP4LApMurhFO4yf
	 yfbMurdGwuWBdnFMaDXSDdhxuYS0dMgTL+ud0M4aaoc3kQLDNF0uxLK3lf9+DW5/glg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
	b=RixyJyFB4IRvJzVtTPj1YksQF5eU+0szhQFCgKNYLYNw4k+8qBjNoDSHZaCxNrLUvYx5
	 szBD26M4YEgDqoUZdajwtG7hfnjCe9lZW62UyjGagzrWXgBqnrgyaBIaHLdEgNUNXtEcQ
	 2eSLfvGtZH+et06Ft9PcLI2vsg8UB5RhKENbq7tzrMX7y+b5Jg/MU+Si1kQye3PmXgsNX
	 Fb4tM+yG33osPD2opA6Nm6UhP7QBtbyKOrcZDEELlhHMC3FLvw6xzAWUg56I3x8mfM1W4
	 L5O2UwT5NntMO73ElbyWfi5AlLpC9JX0ey8yT/b2BI/jVg9hoAsd7/KU3QUQORybrpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50944606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50944606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso23031cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 08:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611666; cv=none;
        d=google.com; s=arc-20260327;
        b=XBZF0rnj9BTXE9+NxGdlnLcviK0IKYkucNcPSCkxYgtAS2BKv+THoHS4tMg3JRTtAm
         5szZideyhOZYuvnz/MGM//Nx887wSuNehBPCgSDAjjqQipKyNFCRNmxNquEpY/AxLp/G
         AzX/be+/iB1NnFtIt3by2VkH3Yq3tplCdwvQX97myUntPcclnW7hnwU6WFk/b+gjxeRL
         uF0rJ9/8WTsRez3PQGrS9lm/042eeHtiefiD8FffHinokhvvX+SLxl/qQbbcxVQmzAfA
         2U8sIo2h0e3NSNULHPSZT4H7dhM6J/vHbS3ZUIJhSmDER/syvZCefACZsECMH12o2yXa
         0ZBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        fh=QP68/AA2u03W4pFQeFZFgL+aovsgOnIMK7yHZiVdMtU=;
        b=Fk6PTGVR/JKub4S74lQmX/MKejLU3WNRuI7QN2/xZbOPWTA3P0lIER3Bfl1ClnG9x5
         MSmrr9+GD4B9kN/JPm2AcOxxUEYYPzulv1DFU/VEDrm10Z3QTwY1eFX+THKuUwgLrfca
         2FojRfUyniIZynDTVKYcYLd3XBYIVFqSYkoInkWvxmfGAYcq9RByUcySjxKKJIO1caIZ
         tC7j61e/o6+MBoi8qHoKWTVV5lKaFnbCVXI6SSdwJi72V22XGLVxWSaTOgZL/4254rQc
         UAyXXuaiygbsBAgQHZywyHsKIKENQZzdvY2X7EVO4Vo4G4t1Sp5U8BPgMmklv3oOEdKg
         kOUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611666; x=1798216466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=ZHcCL9+uxxss1af2lgVG1kkYzOtmbqKRw0MQkSF9jVbL2PrYBovYShZz+iN+tYxy8+
         1jcqzll+itAp99FUuavnIa7Rsv7NDNm0Bt5F2IKDaHoU9O1QOZei9IXBnPO8fT2kbO7S
         mlhxyBjRRk+r/fiy742OmVgPvCzbpNaZhlx3ML3rkjCSOSUBZCo/nr+io0R3RrUKy+U1
         MVe6RAFMI/MKvtzPpKEGzc4lb0VeeHKHg95Fa9DW1VU1szwvCRRafgp3q6abfZD1q1KR
         6p/3jF8WjT/edyM3mNmz3biREDGvQMwoCC4eDAnc9rWVdJjMvdczgVCxP1oo182mKC83
         QKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611666; x=1798216466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=0NS8WI3oc+KQCqPFRH8W62QF7CIO8SQ+RmfRJ5OrLEs0gRECHy79knwv5V8j2wPRDd
         vDCdBfzyOE8I/f87ewbrL8TApMmZi0y1JCxJPfrl48Qn5WnbFDu92vFF0knbxr4KuSh9
         TaEvnzlZFu5mQP2b1M2l07Pik1Gp1c1ssIJGL2oWbXioIhf7b/0UWZgYv+4bN/DGXWIn
         CsuvMeEeBSKGpGTFi6+Jmc9ew9QTHukrmwAJDs9jUcFdlI0WfXESldvmFS3LBNLAJBzU
         BayEhRXVUJ6d0Z4mU+kToC5Kc3/b99kvQK7XOM3hgX90kOvSUSza+1IdfvUIXlNuvj+9
         lxvw==
X-Forwarded-Encrypted: i=1; AL+hErHtE5kF8OlukgIewuqUlKVSaZSFb7ZI/qREXp4Z038b60wFu9ogT0FbdWwmYsIrD5Vh1MwV+uhQLd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf3Fp7r5/8tpeFQK4XyOgHZzQITatoWebbuJMt4g5fqmFYDt48
	qRZ5fVddkDTDpiIbmEEjXvXUhdF2vidb/s0O2/AmZWl8nLNkHOzOSjdasqHMjy6CQUXnj7CJir0
	HmQi9x11aa/VAh2HYN7jJQPFh6XHqDkpxndd5lSIr
X-Gm-Gg: AZFdTZedgdd1ZWNE5wjFLkHC+wpAB9WMEzK3W7F2wXy7faUAXTqqdn7n9IpZE8oETEE
	5xng2c7lO9RNpULFNT+4oUS+phcCHHin3U8wHf68/A5lk9VQP56SxfuNdIVMORi3bYpISTkyyEs
	l4MSDuFKOxpiYKSx5MsGwLUlAOFPNcc2+ZKAvD5gfNYPV0EauocNuSODGevaDzQOraTzUKnuFCr
	2cY0Gsx8ZS5MUqsHf42oFPTHgpJD6FBjl4jD111bjzom01ys3QbrIL7NCbGSO/iEYh0sBMh07fW
	ugeZj9IMG5EHlgaBztRl6kzToAWRzrnGtKxJRRQn5oV7mptDPXjyxPbaLHVNabLMNC157WNeR3D
	5mXvBAhixInE/NPk0rI6LMXzgKzNNbZa+Y7rjnBiMa0vPAuZvR+/oRa3w8wBabFx+O4nAu4qHD9
	bxl8PcMnRvZoGlmPB+
X-Received: by 2002:a05:622a:480e:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-560671b9804mr269361cf.7.1797611665289; Fri, 18 Dec 2026
 08:34:25 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
In-Reply-To: <ayVHNPdWoUnB2ebI@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:34:13 -0800
X-Gm-Features: Aa3M54oomYAomF81wAhPg3aIEpRiI-kSkPk07jHu-HkAzoSoVpYmgFjWF5jFz1w
Message-ID: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:48=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> > Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> > vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> > vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> > handle !CONFIG_MMU explicitly:
> >
> > - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
> >   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU becaus=
e
> >   vm_refcnt is zero, rather than returning false up front.
> >
> > - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
> >   looking up the VMA, and calling vma_start_read_locked() only to alway=
s
> >   return NULL on !CONFIG_MMU.
> >
> > - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
> >   vm_refcnt =3D=3D 0 and returns -EAGAIN, causing lock_next_vma() to lo=
op
> >   indefinitely on !CONFIG_MMU.
> >
> > - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
> >   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
> >
> > Handle !CONFIG_MMU explicitly across these APIs:
> >
> > - Return false from vma_start_read_locked_nested() and NULL from
> >   vma_start_read_unlocked() on !CONFIG_MMU.
> > - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> > - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU=
.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> One small comment below about desired follow-up but LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

>
> > ---
> >  include/linux/mmap_lock.h | 21 +++++++++++++++------
> >  mm/mmap_lock.c            |  9 +++++++--
> >  2 files changed, 22 insertions(+), 8 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..8013e3d6dfa4 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_are=
a_struct *vma)
> >   * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> >   *
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > + * function can fail only on !CONFIG_MMU or when there are so many rea=
ders that
> > + * vm_refcnt overflows. The failure case is very unlikely and is alrea=
dy annotated
> > + * as such internally.
> >   *
> > - * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> > + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or=
 vm_refcnt
> > + * overflow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> >       int oldcnt;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return false;
> > +
> >       mmap_assert_locked(vma->vm_mm);
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT)))
> > @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > - * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > - * which case the caller may fall back to using the mmap lock.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > + * has too many readers, in which case the caller may fall back to usi=
ng the
> > + * mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_stru=
ct *mm)
> >       mmap_assert_write_locked(mm);
> >       mm_lock_seqcount_end(mm);
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return;
> > +
> >       /*
> >        * VMA seqcounts are not updated on unlock, so once the mm seqcou=
nt has
> >        * wrapped, any VMA still carrying a sequence number from before =
the
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 785ebd909c18..af0f46fa7af3 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >   * looked up, if a stronger guarantee is required, take an mmap_lock.
> >   *
> >   * Return: If a VMA exists which spans @address, return that VMA, read=
-locked.
> > - * If no VMA is mapped there or, very unlikely, a reference count over=
flow
> > - * occurred, return NULL.
> > + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU),=
 or, very
> > + * unlikely, a reference count overflow occurred, return NULL.
> >   */
> >  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
> >                                              unsigned long address)
> >  {
> >       struct vm_area_struct *vma;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return NULL;
> > +
> >       /* Fast path: return stable VMA covering 'address': */
> >       vma =3D lock_vma_under_rcu(mm, address);
> >       if (vma)
> > @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return ERR_PTR(-EOPNOTSUPP);
>
> Again, would be nice to eliminate these things, but can be a follow up :)

If what you mean is eliminatig ERR_PTR return then it's done later in
the series for this function.

>
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo
