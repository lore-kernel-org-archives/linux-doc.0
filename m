Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818236;
	b=nKp87xRMygM4XF3P4PgcNap0uo12rBAwe3uJqvl1PWz9Ras/AWfY3G6Nq92ut/0XLbKE
	 CNHr6p6KgKss0htR6X+Jc2iMo6dzJ2BqUG+k05fLFqcOpFR11ZuoBl7rwBCCz9P4gPV1w
	 TOALA4j6l29Q260rhB8oL3jw3zfxek+5hTX72U/dEeGXdLe8S/1Wo+NBxe7v3E333opq/
	 ycZWM0oHYwRH3I+g5Vuq2gFDMns0XXquXQ/O8w1FIN4SgIK35Xq/5ycgc8nI+PXhuQx92
	 vVlMLMZtjMOaOa1RtnAyc/bTNoFT7wZkmgYEbIb7SuDD+joHVatqUbKeDipbXbVfxeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
	b=UDzkFMGGibONBcxHMR5FJJmgHwz2PYzmHiKltLV8azVkNiebtPm7+wBcqVmkl5LGmYJC
	 6ewKqj1ul4bT9XL3asoOwp6Xvan8QME/mpN87N61e32w/8VIopW4C+W/i6mbPxUlaQStH
	 T2Xq3a+/8onguJ+EmIqN1e4OZ50KGCdKirRERJYfqQkZGcsdUuBJzCGNc1kviF/PWeWwl
	 DuzSdEBaFsNqFTgZDwC64mZOspX/rdTsCrZPfXzYmRIS+ztFyvFdb279hrmtBtjCAjgAD
	 MdQ6oZY8oS74lOE0/q10BAVoDpbGKmUtlYZIz0Zxfv0IgnqZRj257hAxRiIoh+YgpOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="Y/Xff8fH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B8A606A339
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 12:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B8A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=Y/Xff8fH
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff917a861so6691201fa.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 04:10:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818234; cv=none;
        d=google.com; s=arc-20260327;
        b=CJ4E7aGg7dLIgTeCv8BnOIlkfEcQTjQYB5djSW58wNdRqC7lSWH/vGmcaHQpvLLChV
         GNBaab7zPzHOj7Y+dWXXrveRUgC0wq44svT42LGMyxiaBFZk0bblh0M5kkCoZIM9m87u
         Ni8wVD5zQ2foyF8GSd31geThOLTRQ+SwOOQSyWkPHs9ySd1BBEVaVsOhKPALi5OO0a6q
         Jrfgc9jOj1dh/O59MweRF4ygSUuFZMp3ODKpgwfmwONusqDP203A99jJrxzqxRUYayR5
         kaTf1SmHKp7e0OUDCszs9NQ1TBN3seenY3y2/6vr1v/q7Lmq0bKUv/CI1ckSPHek+pa1
         d18g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        fh=AHXQQHRL50hUbTiSepCGUfAQhoeRN36ksm+fGGtlX+g=;
        b=GFOK2VjQqZUw6FaNL7u716clvDb/F4qAaOior2WlYqOrSa/rHEjqEqXZDkZbjJCv8j
         a4qirshOqI/co0krPQQj4OjYvR39mDLsT8NYac6pCi5j82bhrTW7fsprQqqP7X48RFvh
         iyGSh/RMj4dy1j6B0tz8RXscuiurA3gC//g8Ez3Xf4pQHll1WYpGuidHKvF07lObx4Tk
         o07C3EiC6PsMdMeoRiNW1gxxuaRGy7eb/KVmLHjhqqBCCHwOj9cdRhcfgccb/MO0YAkZ
         8i/CNiYVR8SeME6T8peBLcZ0Jps+ghR/FLhee6i4wMkWABtlGB3sSAypV1lxuaqQqTQ/
         4Crw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796818234; x=1797423034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        b=Y/Xff8fHdHZ/jqY/SrU4UiZyTIzyg6pETGYSRaz5OSCeEV9kA21lHippWPhjDKtxNR
         BqNIX7By4KiVviaQdVU9QKGdzFOlazWQuF/BAFeew0/f5M66gU9xg9vVfztd+lZ2S3DC
         fhFGg1r5b706Qbp+lYGymZfu/3hnhxp3q/cqgGENxE05VD7KKsSGDmDGM7VNF/iC1RqE
         bfycuF7JkBzYqOHLzrBhi41kB35Uu3f4G8PpahmKGaESr+w/Bl8TjSxILR++brgwjE4c
         vFeCVPDojKHRx8beQD3asQ79fTwORG6BTTRJQfklFZ/bmRP14yEfqlCrNavTd6FeqMyU
         JXPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818234; x=1797423034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        b=MCvZU37KwRs1/V00BJjwDkF5cbKM3chFOSvZvkm63Vl1Dsm7k2V4n7/vj6SqR7AYuS
         dcWAa+w+bSHFSUjCrsfDvB6dSuL3afGgNy9E9j6CNMt8oMo5hACKZGaiDQEcm8LJdnkn
         2/EmcPa9981YWgcChd6qtePHIRHQ6qcfi9Fy4VwCg4PYsB9kRPutJmGZ0MqGFQ8+iEiJ
         lTcn97aCwZU7FLq0lyNR4RLuUyXtskT+PpUe0ubpd1GuYYDtL17QwHmKAvp53OdoUVmt
         vuQ9tiqbzzbeEAaWcBvxmyhUrypJaWBe+dxh32JQfxGd0Ud7WRcyY1p2X3lgMnTVc6hV
         /4Pg==
X-Forwarded-Encrypted: i=1; AL+hErGLxysAKn6xSf3NzMxlywnfms1MosxdZ3EL+FD5ZGU6g81MVwsInkSHKXST4BGXeIEKjWFgWw+o5a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIhO/O4yEX1scXn6IalFIeZDOzqvxBjV4rUAHsoboYxDmopLYB
	SBoiZWzTYebL3APziL+3sVPPyQiKWTGqq7mB2qm0bMDqoMmT6QvS8VbYoqh096lBh1cGHesvvFt
	eFVdxkXRv7NIKuhpFSuethoYe61B832mldn2X5HhdE0Y=
X-Gm-Gg: AZFdTZf6LK7QdBevNGcTo5TozFl8sJf4Y4O9YcYWFYc9hJ2HXq+LYvmMHqyHAlpqLx5
	H5tBmGCCIgsUndyjIrfPVbryMZkj8coqNxzw8JVqyQ6E3cxHCtHcByioqQKA5OhWbJLbmdbuA9m
	0Ux85YcuubPCqT9JpxRLaAezNAyweZ4xHg93MerLTtQ2ZRC16eFkeGXJLPtWWANzc4wA0UDHgRf
	c0NK1mWxWxW1HMjUsnUfQQDmILvKMZGPQqmnNqAF1Bp1AiDXHCZ4Ji+Yb/zjO8MoPqIEHh7zd0R
	NULzxufPBu7kP3QTPE+ac41Nta8lPlxb/VavKX0k6L+UITOZ1hJNZxKFOFb6hPWhdf1gisy4foZ
	KbGKhXI30bVWN8DTc19q+j3ehGgbWRguCk34ktl4FVMYbkJr7RJG+iKGsj4B/qs3l2COpzrEDvv
	fEV3eP0UbcLPyuy38/Y1gMTEEuPed6pg==
X-Received: by 2002:a05:6512:4017:b0:5bf:cea4:b26a with SMTP id
 2adb3069b0e04-5c3b4b7a7f1mr601324e87.48.1796818227304; Wed, 09 Dec 2026
 04:10:27 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <45ffb33a96ca45bcef39985177e420a206e0a4cd.1796043121.git.zihanx@nebusec.ai>
 <179644199314.3146.5014098859356358811@kernel.org>
In-Reply-To: <179644199314.3146.5014098859356358811@kernel.org>
From: zihan xi <zihanx@nebusec.ai>
Date: Wed, 9 Dec 2026 20:10:15 +0800
X-Gm-Features: Aa3M54rTcUqqGXnE9msQIpOcnmkNOIDBNNVzhXoBBZcv21RTu66rPmgFOUDPoKw
Message-ID: <CAANe3eQbDasxYR9Fb6P_sL7ih_Moy_aN_jgbkLtK0dX5Lcyh5g@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] net: kcm: document transmit memory budget
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-doc@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	rjethwani@purestorage.com, zirajs7@gmail.com, leitao@debian.org, 
	brauner@kernel.org, jiayuan.chen@shopee.com, runyu.xiao@seu.edu.cn, 
	tom@herbertland.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, vega@nebusec.ai, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:39=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new kcm.rst paragraph (lines 105-108) says the transmit
>   budget covers the message data, skb metadata and the backing pages=E2=
=80=A6
> - [Medium] kcm.rst (lines 109-110) says the limit for a message "is taken
>   when message construction starts", and mentions only that a later=E2=80=
=A6
> - [Medium] net: kcm: broken partial-wspace wait logic in
>   kcm_wait_memory()
> - [Medium] net: kcm: signed/unsigned sk_stream_wspace() comparison in
>   kcm_sendmsg()
> - [Low] kcm.rst (lines 108-109) says "A send that would exceed the per-
>   socket budget fails with EMSGSIZE." Two parts of the code disagree=E2=
=80=A6
>
> --
>
> net: kcm: document transmit memory budget
>
> This commit adds a paragraph to Documentation/networking/kcm.rst about th=
e
> SO_SNDBUF budget that KCM applies on transmit. The paragraph covers which
> memory is charged, when EMSGSIZE is returned, and when the limit for a
> message is captured.

Thanks for the documentation review.
>
> > diff --git a/Documentation/networking/kcm.rst b/Documentation/networkin=
g/kcm.rst
> > index 07778f29211c4..e64fd3c357730 100644
> > --- a/Documentation/networking/kcm.rst
> > +++ b/Documentation/networking/kcm.rst
> > @@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMS=
GSIZE) is posted on the TCP
> >  socket. The BPF program may also enforce a maximum messages size and r=
eport an
> >  error when it is exceeded.
> >
> > +On transmit, the KCM socket's SO_SNDBUF also limits the memory used to=
 build
> > +and queue a message. This budget includes the message data, skb metada=
ta and
> > +the backing pages retained by page fragments, so the maximum payload c=
an be
> > +smaller than SO_SNDBUF. A send that would exceed the per-socket budget=
 fails
>
> [Severity: Medium]
> Does this match the accounting in kcm_sendmsg()? For each copy that does =
not
> coalesce, the whole page_frag has to fit in the message budget. The whole
> page_frag is charged whatever pfrag->offset is:
>
> net/kcm/kcmsock.c:kcm_sendmsg() {
>     ...
>                         if (!merge) {
>                                 if (pfrag->size > msg_space) {
>                                         err =3D -EMSGSIZE;
>                                         goto out_error;
>                                 }
>     ...
>                                 padding =3D pfrag->size - copy;
>                                 if (padding &&
>                                     !kcm_wmem_charge(sk, txm, padding))
>                                         goto wait_for_memory;
>                         }
>     ...
>                         txm->wmem_charge +=3D copy;
>     ...
> }
>
> skb_page_frag_refill() normally hands out a 32 KiB page
> (PAGE_SIZE << SKB_FRAG_PAGE_ORDER). Take SO_SNDBUF=3D16384, which gives
> sk_sndbuf=3D32768. Then pfrag->size is larger than msg_space
> (32768 - head->truesize). Wouldn't even a 1-byte send fail with EMSGSIZE?
> In that case the maximum payload is zero, not just "smaller than
> SO_SNDBUF".
>
> sk_page_frag() can also return current->task_frag. Earlier bytes of that
> page may belong to other sockets, but they are still billed to this
> message.
>
> On the merge path (MSG_MORE on DGRAM, or no MSG_EOR on SEQPACKET), paddin=
g
> is 0, but txm->wmem_charge +=3D copy still runs. The earlier padding char=
ge
> already covered those bytes, so they get charged twice. That is not in th=
e
> list of what the budget includes.
>
> The splice path charges the whole folio for each page that does not
> coalesce:
>
> net/kcm/kcmsock.c:kcm_splice_from_iter() {
>     ...
>         if (!skb_can_coalesce(skb, i, page, off)) {
>     ...
>                 charge =3D folio_size(page_folio(page));
>         }
>     ...
> }
>
> skb_can_coalesce() needs the same struct page, so each subpage of a large
> folio can be charged the full folio size. Can spliced sends from
> large-folio page cache hit EMSGSIZE at the default sndbuf?
>
> The accounting itself comes from the preceding commit "net: kcm: account
> retained message memory". This paragraph seems to understate it.
>
> > +with EMSGSIZE. The limit for a message is taken when message construct=
ion

Agreed. The current wording understates the conservative whole
page-frag and folio accounting policy.

The documentation will distinguish payload bytes from retained backing
charges and will state that a small SO_SNDBUF can reject a small payload
when the required backing allocation does not fit.

The accounting implementation will also be revised so that the same
folio is not charged repeatedly within one message.
>
> [Severity: Medium]
> This is outside the documentation change itself, but it decides whether
> the EMSGSIZE and blocking behaviour described here actually holds. What
> does kcm_wait_memory() do when wait_for_space is entered with some write
> space left, but less than min_space?
>
> kcm_proto has no .stream_memory_free, so sk_stream_memory_free() is true
> whenever sk->sk_wmem_queued < sk->sk_sndbuf. kcm_wait_memory() then
> takes the vm_wait backoff path:
>
> net/kcm/kcmsock.c:kcm_wait_memory() {
>     ...
>         if (sk_stream_memory_free(sk)) {
>                 current_timeo =3D get_random_u32_below(HZ / 5) + 2;
>                 vm_wait =3D current_timeo;
>         }
>     ...
> }
>
> That path looks meant for a failed page allocation while socket space
> is available. Here the socket space is the problem. wait_for_space in
> kcm_sendmsg() needs sk_stream_wspace(sk) >=3D min_space, and min_space is
> pfrag->size, the folio size or SKB_TRUESIZE(0). The wake condition
> (sk_stream_memory_free(sk) && !vm_wait) stays false until vm_wait
> expires, so sk_write_space() from kcm_write_msgs() can't wake the
> sender. Once vm_wait is cleared, the loop exits with err =3D 0 even
> though wspace is still below min_space:
>
>                 if (sk_stream_memory_free(sk) && !vm_wait)
>                         break;
>
> kcm_sendmsg() then goes back to start, lands in wait_for_space again
> and repeats. With a 32 KiB page_frag that covers any wspace from 1 to
> 32767 bytes. Doesn't this turn into a poll loop with sleeps of up to
> about HZ / 5, rather than a wait for write space?
>
> The shrink case looks worse. Suppose sk_sndbuf was lowered so that
> txm->wmem_charge < sk->sk_sndbuf < txm->wmem_charge + min_space, and
> another message is still on sk_write_queue. wait_for_space only checks
> min_space against the captured limit:
>
>                 if (min_space > kcm_tx_msg(head)->sndbuf -
>                                 kcm_tx_msg(head)->wmem_charge) {
>
> kcm_wait_memory() only aborts when txm->wmem_charge >=3D sk->sk_sndbuf.
> Neither check fires. The sender keeps looping even though min_space
> can never fit in the current sk_sndbuf, and it does not get the
> EMSGSIZE this paragraph promises.
>
> Should kcm_wait_memory() be given min_space, wait until
> sk_stream_wspace(sk) >=3D min_space, and check min_space against the live
> sk_sndbuf as well as txm->sndbuf? That fix would presumably belong in
> the preceding "net: kcm: account retained message memory" commit
> rather than here.

Agreed. kcm_wait_memory() currently waits for generic stream memory rather
than the requested minimum. This can cause repeated timed polling when
positive write space is still smaller than min_space.

The next code revision will pass min_space through the complete wait path,
require enough live write space in the wake condition, and return
EMSGSIZE when the current sndbuf cannot satisfy the request.
>
> [Severity: Low]
> Is "per-socket budget" the right term here? The commit message calls it a
> "per-message SO_SNDBUF budget". EMSGSIZE seems to come back only when the
> message's own charge would go past txm->sndbuf - txm->wmem_charge, or whe=
n
> the message is the only thing queued.
>
> When socket-wide write space runs short, kcm_sendmsg() goes to
> wait_for_space. It then blocks in kcm_wait_memory(), or returns EAGAIN wi=
th
> MSG_DONTWAIT. kcm_splice_from_iter() also returns EAGAIN in that case:
>
>         if (charge > sk_stream_wspace(sk)) {
>                 *min_space =3D charge;
>                 err =3D -EAGAIN;
>                 goto revert;
>         }
>
> SOCK_SEQPACKET behaves differently again. If the budget is hit after some
> bytes were already copied in the current call, out_error returns a short
> count with no error:
>
>                 if (copied)
>                         goto partial_message;
>
> EMSGSIZE then only shows up on the next call. Should the paragraph mentio=
n
> this?

Agreed. The documentation will use =E2=80=9Cper-message budget derived from=
 the
socket's SO_SNDBUF=E2=80=9D and will distinguish it from socket-wide write-=
space
exhaustion.
>
> > +starts; changing SO_SNDBUF does not enlarge an already started message=
. Set
>
> [Severity: Medium]
> Is this accurate for kcm_sendmsg()? The limit is captured when the head i=
s
> allocated:
>
>                 kcm_tx_msg(head)->sndbuf =3D sndbuf;
>
> The accumulated charge is also checked against the live sk->sk_sndbuf in
> several places: at the top of the copy loop, after sk_page_frag_refill(),
> in wait_for_space, in wait_for_memory, and in kcm_wait_memory(). For
> example:
>
>                 if (txm->wmem_charge >=3D txm->sndbuf ||
>                     txm->wmem_charge >=3D READ_ONCE(sk->sk_sndbuf)) {
>                         err =3D -EMSGSIZE;
>                         goto out_error;
>                 }
>
> So the effective limit looks like min(captured sndbuf, current
> sk_sndbuf), and a started message is aborted if sk_sndbuf shrinks.
>
> Two things can shrink it. A user can lower SO_SNDBUF. The kernel can also
> lower it: when sk_page_frag_refill() fails, it calls
> sk_stream_moderate_sndbuf() on sockets without SOCK_SNDBUF_LOCK. The code
> comments say as much:
>
>                 /* sndbuf can shrink while page-frag allocation moderates=
 it. */
>
> For DGRAM sockets, out_error then throws away the whole partly built
> message:
>
>         } else {
>                 if (head)
>                         kcm_wmem_uncharge_msg(sk, head);
>                 kfree_skb(head);
>                 kcm->seq_skb =3D NULL;
>         }
>
> That includes bytes that earlier MSG_MORE sendmsg() calls reported as
> sent. Should the documentation cover the shrink case and this loss of the
> pending message?

This is incomplete. Increasing SO_SNDBUF does not enlarge the captured
budget of an already-started message, but lowering the live socket sndbuf
can still prevent further appends.

For SOCK_DGRAM, an unfinished message may then be discarded. For
SOCK_SEQPACKET, the partial-message behavior is preserved. The
documentation will state this distinction explicitly.
>
> [ ... ]
>
> > @@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMS=
GSIZE) is posted on the TCP
> >  socket. The BPF program may also enforce a maximum messages size and r=
eport an
> >  error when it is exceeded.
> >
> > +On transmit, the KCM socket's SO_SNDBUF also limits the memory used to=
 build
> > +and queue a message. This budget includes the message data, skb metada=
ta and
> > +the backing pages retained by page fragments, so the maximum payload c=
an be
> > +smaller than SO_SNDBUF. A send that would exceed the per-socket budget=
 fails
> > +with EMSGSIZE. The limit for a message is taken when message construct=
ion
> > +starts; changing SO_SNDBUF does not enlarge an already started message=
. Set
> > +SO_SNDBUF before sending messages that require a larger budget.
> > +
> >  A timeout may be set for assembling messages on a receive socket. The =
timeout
> >  value is taken from the receive timeout of the attached TCP socket (th=
is is set
> >  by SO_RCVTIMEO). If the timer expires before assembly is complete an e=
rror
>
> [Severity: Medium]
> Does starting a new message work when sk->sk_wmem_queued is already
> above sk->sk_sndbuf? That is the state after SO_SNDBUF is lowered with
> messages still queued, or after sk_page_frag_refill() moderates
> sk_sndbuf. This sentence gives advice about exactly that situation.
>
> sk_stream_wspace() returns an int, which is negative here, but
> skb_charge in kcm_sendmsg() is a size_t:
>
> net/kcm/kcmsock.c:kcm_sendmsg() {
>         size_t copy, copied =3D 0, sndbuf, skb_charge;
>     ...
>                 while (skb_charge > sk_stream_wspace(sk)) {
>                         kcm_push(kcm);
>                         if (skb_charge <=3D sk_stream_wspace(sk))
>                                 break;
>     ...
> }
>
> The negative int is converted to a huge size_t, so the loop condition
> is false. Both kcm_push() and sk_stream_wait_memory() are skipped.
> head is then allocated and charged with kcm_wmem_charge(sk,
> kcm_tx_msg(head), head->truesize). kcm_wmem_charge() takes an int
> charge, so there charge > sk_stream_wspace(sk) is true and the charge
> fails:
>
>                         err =3D -ENOMEM;
>                         goto out_error;
>
> A blocking sender therefore gets ENOMEM straight away instead of
> waiting for the queue to drain, and the already queued messages are not
> pushed first. The new paragraph does not mention ENOMEM either. Should
> skb_charge be compared as a signed value, or should a negative
> sk_stream_wspace() be handled explicitly before the loop?

Agreed. This is the same signedness issue covered in the code review. The
next revision will normalize the signed write-space value before any
size_t comparison and explicitly handle non-positive write space.

The documentation will describe the resulting distinction between
impossible message-budget failures and temporary socket-wide space
shortages.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/cover.1796043121.git.zihanx%40nebusec.ai

pw-bot: cr
