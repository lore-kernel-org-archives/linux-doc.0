Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852995;
	b=Ir/JnwpCOytk7hcZd/YF2ZIXAwC2MltwxpOotvIgDu1frgLwF5eR1G59YJEBqhwyFtlA
	 HaiaVDcDrSUPmJm6g0lR9y0fe4PCY/oQfljO15KQE2D+1Pv+IaFI0ZmIewUs+Tvzpbf6T
	 XkzB0DgKsf1B8hQfnbcwOHofBKyUHk+s5WsKg57KZMYcLIzAhB/VvsYStyCqRNWoZkrMs
	 mEawcWc9yoxxa5XZEBqXsyLxvf15XhriWBtma3wtWjG0RhiZnAbYvrkpJ5GetkkEhQ5wn
	 yk78p0JmyTO5VHmNMIAErUnYm2unbZVyEVy58lhC+gVj4PdStDVbo0mn3pu4PlA3ueA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
	b=RbVKBJv0ScMBBTmGW9uBE1JDfHFHr62kxrnlcswPDlLgjNbMBvQliXjzL/aN+lQMmlSh
	 1rh3Dc65XWdI1IJ5aUS14c/4NNFuWLGT2HEoyj75/Tz8+rTiI8LE/S6P6kl+pbVsLkrkO
	 /vKY6CpMYBF15iMhTxSU/4zw1sJpiHLLJxtD0ueGxSeHUzmg2szQqfKtsPhZZTP6sbHNq
	 c3/OCcJtIuCPj4LrJ9pH3Wn/m7mN0qYYzw56xLi1SnZPLal95J8Rsf59xmhKWjRmj3gdK
	 j8VyZR+pnhax7LBcM9ifSNS9QrIbwFbs3s5MxIGwPR5+8P1Y21SRNNlJVndFH/kvy+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604DF606A325
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 21:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99f22e15866so896309241.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 13:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796852993; cv=none;
        d=google.com; s=arc-20260327;
        b=Tbf+CECiCSl17dgNl7G191VaKgY0oJEFZ39TSJDrEvWfOH0oNE7GWbWGMFBoOzoer2
         qhIICBXxUjXM/FiYUNFsRm6rxt+McSePXvF8D6L/CRDvPvKfe+1n0UbFNe9E5ryqFFqQ
         RVaNUH+g3uAtDPNJ9N8BvOEq5cShaKDLyibiU5GgzNer38aVCm3HDPUg4TJaOMe2LX7Y
         HQZZo8R6aDHlqXBXrhZqX5Yjo1AzFurVDTdRT6UoT8xv9oI4vOGv5GlAzFAKnU5+TrVy
         tOTWyEyn5BEYLGageD7MYwqdlL2aJPr1/xEVEjVFj8CJliU6F7kjvdlT1AwqOVZH1aj6
         cWpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        fh=Co7PAjgX2fmcHWHI+qtuekkmBdhbD8HfGB03LX+cQ5o=;
        b=YjW3pcv4PuaLHvzt9SyTZRpXWTYzbDGohdnYKjdb1CWfld9bQhFZhbiWgVrBGaKqY1
         1f7x0RtTGuydYWnCC4SEe57x7Wjm+w9NfSyK1+owPSTrtJCPqiMLNHxsRuz3Z8vR9DJA
         lJjWtqpfeg1D+5T4VS6MtFonFzsMg1k3QLRL7OS+3ajeqUT1FOwIVkEXbSfibNowU7tz
         EpSmE2piU8Fg2z3zpSvdBzdTEz6gfGG1KJC3EHs5ezXkywM5fp4zF71JJmfMuOXU9WCc
         qUInYChk6MqR9UFWIvdrp8QXnfGzShllPYullr/kS51SOxfk36CK6LrIkWBrOwUIUqj5
         lxpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796852993; x=1797457793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=JOGfCDVACZBq5vdiy836Zi9vJMq44+t95I1IRSnzBN/j7Yh6tSZQ+Q41hzioy9glcs
         f/iYHLLl9B1I5GiA87xKRCv8h0gssQ3VcxABlYh0pgLpaRSi+CDkUWLPgo8USdb3Ky6V
         rK0NKe1MoZDpswq/dFge/G75nf7wt55nHfIPYt7IfdeAqqYvtEwBDjOJSByIUXvCcBEE
         jzzdI2PE7sihZBJwd/aVbMTInP4dw5pqzDb2Abp2HIF3bE2HHnoKjbfQK9cxTVQ6fmcm
         cv2cgOKgP7sXlHC/2J6e2LBO4gRf5tUfg/ub/tnnt51hRGcmLuhcXDK4h9CWzLns5I8Z
         JoTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852993; x=1797457793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=ZTEXqoHhlDwrPYhYvOnmPpi1cTP2nFYHdVYpgBZeNc4jT8H+XM1M3D9W6VpO+DwrkU
         7mnoZjIbe3XFPoQrszKYvMjospzw2I+cQDk8etmy+MEtlh4nGrTdpS2p0JXOfWas6C1v
         MZzhtcgOMMR9Ww8FI+Vqz93ZU+byUcTtn4OOgS22/sAkNXvwGeNN+njenIVU/ifENAjD
         8NCPI1eLUCCuB+VEQKJQbioSX2vGmQZh/7y4FEqSsOjk55JV5PZL1NjdxmKD5WYcKtMx
         tcprPsdLPgNaDYGKmcUjlZHcx5aDlVapLa0RuPLpH7DrzDaM59lzpORH6igHX4m10mOS
         JjYg==
X-Forwarded-Encrypted: i=1; AL+hErGZNarcYj5gbcGJ2YTzzw5CrBZfGEDYY4R/NXPeaB+aTvopfClf4ZIkoHNDUq3dK9je3dVYa8np+mk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmelhHm+4x2XvnZQHtRFE1LmE2rjmeHa01pYXtEtQiHiRANyWk
	fPyNvz2YkIhm/wdRcegjkJCQ4xNWs9dUGgSOg9UqvDSY3AUzjvXrTjp695l89RceWamapu9nyVB
	5qfoIL6lQjNxGYgOjte+a6jCdopI/kU5tym+uN9JVjw==
X-Gm-Gg: AZFdTZeOiA/M0BAThC9D4TJ3i+02A/gxVWkH5bdQFeKybVnp7+ns1PrbxgMitePfmMQ
	2hIHef7vP8XfBrG9kgBw2dxQHwfv4tjYRgqQi5T17DSXMsGSPZQ6/C8g71bV62Cw5w6OPVw1ubP
	MeB3u96IKzJlcm2XdSyG8GRUbkyxQ3MnhcwORGUEWkoTNQVyhqX6AeSr2WojkodM7ca48vEv6ZZ
	esEeIMSzvHl2FnTvLONogdN2u5AnQYeZIxdV40ARwipHXFtRoMAJ7H6NS8yP2PMtewlwMPIwPr7
	enPO72QajOeEz+jr328/HnIx+Rq/UvXulTDj0L9VOr/7K885GafXTkKCw570zCFuuOHaaOMgLf7
	Q0k7YSVqgmA4wx/2Y9WA+7WSGOCN98Uxnci5sb+onZnvsY3y+dFeQ6PwUM9GlT9SrN/Kn0TvqRU
	le6Fyv57QU/DlfkeujJhuuQYIVD65ADHXF7HPwsQ0VW00i+4c+O9PIB6/nY69riwHt4tv6MnFTO
	k0q+6e92/NZBO7A7k3tcdfuCzMhB4k3mInURLCp0SayLVg=
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr2171589137.7.1796852993278; Wed, 09 Dec 2026
 13:49:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com> <1796814038.1.18709.0@kernel.org>
In-Reply-To: <1796814038.1.18709.0@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 9 Dec 2026 13:49:42 -0800
X-Gm-Features: Aa3M54pNeLK5f7wsbMebrr5jaZShyFad9VHDehSqyrclwSMr9DObxOKEaRS1hmw
Message-ID: <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from
 encrypting its own output
To: Chris Mason <mason@kernel.org>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
	Alice Mikityanska <alice.kernel@fastmail.im>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:31=E2=80=AFAM Chris Mason <mason@kernel.org> wrote=
:
>
> On Tue, Dec 8, 2026, at 10:01 PM, Rishikesh Jethwani wrote:
> > Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
> > skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
> > fragment decrypted skbs") first: otherwise fragments of offload
> > plaintext can also arrive unmarked.
>
> Hi everyone,
>
> This intersected with some TLS fixes claude was making and it flagged
> the patch.   The bots claim they made a reproducer, but I'm not sure if
> the race they mention below is expected.
>
> [ ... ]
>
> > +     /* Pre-offload data or tls_sw_fallback() output */
> > +     if (!skb_is_decrypted(skb))
> > +             return skb;
>
> It looks like TLS data can also be in an unmarked skb, and this lets it o=
ut in
> the clear.
>
> If one thread enables TLS while another one is still in send(), the data =
from
> that send() goes into a new, unmarked skb.  The next TLS record is then a=
dded
> to the same skb, because tcp_sendmsg_locked() doesn't look at the mark.
>
> The bots tested this with a module that makes veth claim TLS offload.  Wi=
th
> patches 1-3, the TLS data was readable on the wire.  Without them, these
> connections hang instead.
>
> The same race can also trigger the new warning in patch 3.
>
> With the change below on top, the peer gets all the data, and the TLS par=
t is
> encrypted.
>
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..63b91b8403e4f 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msg=
hdr *msg, size_t size)
>
>                 trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>
> +               /* TLS offload data needs an skb of its own. PSP marks it=
s skbs
> +                * without the flag.
> +                */
>                 if (copy <=3D 0 || !tcp_skb_can_collapse_to(skb) ||
> -                   unlikely(skb_frags_readable(skb) !=3D !binding)) {
> +                   unlikely(skb_frags_readable(skb) !=3D !binding) ||
> +                   unlikely(skb_is_decrypted(skb) !=3D
> +                            !!(flags & MSG_SENDPAGE_DECRYPTED) &&
> +                            !psp_sk_assoc(sk))) {
>                         bool first_skb;
>
>  new_segment:
>
> -chris

Hi Chris,

Thanks, the race is real. The application's own racing send() going
out in the clear is defensible, but TLS record data must not.

tcp_write_collapse_fence() only fences the tail at setsockopt() time,
and tcp_skb_can_collapse_to() checks only eor, so the next record lands
in the racing sender's unmarked skb. A TLS-side fence can't fix it: the
TLS push itself can sleep in wait_for_space partway through, so the
check has to be in the tcp_sendmsg_locked() loop, as in your change.

For v5 I'll put your patch first, with Fixes: e8f69799810c ("net/tls:
Add generic NIC offload infrastructure") and Cc stable, and reword
patch 3's commit message, which assumed the fence was enough. May I
post it under your authorship with your Signed-off-by, or would you
prefer Suggested-by?
