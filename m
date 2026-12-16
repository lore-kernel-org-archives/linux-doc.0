Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457995;
	b=G4BKJmOFEE8kZ2YHj+jCkBGBb3y30qyRmeTRpqCJx7Cs6wPM/OqhHgLPJ/zYeciliv8m
	 BsU1pxYcqQn5T6B7K++FFVXScxdpwr1cY7uHa/fmlxys78lZuMs5ybKApdRPpvkMeY1kn
	 +ArNQ7Emt/70gAP9sl6EtQAp5GGw+pRyOn2+VtFRkQcbQ2PsNHvPAnRGM6XJVX3Lgldwd
	 44c7n0+r9bpYPq4IftzNNQqPVxQUc6Kd4BpsEU+Va2XHnMTmtZVvyO3DdoHJoZmr3DnH1
	 Qjo+rWXiAvC8nzPvmQCOma7cNBSYgHbLxl7vbdwlT0U+yxfY0wBVUWIA+fOljKtzsdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
	b=Vfs6Wn34+2tsVLoy7d0YjMztZVO5qdaIVV4lPzu8wTcdpAY1TcMae2/uAhvlZ4jAjemf
	 sw4+8qpIke2ECTGRpIDzDhHG+kG2rAPIbCqJIFTu2RGTjne8WR0stAKxBNNKOB0KnquRL
	 vOEPfgyouJHyDRIZ52pUQfC8Dsv1TKRyGMhuss0YD/6LS9lCFPTtZPTpLgmPYMdYNkmu4
	 Q02tfP3hSBqrrDdrMuTa+lFi88JfavJ1QAkdw1rApBLL94T1ZkT66equmGgV8FNbaUl1t
	 KyFH3WKbJHJxBZA5aO581EcaslEGs/poBK/n76K9NHA7F0KMBQLr99M6N3sAA9DwJ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72618606A33A
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 21:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72618606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a184ef6f7eso2949241.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 13:53:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457991; cv=none;
        d=google.com; s=arc-20260327;
        b=jRiEw+tDO8qTghGWJbvdBtKnP6F05yBA33HJoudfzffNq1yZ1Zly1SvWWzzAhPe4ZR
         VSoeesMQMQwMzNkB0yrUGAbx3pQFGiOr4lpjLXx834GYKhrHOkai4UR7iEdbRpf1DYqX
         t7SjG9eEx8FjbztBHWjxR6Sb5gWPk/dIVFQkddRy1o+O2h5kd/OPr6U7350/bD0MdTlx
         xBhQkY16SW3TyaShLmVBhYxbs3SXDm+boYCYLJvpkXchlZNwyLLo1QWJZlCsxzoHTT2C
         yVtBIHZ7zPvwIL0sp0aCLJ9D/gCOOfiaRBywi022pgtNwGF3Vlt1Y2KMDdArpXRCEZ2c
         6bhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        fh=xb0YplGN1wufzxWPZOd9UD21Sqx3+3Rt0spc+nVvqHA=;
        b=MeeFZFGjLPzXWn78JI2Kam5h9GrfubWRKwEz7upgUlCs6bWU5g9Z+0NevbJR/fP8C3
         B4FIMy3VlrAZkjpHc43sXWU8jkNKbnZpHpUzVO7sKW/aKmpBjMuWO2hU9BwM7mWWXwtG
         5EDOd4Q6UUE1099kKEP/MkkFF/7vb6bEhruf9NwKFM8+jttBtI+aOJSqW9xRjmJwUt23
         QQ8teuw8ZzoXkVOirJbYjRt2mnYv9EV83h2Jhz0fRUZc/K+c9OLohaU2OuhO4W2SH/c2
         XGjVgnUXylFgQgxHZH0C7qSjjjxa78OOmhf1zNZmVzbn0n0XRlu3gSVZ12EtrJFJn2it
         XKgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797457991; x=1798062791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=I73eAuMY572FZFsD84rg13lS9Vr1MWTI1vlm+lwnS25rUlPYAueYfx5pU94EvXxpTN
         FK1lEyyiRihQsUu/GdeveBd/0IGnjSpXzwsj+7jio/IK/ucpL+94WnLoTZ/huF5nWgi6
         8ieDwZxgxj+3LExXfV7S4Go1Ix4FX44EfQVSvmcU9HMpABQ2QdRVEJkE8A/1ykU/ej1l
         0SgzLBiqZ640a7pgCfgyYFsanEMwzls0Rwpu10YgyLh9g7mv/uijIPHdCg8f49Y/cryX
         zemxppeBT3RmzFDMiFcsssaLWkKv0AxjDh7BvdzT8/AuvNGIlZymM6B/qYZhXcyfQbS2
         2AnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457991; x=1798062791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=VeehfdTEKvQ3wovaAbrnILCXqcilspJFkU0o4e+uklTxAlw22ZqN4gqkWsPewYDkRG
         hXjXCbvCRNYP9uyVO4kt1lvI3vehJaMg2iAgLZrHm9w7SiU0P0wl1olaX9sRYm+nuEEK
         CrmPZEqACKDxH27L/t34aEAaZgZupTOiC4Yhqe5hb9AuY5AT+snnknFfdU6kxY9ics0P
         lQVDwm786lY1OZW+lM4+xY7xbtUlbkqsZ6jTwUAw+e8eQ8AJZQQpE0fO9zbYDmNw7TQt
         WPoanQ3qKnPTD6bVhgVvsqZDkcyBcozds/gGIxjpGE5OFGfNCLaztndk2rLhi8sSbzne
         lOvg==
X-Forwarded-Encrypted: i=1; AL+hErEjsY3znAo9Kqo/gtKpz8kWCZbvnACBXzV+rZ51zuRat7WsH7elfezp4kRU0x0NbpnzMLky2Jl+TWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Eo0LM6EztDmJB8jspdtCugiIU3fVhNo21gkXuqGj8kdj9G3z
	1VBRFrlgg/oAkH6vM5t6/oRSWtzqnpTgXShuytRqs8ARx0CileGnrj6aqlrQtArc9jfkruU/ugz
	rXM08uABhEeUItdDMvWmLkc1Gfjrf59rFgALB3GJlrg==
X-Gm-Gg: AZFdTZcNiM6jKj+7PMMr6qMLesLir6JoN5u14eL7C8gV1nKgcM4mTOqR2cnAy3QMKk/
	fBbPNrV4y8eWpABeBf2mxzzTqB+xZEDdxZcg9E5Ag3NgYp0/nlKECxet4100aHni89OJdoBd9lN
	nGU1hsJT7+NfN/rkdNPXw0R3MKpwEuep2QTeIigIa9soLZBKi8OxWbWgPLxDQFfj1Epe5Vcjc6C
	PSZYJIPlbQ015ZE0mXcqkv2F/ks68mwsT21naGMTbsNzN8uDUIL9nZfQMiHZ4vLp/AMNaDEfk7z
	87IA7+/OpMoAWdr/MPTOoa/XMlko7jpp7+Ayacq+GSXfVZTMwdw3BCg9ryVpMr5TYluKtACZ/44
	eanmM9RMYK0xYnNFTOcr3+Jabtu+lQ/lt03bT8JZH25b+iwG9XXZw5j+g/uz6hFoFrmcZY8O3hk
	iWnllNU5ut9FLNv7JlgUs2mi1Ip0ExX+ZV5e2T03QWWopZq0b9N/LfeGoVqh6RGc3sCQURqAlvh
	19iHqUxi8UZIjKA1hiE2DWvuZYVRi204QVuw726TfXQW8aGoYAS+R68563yXNttOng=
X-Received: by 2002:a05:6102:3f45:b0:7db:7ff1:e2ec with SMTP id
 ada2fe7eead31-7dd5fbd8ac5mr595615137.34.1797457991221; Wed, 16 Dec 2026
 13:53:11 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184843.1791918-4-rjethwani@purestorage.com> <179727713389.3136.7102682377466809800@kernel.org>
In-Reply-To: <179727713389.3136.7102682377466809800@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 16 Dec 2026 13:52:59 -0800
X-Gm-Features: Aa3M54q7ter9a-P7Ao5h6FEJ_Z6Q_yu80KPg44opxpI7PfsqtFa9isaveP3V_XY
Message-ID: <CAKaoeS2icTVikEutA+1dj8XMYf46Fvriw4h3hjOCwcijaAHgHg@mail.gmail.com>
Subject: Re: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt
 fallback output again
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net, 
	john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org, 
	corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im, 
	rdunlap@infradead.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] Since this patch, tls_is_skb_tx_device_offloaded() in
>   include/net/tls.h returns true only when skb_is_decrypted(skb) is set.
> - [Low] Bonding and cxgb4 used to steer all packets of an offloaded
>   socket the same way.
>
> --
>
> tls: device: don't let the NIC encrypt fallback output again
>
> This commit adds a skb_is_decrypted() check to
> tls_is_skb_tx_device_offloaded(). With it, drivers no longer apply TLS
> offload to software fallback output or to pre-offload data on an
> offloaded socket. The tls-offload documentation and the comment in
> tls_set_device_offload() are updated to match.
>
> > diff --git a/Documentation/networking/tls-offload.rst b/Documentation/n=
etworking/tls-offload.rst
> > index cf0e599c06a12..1c4becb6d3ea3 100644
> > --- a/Documentation/networking/tls-offload.rst
> > +++ b/Documentation/networking/tls-offload.rst
> > @@ -138,6 +138,10 @@ through the driver and which belong to the offload=
ed socket will be after
> >  the expected sequence number and will have kernel record information.
> >  In particular, already encrypted data may have been queued to the sock=
et
> >  before installing the connection state in the kernel.
> > +Such segments do not have ``skb->decrypted`` set, and
> > +``tls_is_skb_tx_device_offloaded()`` returns false for them, as it doe=
s for
> > +the output of the software fallback. Drivers must not apply TLS offloa=
d to
> > +them.
>
> [Severity: Low]
>
> tls_is_skb_tx_device_offloaded() now requires skb_is_decrypted(). Can the
> driver branches that were written for these non-decrypted segments still
> be reached?
>
> In mlx5, mlx5e_accel_tx_begin() calls mlx5e_ktls_handle_tx_skb() only whe=
n
> the helper returns true. The SKIP_NO_DATA case there does:
>
> drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c:mlx5e_ktls_han=
dle_tx_skb() {
>     ...
>                 case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
>                         stats->tls_skip_no_sync_data++;
>                         if (likely(!skb->decrypted))
>                                 goto out;
>                         WARN_ON_ONCE(1);
>                         goto err_out;
>     ...
> }
>
> The likely() path now looks dead. Any skb that still hits SKIP_NO_DATA
> would take the WARN_ON_ONCE() and be dropped.
>
> chcr_ktls_xmit() is reached through the same helper from the cxgb4 sge.c
> path. Its start marker branch was written to send pre-offload bytes as
> plaintext:
>
> drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_ktls_=
xmit() {
>     ...
>                 if (unlikely(tls_record_is_start_marker(record))) {
>                         atomic64_inc(&port_stats->ktls_tx_skip_no_sync_da=
ta);
>     ...
> }
>
> A decrypted skb should always start at or after the offload start
> sequence, so this branch also appears to be dead now.

Agreed, both are dead now. The start marker is a zero-length record
ending at the offload start sequence. A marked skb can't start before
it: only offloaded sends set the mark, "tcp: don't add TLS offload data
to an unmarked skb" keeps them out of unmarked skbs, and TCP split,
collapse and shift preserve or compare the mark.

So mlx5's SKIP_NO_DATA can only be reached by a marked skb that breaks
that invariant. That skb would hold plaintext, so the WARN plus drop is
the right outcome there.

I'd rather not touch mlx5 or chcr in a stable fix. I'll remove the dead
branches in a net-next follow-up, along with the start-marker bypass in
tls_sw_fallback().

> The statistics section of tls-offload.rst still describes the counter
> like this:
>
>  * ``tx_tls_skip_no_sync_data`` - number of TX packets which were part of
>    a TLS stream and arrived out-of-order, but skipped the HW offload rout=
ine
>    and went to the regular transmit flow as they were retransmissions of =
the
>    connection handshake.
>
> The mlx5 counters.rst description of tx[i]_tls_skip_no_sync_data is
> similar. These packets no longer reach the driver. Won't the counter then
> stay at 0 for exactly the case it documents?

Yes. v6 states this in the commit message, and the net-next follow-up
will update tls-offload.rst and the mlx5 counters.rst entry.

> Should the statistics documentation and these mlx5 and chcr branches be
> updated to match the new contract described in this hunk?
>
> [ ... ]
>
> > diff --git a/include/net/tls.h b/include/net/tls.h
> > index 0b001b8ab1c3b..9998b55820919 100644
> > --- a/include/net/tls.h
> > +++ b/include/net/tls.h
> > @@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(c=
onst struct sk_buff *skb)
> >
> >       return sk && sk_fullsock(sk) &&
> >              (smp_load_acquire(&sk->sk_validate_xmit_skb) =3D=3D
> > -            &tls_validate_xmit_skb);
> > +            &tls_validate_xmit_skb) &&
> > +            skb_is_decrypted(skb);
>
> [Severity: Low]
>
> Bonding and cxgb4 use this helper to pick a slave or a queue. Now that th=
e
> check is per skb instead of per socket, can one TCP connection be split
> across two links or two queue classes?
>
> In __bond_start_xmit():
>
>         if (tls_is_skb_tx_device_offloaded(skb))
>                 return bond_tls_device_xmit(bond, skb, dev);
>
> Only decrypted skbs now go to the tls_netdev that __bond_sk_get_lower_dev=
()
> chose at offload time. That choice is bond_sk_hash_l34(sk) % count over t=
he
> usable_slaves array as it was then.
>
> Other segments from the same socket fall through to bond_3ad_xor_xmit().
> That includes pure ACKs, FIN-only segments, pre-offload retransmits and
> fallback output. bond_3ad_xor_xmit() rehashes with bond_xmit_hash(skb) ov=
er
> the current usable_slaves array.
>
> In steady state both hashes pick the same slave. The array can change
> after offload while tls_netdev is still enslaved, for example when anothe=
r
> slave gains or loses carrier, or a new slave is added. Could TLS record
> data then keep leaving on tls_netdev while the ACKs and FIN leave on a
> different link?
>
> With TC-MQPRIO configured, cxgb_select_queue() does:
>
>                 if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
>                     skb->encapsulation ||
>                     tls_is_skb_tx_device_offloaded(skb) ||
>                     (proto !=3D IPPROTO_TCP && proto !=3D IPPROTO_UDP))
>                         txq =3D txq % pi->nqsets;
>
> Only decrypted skbs are now forced into the regular queues. Suppose
> netdev_pick_tx() returned a queue >=3D nqsets. The non-decrypted segments=
 of
> the flow would then go t4_start_xmit()->cxgb4_ethofld_xmit() into the
> rate-limited ETHOFLD queues, while the TLS data uses the normal queues.
>
> Documentation/networking/tls-offload.rst says "pure ACK packets should no=
t
> be reordered with respect to data segments". The commit message says thes=
e
> packets "take the normal TX path", but it doesn't mention that the flow
> can be split.
>
> Would it make sense to keep a socket-level check for the bond and cxgb4
> selection paths? The lower driver xmit checks, such as
> mlx5e_accel_tx_begin() and the ktls tx_handler check in cxgb4 sge.c, woul=
d
> still require skb->decrypted. The double encryption fix would therefore
> stay in place.

I looked at this, but a socket-level check in bonding breaks the case
this series fixes. tls_validate_xmit_skb() passes skbs unchanged on a
bond master and runs the software fallback on any other device.

Take a socket offloaded through bond0 and rerouted to a VLAN or macvlan
over bond1. The fallback encrypts at the upper device, and its output
keeps skb->sk. With a socket-level check, bond1 then sends it to
bond_tls_device_xmit(). tls_netdev isn't a slave of bond1, so the skb is
dropped, along with the ACKs and pre-offload retransmits. With the
per-skb check, that output follows bond1's normal transmit hash.

On the split you describe: offload over a bond requires 802.3ad or XOR
with layer3+4. __bond_sk_get_lower_dev() and the normal transmit hash
both use the layer3+4 hash over usable_slaves, so they agree until the
slave set changes. After that, unmarked segments rehash like any other
TCP flow. The packets affected are ACKs, FINs, pre-offload retransmits
and fallback ciphertext. None of them needs the device's crypto state,
and the drivers' TLS paths skip zero-payload skbs.

So the cost is reordering on another link after a slave change. TCP
tolerates that, and a socket-level check would drop those packets
instead. The "Out of order" text in tls-offload.rst is about NIC crypto
processing reordering packets, not about bond slave choice.

For cxgb4, marked skbs are still kept below nqsets, which is all
chcr_ktls_xmit() needs. With mqprio, unmarked segments of the socket
are now shaped like any other TCP flow in their class. A socket-level
check would be safe there, but I've kept one rule for every caller.

v6 adds the slave-rehash note to the commit message.

I also added the backport prerequisites to the commit message. This
patch only works together with the two earlier patches in the series.

> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210184843.1791918-1-rjethwani%40purestorage.com
