Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704598;
	b=a7eikgRsw7v6k67eWj9lbh43CeauAV39EBUnYyATy+zMpeWx3Uws4JDBJF12j9LTNpDj
	 2ButXkbUV//x6XHUCqrDwa3c0fRv6Vsa6//vxmpgJvXMNnEXNelbymwp93XxJ1eTh0N3r
	 lbuV557o675kv5PmrsJ4xS6rwWdD2562PsYD5hWLo1ojLs6E16O8W+gsn2QOlYkqT9qyA
	 zvy95S/cPQm1nlVecxTQzZwRtygZ4a7K5/OdfP4wsYrbXWnANHhOjkyb70MjJNpc7D91X
	 hrCJc4OdZ4mexYbm41+d9Gd5ua/hsCmGuFW5hplGnIYiXAArh+cvYWN1YIoCuzr6q+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
	b=Qt4yV1J7kZM6bPrAbp2z10r9XHfQLXtBeL0sDzDyT3b82j5b3J5B0YQcR8HqFhJr5a47
	 A6IhvEFSW5lovpEuhldoZ2Hb1mgZXTPSw6KCC65IhmzTCPZIZdoTg7F/6UrMf22tnf/Ub
	 cnLQIPYUZPqTenbV1ZRmU2N+UvBW5qjmhVoVmfjCu564KrZvFEA9uCQccjYRZWeyBGjd1
	 n15PudD69xtlwk/Gk2gJwQPpZYPDVZO4se1PDx9pe7jmE39OXIJqbICWlbIIufj+Ovxmt
	 30F1rPZMD5DSfrvdrz7yXOT7/9BkkYiBSwHaFk6Pdv2uQvbi9ZNE02DdRD+kAhUksSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGWJ8OEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469AF606A32F
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 18:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGWJ8OEJ
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f037541aefso1037182e0c.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 10:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704597; cv=none;
        d=google.com; s=arc-20260327;
        b=jcomGEpWEtWrnj9CFDmhK2dr6wrUbYGUtqbqb22kPPuKhiuY2mmSkGAmtkRcGX0oIp
         r9TWvbwetLrBoGe3KeS2et3qBjQgkD5A/gKyt4FpsHzHUyWwJTaM+gK7Lasa0phHIf3J
         UoBsUCUz4J4NXqRxJdO/rz8BIUnV/9MfqWmWL8+viJsQHnPDCoIYxI6ieEtnE1P6ensw
         WfvXu5QNSGYpjS9zXuCX9MkEWBr/zWRjj0Ck8aYHEmJvlrY3ILsMrRM7yZL1Btm3JCvT
         64ivtcOlUdgzgfcWwc0eGLaLdb8Q0TmgjZh27SmlpWH/1Nnodl9BvBxhUB/P1KMmaX/M
         ilXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        fh=wdJu9h1T+k7J8bsHKK5pXOBpqoK8BVIGkf5mS9e8kRg=;
        b=GVA8JHpfrSVuYrwUVuslQh5jIlmcBq1nrDUeuQovS7lPcjzXb9P1jOVBv5BUIDOdix
         B/Hz+3bWIxlIfSetiSt4z4kO8pW+VwPaZYQXb8PO660bAozPWHKv40vKhCyolNZD3Rpt
         Q9A+QA0yiQWYIsCan1R50nClcsskfx/LzhVfnG1jQllTl5gcXLyVPXh00N/U2rkrBSEK
         zAjgcSCFzjEY8HKkexOVUyt7Y/oc8KxCKB9WsdfdUufoieq/J5l7PYAa2q9KQ3PhiZim
         Nc+EkeYrAxgQ+qT42HBmGA25nNOwUVqCJa4/du6+ev5hHDZzu55rkrvOucWV2IB7K0VS
         5tXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704597; x=1798309397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        b=zGWJ8OEJnbmvgISR/ZFN2jFnXBEEXKCzc+vuD0feABP2LngWs/JV9Mu9hb6Y++t/F4
         5DmIVSbpxEA1iio0P/MR0EL9B/2V36f8ekmaDNrf1dgxWuv8IcJ2Stsjl0skL+cCQPdh
         huLJg4rHVeDk3xlCtSON5+Nx7rDE7XKemf8mMwjTq65f66g3foB9B66aDIfUT17jWGD9
         Frd8VBi68+0BdfaE3QR3fmvFpdLgf5yul9SdFX+ZJ5vcbVkVNBkxtFEkR7pVz6mRAxr1
         jPNzrWAZjue+p8Be8JmG7TiW/EN9ztOB9DSA+n1yZ0r0jwevtUmkv5LpF5X8ZYrfRevX
         wkEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704597; x=1798309397;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OSg4QNqwtS/K2WLanlkzCiDpIp4RHVIGzzNEc0N/4ck=;
        b=x/dxiDcHrOUoWSS0t4GiSCjKb3Fuz1ymI1ITEAGRwx9rI4r/R6pEyHOBfAI1X4Eo0M
         Jvpqz64b09Y/css4dzEd2D0iJnc4JIYDH8v9z1gthC5ITtvLsc9g/ZXoYUGZnsJdravV
         pOHMcnRSUfHIoChhnuRQlZN4JcnZqgpu4DpfVxH4kTEAj7A6SpfGAvwLQpFVWxv4Jw3U
         UEFRHNpIzVOyUlCUwD+hIASZLjsmMDb+0wxExcdvOhzBZ/ZydsqMf7hmwhMvpMQouKSh
         2jn3txhgXEooHWlzEGI7xm27O19hD3G11DgLWjhdKXZ/APYdqTAU3X1IgtmxIg2nQ0u6
         9JqA==
X-Forwarded-Encrypted: i=1; AL+hErELnlIJOjpKP7m0RYv2H+0heCX5Co7QPdiRWLbo8V5E4QrgwrM8vSt4NwRgc/XlCKUesLzcTbX1GVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe68XcM87VawBnRZhls9LhhJO0P2SwpaO1E/ppktuCV6P/SURa
	8+Gzxr/JN6jThHhjTC0znKVZeFCey7sIk+BOsNmzb2oRxUMkDShOvMKt3YvJdlcge0fdgHdQw5r
	8OAd4vEhxhaPxLKKkmputbYd4C6wMeR8=
X-Gm-Gg: AZFdTZd1lZizhVScDXwVAytTZjgcWzxcJiPHP9QRvqgjgcyDgxML8jxfBem0eBvvkvg
	rI4SkOevTM2qnwXMqv7/TJOeZq5+N/4D6jvgw9GFdU61DroYjqKQRbMBqhWVm/mm8dJeHU1fFs7
	gQ8SI+10AMcEpTK3xOrgMv1yX8rfvBOEDCqHx1SxzoMiEmC0wQqMrv9wVGXbooc1JqS9esT0PwA
	VxjjySVSBwD1VRzU9Z07EATizYPVgCTbh0q1HXjAKGaNff/Gn2xo3hgV0TXuRXBPCE6dyKZqZ10
	7899C7M3Sk1EUwz9uQOlQmaVspo8OG/AZVbCfr+E0hgl08j9CFdHUgnTNtiF9mWiWAqkZGTfCD8
	uxHk87silA0MzvYZoWD7Ds0+lMAck9b3RGtyPszLBTU3/zjoA5RVCj7k/ZGaxXCtU7kWKswME+V
	apw6VMXIZ5AbRmUf1l8NbigbYk3oMewZkG/OxC/oeuUAoCtK4fVTXOjlCdsIU//BygPany+kAyX
	R6yIerB9VT4fG8eHEwNz8Ytw42gKM/mwZkSQtfUlL+o/J4bNkaU
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id
 71dfb90a1353d-5f1d89592e0mr700062e0c.5.1797704597176; Sat, 19 Dec 2026
 10:23:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
 <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch> <20261218165645.3d0311dc@kernel.org>
 <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com> <20261219072828.10d2e8bb@kernel.org>
In-Reply-To: <20261219072828.10d2e8bb@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 11:23:05 -0700
X-Gm-Features: Aa3M54rdeCboZqr7J_Q_Dv39AtnrTSyHzsTdg1J4Qu3ed3e_LD2ZyzgFv_PIt-8
Message-ID: <CADvTj4ormO7B6askCjZbxwyPAV2Pzkhb90QdfWZpyqfKUNDe2Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:28=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 18 Dec 2026 18:13:54 -0700 James Hilliard wrote:
> > On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org=
> wrote:
> > > "may or may not" sort of definitions are pretty useless for the
> > > consumers IMHO. The commit message talks about how hard it
> > > is to subtract bad bytes, but the documentation now adds:
> > >
> > >   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a tot=
al.
> > >
> > > So frames.. AFAICT there was some back and forth on this topic (why n=
ot
> > > subtract errors in drivers which need it), but I think we swung too f=
ar
> > > back.
> >
> > So, doing subtraction like this is somewhat complicated when
> > it comes to correctly handling edge cases, the values are polled
> > separately which makes things somewhat complex as you don't
> > really get an atomic snapshot of both values at the same time.
> >
> > We can do subtractions for frame counters but not byte counters,
> > in fact it's AFAIU entirely impossible to do for the byte counters
> > since the hardware does not report error bytes.
>
> I already complained that you're making an argument about bytes
> and then broadening it to frames.

It seems weird to expose a total bytes counter but not a total frame
counter. Especially when the PHY definition of an error frame is going
to vary between PHY's quite a bit I would assume.

Do we care more about internal consistency between counters for a
particular PHY or do we care more about consistency between different
PHY's. IMO internal consistency is probably a better target in practice
if hardware diagnostics is the main use case. It also gives a simpler
more robust implementation if we can avoid subtraction.

>
> > Since these are likely rarely used diagnostics I think it's probably
> > good enough to just report them more or less as-is from the PHY
> > registers.
> >
> > > In my mind the definition of "success packets/bytes" should
> > > be what was passed to the next layer.
> >
> > From my analysis, that isn't possible with this hardware as there
> > are frames which affect the PHY counters but appear impossible
> > to forward to the MAC.
>
> You're saying that the counters of the device do not unambiguously
> express number of _frames_ that come out of the upstream interface?

No, I'm saying the MAC is not capable of receiving some frames that
the PHY counters do see. It seems to be due to some hardware filtering
that can not be disabled in the MAC as this limitation appears to exist
even with the MAC in loopback mode.

For example a 63-byte, invalid FCS frame will increment the PHY byte,
total and error frame counters but can not be seen by the MAC at all.

> If that's the case the HW is garbage, and the stats will be garbage.
> IOW it's not a Linux bug to report the wrong thing.
>
> > > If we truly can't do the
> > > math that's fine, let's add a small asterisk. But let's _try_
> > > to have consistent definition across the devices.
> >
> > I mean, we can't do it with bytes on this hardware since the PHY
> > hardware does not report error byte counts, and we know the
> > bytes it counts include frames that increment the error frame
> > counter.
> >
> > I'm guessing precise behavior will vary a bit in practice between
> > hardware so a looser definition is probably the most practical
> > option.
>
> Again, I already told you that loose definitions are useless.

Are they though? Aren't these counters used for hardware
diagnostics typically? In that case even a loose definition for the
hardware counters seems like it would likely be useful even if say
the exact definitions of the PHY error counters are not strict.

This seems like it would be especially the case with the error counter
where the definition of what an error frame is will likely vary by the
hardware implementation. The MAC itself detects more specific types
of frame errors than the PHY does, but the MAC can not see all frames
the PHY does, so both MAC and PHY counters can be useful despite
not even being able to see exactly the same frames.

I guess what I'm questioning here is what is the purpose of a precise
PHY counter definition when it seems the hardware is not very
standardized in behavior. Like is there an underlying reason to make
diagnostic counters like these exactly match a particular definition or
is just using a reasonably close definition good enough for practical
purposes?

In previous discussions it was suggested that hardware specific
counter details could later on be added via metadata which seems
like it would be a more practical approach to providing more precise
definitions without having to be overly strict when it comes to these
phy stats field definitions:
https://lore.kernel.org/all/avsBVtVgsluPNpVY@pengutronix.de/

> Please focus on reading and understanding what people say.
> We don't have time to argue with 100s of LLM generators on the list.
