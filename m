Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817699;
	b=yvB0+wrQ+rqDZJnp2NhIeKdSnXAoJyJTs7vqaIN3zq1oXQIemZMhZyRM6cnfm5Gu0R2T
	 Si1r+5eB/lwE/ikY1vKaCLeXUjpRx47nVaivh74LRp0GPFXu/UX98yidtHh3SH7winQM/
	 AgkVJovVBADEHIlouGSO/y32+/AGPhQewAfwLXUeTznJHhxeVTHZG0qtTvBCLI5GAvwiW
	 mut66IqYPIeXskAFlwqfNRMfVEZ9eMbM4WZJ2ftT5vPlWspUOo/kd3Zv6923ChIWs748v
	 CPWK50GoszHxOOs0ZKwIg/tz9uCabgK6jd9g6+Lr/K9KyXkv7YqQY17sACQnsrBzIeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mTARooPoeZgFa1yRuUIuV2Ljo1fKt63xf+5O8r3b2Uc=;
	b=gefR3YvexWJAoApNis+hJZcV5HPN4/q1zNsAmDmfC5nyYavSlCYWc8vkDIGH4kp8Fa4v
	 ks6ZiYLM2yIswRnOygiAmldI2pk0khXPfg9fMdttXODMAifpNWDWLn2p6u5NyQZjvr/WR
	 tsR+e2OyeXch8GUcrp1Zp+1Wfcj9hVfCbNFyFipwMsqsOFA6Gyi3HwFeQiBTwkL/gZ1sd
	 dCeoLjcFU6ZQEgQm/nQkejR7XB5Yo1i2wYBIZ8dT7My1ffUoxHpbeEtoLQzF3oYqsscXF
	 xpZrKoVgRLMZwomWfBFanaCCd6UhJlXMFWMYeBE9V1gRWDj20Ha9NQwibnStrpRSO0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=jLO8KvNk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA4B606A685
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 12:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA4B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=jLO8KvNk
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so2099131fa.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 04:01:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817697; cv=none;
        d=google.com; s=arc-20260327;
        b=Rea0KF+qbtMKaQzT1HtNEfXn4RckUWoM1Ot5O+WvThANqlpVRjoqMjX15Hyja1TH9T
         34J0ESiYnk0tAhpYH4CGCYjNw2717ZLjLRcGQJrQFqrouqUQyhHwZTfKwifmFM5J5afe
         ruM1R7LnQDy8YPGK9FNETQLQKLCapd+x4mpbXGrpwD655cfui+zIMr7gGrPwaYO/4FB+
         8x/BCIR80VJ22xdmq/NQ6123PYO+xlg63xil1piSOF1OpnngNfmhhYveFI7lmF5tG0N/
         2whZMUcyUiB4n8eN4eXowktTuJA6xVKgmtHVeFnLlpqVeeQGkuuDR7wRtTdTktQmEzG5
         iIEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mTARooPoeZgFa1yRuUIuV2Ljo1fKt63xf+5O8r3b2Uc=;
        fh=jtXeF9s6C+7lACZx0VWrh7UU9lPKleJGiBl1/Si5Cbk=;
        b=sLhDDmHMr9q3htiLkINqGUx9W+RQvDQMtUEFLqqw3Q8RxTMhyRB65sQV+2DCN4V1d4
         kpylFsOt/yK1vmVdIHzU5E6vlnTjSd/ULySPw1RjZLZlkw8JtpdSXHhLEGROb2pOnKWH
         DZB77ORU30GCD4phwfBh5SdBfx6jqusgoNhcYQRmLEYU7s/6DRGD2jRDu8ajQUccO6Hl
         GOyIw90Mcu/h5upl4qFlgcudEBsqH7o83yLwXWmc6a0JoBmNZSpYbk0CE07m44uK6x6D
         AArdNk8ltkVqnbhdbdBD4lwR3TsrQsUdtCYZjqmGIR2Offl6SABjyXrSlaZeHV8QS8Xu
         waEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796817697; x=1797422497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mTARooPoeZgFa1yRuUIuV2Ljo1fKt63xf+5O8r3b2Uc=;
        b=jLO8KvNkczveC47hx0KnmI2ZAL+q8O8ikLzUH+oa+qN0SFsWnANxGy8G5uDfjdo7Wg
         Qfn3Tt8TMV2zcCtFEC7jByRD2Rsn5+sxhsDalGsgHggV+0pN8SkNTw8XWVp8bQQUHMcy
         mZGLVKpvExsjvJBP95fx9FheBpmsefk8CmQRpqF+hElZua38EnhDSzx1cf66OtNWnKUt
         SLI0E8U66zH/TrCsk8B5hB/3aGnHFjxtIscJaAiKogSKowuFyE6nFK3iD7ohILQCs5Pq
         u0Ea8uM85pI2HSvKY8KVIX+PEmychD663SL3lnGqQc6VOb8rU5gB8pww0CmVVMR+oBOD
         8JZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817697; x=1797422497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mTARooPoeZgFa1yRuUIuV2Ljo1fKt63xf+5O8r3b2Uc=;
        b=XI0/p3qHZR9n8zcWOdHgHx0t6OzG0CQUVr6TJneSunj6G1hXPYnv0krQ0HrVheNYEj
         WkKJUoNbUbOAJjw5kzX5KRLBsoNzwYBGDKP/cx8Y+P1uCEhdhFcsTj8W8OFQ2RpsQ83E
         2DNLsubbfZ6/32pe3mVprD9kodDSxnHiEjLIWzzZFFZ9S5At2uz32Pb84TOGzJYuOjHg
         CKgYIbf4kJlrSZSab2YjvjmJjg3kTxsqpkjTySKPkrzHzXA6ryVnQ3ThqzzXbO7nJ9q4
         szT+3GAzGgyvyIvXVchpfxZ6y4IEDIIuU8cPlQ5C9tjk3MUbE/h/pkzGUb3NmyTLNvfe
         FRgQ==
X-Forwarded-Encrypted: i=1; AL+hErH6ywig3lU8BULJQX4jrIz+gPjgepIODWZwgG0/sZDAEJN5FTSof3pgmpuv91B1gvQU8jCVlhHT4FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaG9cqedJq59SfqX2xbN4uwKI3ohgWhfHApHvuQcPi1Epmf5fO
	OFM5LaJjC9OIMbhcmn7vaKUaPz/1Pbs6CPwKSGGrHYKkrXzLxR4+mYcfp1pAd3Boo3k5K9UtKdw
	G3KSnRc53dYQr/k/WClZkEaHuHUXhTkms544zq2t8M/8=
X-Gm-Gg: AZFdTZdc1gIRsaRgNNZmfkjpLVho6Go9Y0Vxrkw2N79SGiCTL8qc1K3z3gkiXbt6+KA
	M9xfZhSrNxw66GYCcsRFa+Ozhhg3aDTLQEAbbil8+aslwYSM1zMhpa8Wdi0pojKjzQxWbbruLX9
	mr3AGhQtCzYKtEHVdnjUAD4qF3G7mLxz3k8fxmz0LjWBefHIQ9sE2Ck7n8/mPW7gslJO7aTjB7u
	8hvC83mrzDvmq6mbJs+scZZl/hO31woxUAuvWum7RrK8H+7JuDAnrR7/05poqFBxYdrb4qVklom
	rQNN6de/plDs6KAeVsLpp46z51X0HtO1Oawa8KHLsEgxROj+pj+rL7IMwBqYSVjEO0mvaog+hEl
	a1b91MiqLQqCfE55IDWC9xL34xhm3BFtULeejX2kwa33wK0i4y99JwwFAuAV5Vg8w/AxQtMGTVu
	gPWgHu1WlcvmPHV9Ox3of63mIz+biFJQ==
X-Received: by 2002:a05:651c:1545:b0:3ad:fd57:70ce with SMTP id
 38308e7fff4ca-3b038629736mr11582461fa.11.1796817694848; Wed, 09 Dec 2026
 04:01:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c3949ece3d30e646f24bbd69a8af542a6285ede2.1796043121.git.zihanx@nebusec.ai>
 <179644199129.3146.4441563389803400930@kernel.org>
In-Reply-To: <179644199129.3146.4441563389803400930@kernel.org>
From: zihan xi <zihanx@nebusec.ai>
Date: Wed, 9 Dec 2026 20:01:22 +0800
X-Gm-Features: Aa3M54rcxrQShEaiYuHLsZ0mOs9d3nc7dgaautIYhaXh4MFHDqyKJ4lqmjZMlzU
Message-ID: <CAANe3eR2FMDDCnXU4+_9aqtkfxwAydb8YabB-T0rHu3+p0wHww@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: kcm: account retained message memory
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
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 4 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The non-splice path in kcm_sendmsg() (net/kcm/kcmsock.c) charges
>   every new page-frag fragment the whole pfrag->size: `padding =3D=E2=80=
=A6
> - [High] kcm_splice_from_iter() (net/kcm/kcmsock.c) sets `charge =3D
>   folio_size(page_folio(page))` for each page that does not coalesce.
> - [Medium] The patch carries 'Cc: stable@vger.kernel.org' but is about
>   500 lines (445 insertions, 52 deletions).
> - [Medium] kcm_sendmsg() checks for space using SKB_TRUESIZE(0), as
>   `skb_charge` for the head skb (line 1002) and `tskb_charge` for=E2=80=
=A6
> - [Medium] In kcm_sendmsg(), `skb_charge` is declared `size_t` (line
>   965).
> - [Medium] net: kcm: missing min_space check in kcm_wait_memory() and
>   wait_for_space
>
> --

Thanks for the detailed review.

>
> net: kcm: account retained message memory
>
> This commit makes kcm_sendmsg() charge per-message skb truesize and a
> conservative page backing amount (a whole pfrag or a whole folio) to
> sk_wmem_queued. The charge is tracked in kcm_tx_msg->wmem_charge and
> released when the message is sent or discarded. It also adds the
> kcm_splice_from_iter() and kcm_wait_memory() helpers, plus new -EMSGSIZE
> exits when a message would grow past the sndbuf recorded for it.
>
> Link: https://bugtracker.nebusec.ai/f/12034
>
> > kcm_sendmsg() charges copied payload bytes, but fragmented messages
> > also retain page backing and skb metadata. A message made from small
> > fragments can therefore consume substantially more memory than its
> > payload charge while staying within sk_sndbuf.
>
> [ ... ]
>
> > Cc: stable@vger.kernel.org
>
> [Severity: Medium]
> This is tagged for stable, but it is roughly 500 lines (445 insertions,
> 52 deletions). Documentation/process/stable-kernel-rules.rst says a stabl=
e
> patch cannot be bigger than 100 lines with context, and must be obviously
> correct.
>
> The patch also makes several user-visible changes:
>
> - it forks sk_stream_wait_memory() into kcm_wait_memory() with new
>   -EMSGSIZE exits
> - it replaces skb_splice_from_iter() with kcm_splice_from_iter()
> - it adds a per-message sndbuf cap
> - it adds full pfrag and folio-size charging
>
> Together these turn sends that used to succeed into -EMSGSIZE. The commit
> message doesn't mention any of them.
>
> The follow-up commit "net: kcm: document transmit memory budget" document=
s
> the new EMSGSIZE semantics. It is not tagged for stable, so stable trees
> would get the behaviour change without the documentation.

Agreed. This is net-next material rather than a stable backport. The
next revision will use the net-next subject prefix and remove Cc:
stable@vger.kernel.org.

The commit message will explicitly describe the new per-message limit,
EMSGSIZE behavior, blocking/EAGAIN behavior, and partial SOCK_SEQPACKET
behavior. The documentation will remain in the same net-next series.
>
> Is "while staying within sk_sndbuf" accurate for the old behaviour? Befor=
e
> this patch, sk_stream_memory_free() was only checked before the head skb
> was allocated. A single message's payload was never limited by
> sk_sndbuf.

Agreed. The old implementation did not impose a per-message payload limit.
The issue was that fragmented messages could grow while socket-level
accounting understated the retained memory.

I will reword this part of the commit message.
>
> > diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
> > index ca789812124e8..d97db8adb31d4 100644
> > --- a/net/kcm/kcmsock.c
> > +++ b/net/kcm/kcmsock.c
>
> [ ... ]
>
> > @@ -50,6 +53,129 @@ static inline struct kcm_tx_msg *kcm_tx_msg(struct =
sk_buff *skb)
>
> [ ... ]
>
> > +static ssize_t kcm_splice_from_iter(struct sock *sk, struct kcm_tx_msg=
 *txm,
> > +                                 struct sk_buff *skb,
> > +                                 struct iov_iter *iter, size_t maxsize=
,
> > +                                 size_t *min_space)
> > +{
>
> [ ... ]
>
> > +     len =3D iov_iter_extract_pages(iter, &pages, maxsize, 1, 0, &off)=
;
> > +     if (len <=3D 0)
> > +             return len ?: -EIO;
>
> [ ... ]
>
> > +     part =3D min_t(size_t, PAGE_SIZE - off, len);
> > +     i =3D skb_shinfo(skb)->nr_frags;
> > +     charge =3D part;
> > +     if (!skb_can_coalesce(skb, i, page, off)) {
> > +             if (i >=3D frag_limit) {
> > +                     err =3D -E2BIG;
> > +                     goto revert;
> > +             }
> > +             charge =3D folio_size(page_folio(page));
> > +     }
> > +
> > +     if (txm->wmem_charge > txm->sndbuf ||
> > +         charge > txm->sndbuf - txm->wmem_charge) {
> > +             err =3D -EMSGSIZE;
> > +             goto revert;
> > +     }
>
> [Severity: High]
> When the source is a large folio, is the whole folio charged once for
> every page?
>
> iov_iter_extract_pages() is called with maxpages=3D1, so each call return=
s
> a single struct page. skb_can_coalesce() only merges when the frag uses
> the same struct page and the offset is contiguous:
>
> include/linux/skbuff.h:skb_can_coalesce_netmem() {
>     ...
>         return netmem =3D=3D skb_frag_netmem(frag) &&
>                off =3D=3D skb_frag_off(frag) + skb_frag_size(frag);
> }
>
> So page N+1 of a large folio never coalesces with page N, and each 4K pag=
e
> is charged folio_size(). A 64 KiB folio is then charged 16 * 64 KiB =3D
> 1 MiB for 64 KiB of data. With the default sndbuf, a spliced message
> larger than about 12 KiB fails with -EMSGSIZE.
>
> For a 2 MiB THP in the page cache (tmpfs huge=3D, XFS or ext4 large folio=
s),
> the first page alone exceeds any unprivileged sndbuf (wmem_max defaults t=
o
> 212992):
>
> sendfile()
>   splice_to_socket()
>     sock_sendmsg(MSG_SPLICE_PAGES)
>       kcm_sendmsg()
>         kcm_splice_from_iter()
>           charge =3D folio_size(page_folio(page));
>           -> -EMSGSIZE
>
> Before this patch, these paths went through skb_splice_from_iter() and
> succeeded.

Agreed. With maxpages=3D1, pages from one large folio do not coalesce by
page identity, so charging folio_size() for every page overcharges the
folio.

I will revise this path so that the same folio is charged only once per
message, including across frag-list skbs, or use a bounded page-based
accounting scheme. Tests will cover 64 KiB folios and 2 MiB THP-backed
pages.
>
> [ ... ]
>
> > @@ -750,12 +876,94 @@ static void kcm_push(struct kcm_sock *kcm)
>
> [ ... ]
>
> >  static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t=
 len)
> >  {
> >       struct sock *sk =3D sock->sk;
> >       struct kcm_sock *kcm =3D kcm_sk(sk);
> >       struct sk_buff *skb =3D NULL, *head =3D NULL, *frag_prev =3D NULL=
;
> > -     size_t copy, copied =3D 0;
> > +     size_t copy, copied =3D 0, sndbuf, skb_charge;
> > +     int wmem_queued;
>
> [ ... ]
>
> > +     sndbuf =3D READ_ONCE(sk->sk_sndbuf);
> > +     skb_charge =3D SKB_TRUESIZE(0);
> > +     /* Account for the head skb before admitting the message payload.=
 */
> > +     if (msg_data_left(msg) &&
> > +         (msg_data_left(msg) > sndbuf ||
> > +          skb_charge > sndbuf - msg_data_left(msg))) {
> > +             err =3D -EMSGSIZE;
> > +             goto out_error;
> >       }
> >
> >       if (msg_data_left(msg)) {
> > +             while (skb_charge > sk_stream_wspace(sk)) {
> > +                     kcm_push(kcm);
> > +                     if (skb_charge <=3D sk_stream_wspace(sk))
> > +                             break;
>
> [Severity: Medium]
> skb_charge is a size_t, but sk_stream_wspace() returns an int
> (sk_sndbuf - sk_wmem_queued). That value goes negative when sk_sndbuf
> drops below sk_wmem_queued. Two ways this can happen:
>
> - setsockopt(SO_SNDBUF) lowers it while MSG_BATCH messages are queued
> - sk_page_frag_refill() fails and sk_stream_moderate_sndbuf() shrinks it
>
> Wouldn't the negative int be converted to a huge unsigned value here? Tha=
t
> would skip the wait loop exactly when there is no space.
>
> kcm_wmem_charge() then does a signed comparison:
>
>         if (charge > sk_stream_wspace(sk) ||
>
> That check fails, and the head charge below returns -ENOMEM. Blocking
> callers get -ENOMEM instead of waiting, and non-blocking callers get
> -ENOMEM instead of -EAGAIN. The old !sk_stream_memory_free() check pushed
> and waited in this case.

Agreed. A negative int returned by sk_stream_wspace() can be converted
during the size_t comparison and bypass the wait path.

I will normalize the signed value before comparing it with the charge,
explicitly handle space <=3D 0, and preserve the wait/error semantics after
SO_SNDBUF shrink.
>
> [ ... ]
>
> >               skb =3D head;
> > +             kcm_tx_msg(head)->sndbuf =3D sndbuf;
> > +             kcm_tx_msg(head)->wmem_charge =3D 0;
> > +             if (!kcm_wmem_charge(sk, kcm_tx_msg(head), head->truesize=
)) {
> > +                     kfree_skb(head);
> > +                     head =3D NULL;
> > +                     err =3D -ENOMEM;
> > +                     goto out_error;
> > +             }
>
> [Severity: Medium]
> kcm_wait_memory() is not told how much space the caller needs.
> wait_for_space is reached with min_space set to pfrag->size (32 KiB
> on 4K page systems), to folio_size() from kcm_splice_from_iter(), or
> to SKB_TRUESIZE(0) for a new frag_list skb. If sk_stream_wspace(sk)
> is positive but below min_space, sk_stream_memory_free() is already
> true on entry, so kcm_wait_memory() takes the vm_wait branch:
>
> - it sleeps for a random 2..HZ/5+1 jiffies, or until the next wakeup
> - it then sees sk_stream_memory_free() && !vm_wait and returns 0
>
> Nothing checks that min_space bytes are actually free. kcm_sendmsg()
> goes back to start, hits the same shortfall and lands in
> wait_for_space again. With the default MAX_SCHEDULE_TIMEOUT the
> timeout never decreases. A blocking sender therefore polls on a
> timer instead of sleeping until enough space is released, and it
> holds kcm->tx_mutex the whole time. The head skb loop has the same
> pattern with sk_stream_wait_memory() when sk_stream_wspace(sk) is
> positive but below skb_charge.
>
> The sndbuf checks don't account for min_space either. wait_for_space
> compares min_space against the txm->sndbuf snapshot. Both
> wait_for_space and kcm_wait_memory() only compare the live sk_sndbuf
> against txm->wmem_charge.
>
> Suppose SO_SNDBUF or sk_stream_moderate_sndbuf() leaves sk_sndbuf
> between wmem_charge and wmem_charge + min_space while other messages
> are still queued. The request can no longer be satisfied, but the
> sender keeps polling until the queue drains completely. Only then
> does the sk_wmem_queued <=3D wmem_charge check return -EMSGSIZE. If
> the psock peer stops reading, the queue never drains.
>
> Should kcm_wait_memory() take min_space and wait until
> sk_stream_wspace(sk) is at least min_space, rather than for
> sk_stream_memory_free()? It could then return -EMSGSIZE as soon as
> min_space exceeds the live sk_sndbuf minus wmem_charge.

Valid. kcm_wait_memory() currently waits for generic stream memory rather
than the requested minimum. This can cause repeated timed polling when
positive write space is smaller than min_space.

I will pass min_space through the wait path, require enough live write
space in the wake condition, and return EMSGSIZE when the current sndbuf
cannot satisfy the request.
>
> [Severity: Medium]
> The admission checks above use skb_charge =3D SKB_TRUESIZE(0), but the
> charge here is head->truesize from alloc_skb(0). alloc_skb(0) goes throug=
h
> kmalloc_reserve(), which sets *size =3D SKB_SMALL_HEAD_CACHE_SIZE.
> __finalize_skb_around() then does:
>
>         size -=3D SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>         skb->truesize =3D SKB_TRUESIZE(size);
>
> The result is a few hundred bytes larger than SKB_TRUESIZE(0). If the fre=
e
> space falls inside that gap, the pre-check passes and kcm_wmem_charge()
> fails.
>
> Is a hard -ENOMEM intended here, for a sender that would have waited
> before?
>
> The frag_list skb has the same mismatch. The non-splice MAX_SKB_FRAGS pat=
h
> and the splice -E2BIG path both check tskb_charge =3D SKB_TRUESIZE(0). Th=
en
> kcm_alloc_frag_skb() charges tskb->truesize and fails the same way. That
> failure goes to wait_for_memory:
>
> wait_for_memory:
>                 wmem_queued =3D READ_ONCE(sk->sk_wmem_queued);
>                 kcm_push(kcm);
>                 ...
>                 err =3D kcm_wait_memory(sk, &timeo, head);
>                 if (err)
>                         goto out_error;
>
> Unlike wait_for_space, this path has no sk_wmem_queued <=3D wmem_charge
> exit. Suppose the unfinished message is the only charged object:
>
> - kcm_push() frees nothing
> - kcm_wait_memory() sees sk_stream_memory_free() true
> - it sleeps a random vm_wait of up to about HZ/5 and returns 0
> - with the default MAX_SCHEDULE_TIMEOUT, the timeout never decreases
>
> Can this loop forever? Each pass, the SKB_TRUESIZE(0) pre-check passes,
> the real charge fails, and the code goes back to wait_for_memory. The
> sendmsg() or sendfile() call would spin until a signal arrives. It holds
> kcm->tx_mutex the whole time, so other senders on the same socket sit in
> uninterruptible mutex_lock().

Agreed. SKB_TRUESIZE(0) is not guaranteed to equal
alloc_skb(0)->truesize when the small-head cache is used.

I will remove this estimate mismatch and use the exact charge at
admission, while keeping allocation failure distinct from budget
failure.
>
> [ ... ]
>
> > @@ -809,65 +1067,144 @@ static int kcm_sendmsg(struct socket *sock, str=
uct msghdr *msg, size_t len)
>
> [ ... ]
>
> >               } else {
> > -                     copy =3D min_t(int, msg_data_left(msg),
> > +                     size_t budget =3D min_t(size_t, space, msg_space)=
;
> > +                     size_t padding =3D 0;
> > +
> > +                     copy =3D min_t(size_t, msg_data_left(msg),
> >                                    pfrag->size - pfrag->offset);
> > -                     if (!sk_wmem_schedule(sk, copy))
> > +                     copy =3D min_t(size_t, copy, budget);
> > +                     if (!merge) {
> > +                             if (pfrag->size > msg_space) {
> > +                                     err =3D -EMSGSIZE;
> > +                                     goto out_error;
> > +                             }
> > +                             if (pfrag->size > space) {
> > +                                     min_space =3D pfrag->size;
> > +                                     goto wait_for_space;
> > +                             }
> > +                             copy =3D min_t(size_t, msg_data_left(msg)=
,
> > +                                          pfrag->size - pfrag->offset)=
;
> > +                             padding =3D pfrag->size - copy;
> > +                             if (padding &&
> > +                                 !kcm_wmem_charge(sk, txm, padding))
> > +                                     goto wait_for_memory;
> > +                     }
>
> [Severity: High]
> Doesn't this charge every message at least one full pfrag, even for a
> 1 byte payload?
>
> The first fragment of a new message never merges, because
> skb_can_coalesce() returns false for i =3D=3D 0. So this block always run=
s for
> it. skb_page_frag_refill() sets:
>
>         pfrag->size =3D PAGE_SIZE << SKB_FRAG_PAGE_ORDER;
>
> That is 32 KiB on 4K page systems and 64 KiB on 64K page systems, whateve=
r
> sk_sndbuf is.
>
> padding is pfrag->size - copy even when pfrag->offset > 0 and earlier
> messages on the same page were already charged for it. The same page is
> then counted once per message.
>
> Some consequences:
>
> With setsockopt(SO_SNDBUF, 16384), sk_sndbuf becomes 32768. msg_space is
> then 32768 - head->truesize, which is smaller than pfrag->size. Every
> non-splice sendmsg() returns -EMSGSIZE, where it used to succeed.
>
> Without SOCK_SNDBUF_LOCK, a failed sk_page_frag_refill() calls
> sk_stream_moderate_sndbuf(), which shrinks sk_sndbuf toward
> SOCK_MIN_SNDBUF. Nothing in net/kcm/ grows it back. Later sends keep
> failing the wmem_charge >=3D sk_sndbuf and pfrag->size > msg_space checks=
.
>
> With the default 212992 byte sndbuf, only about 6 messages fit in the
> queue (about 3 on 64K page systems). Before, roughly sndbuf bytes of
> payload could be queued.
>
> The new comment in struct kcm_tx_msg calls this a "conservative page
> backing charge". Since shared pfrag pages are counted once per message,
> isn't this double counting rather than retained memory?
>
> The documentation patch in this series only says the maximum payload can
> be smaller than SO_SNDBUF. It doesn't mention that a small SO_SNDBUF
> leaves the socket unable to send at all.

This is a valid compatibility and accounting concern. The current code
intentionally charges the complete page-frag allocation, but this can
reject a payload smaller than the allocation and can charge shared
task-frag backing repeatedly.

I will revise the page-frag accounting policy, avoid duplicate backing
charges where possible, and add tests for small SO_SNDBUF values,
non-zero pfrag offsets, and shared task-frag pages.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/cover.1796043121.git.zihanx%40nebusec.ai
