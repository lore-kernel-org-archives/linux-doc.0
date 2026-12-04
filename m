Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427959;
	b=oYWLKQtTky4xRl7Joq+GxQfwistbCHJDJVHYcz4bCwBFFYYvFyHxG0Ej3RQAnAbmbKBO
	 sGakOrue1y9CzudNSxWx62qkoPYsMtszDC4Im6jBzJFCjeGt42xc3SdtTwAoUqtuh3ADO
	 Qe2rPJBTjH8NciZxP6wUbSKG1TKJMhk6htgO0E8v8HQ3jCq2dgeUOcfQ4MEwGRZN4Hb0j
	 amsOdYqkKMUnWhkLGRvocG4UTm51PYJXur7eq2lp9YIJV4T3d2uQzFvPgf/HllOV35DKw
	 FmNMnQVyamBpKdJUiwqLLAL3bxWXmQuPF78Ke5ZTuI21FPfTjyBtUDKcQERPY/5VsIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=MuAwGwVJq6Uy3d+ZFNNyT30+G44eINEkRyxkrbDPYcRoSnGiXlVJs8PKwkarJf8BquoE
	 2h7OyZ0vXs2br1KYp/c8lFvr94fxStj015xHQqJ1Z9QZP+7z7vmr5aHs0pjggGjOUw/Ue
	 Gm6HQ97jSvTI7FPsECLSoZzRkpDh43ZujoFAc5c/q5InD4Yg6T6YIrY9iaUP5Gr/g79AF
	 N0Sd/W53BJ7XzH+NQw8qjsKNlJlny6dcfCeWvhzySxE9PgvowWYSvIqviMeKokB7y6jJf
	 BRxvV1v+FHtf9VOY4SfKW0A/5pEjBg6zVSBQwThbJ0LDdL5rO4LvYMCal4w6eEuvMCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2284C606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2284C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NApG8465254
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 15:45:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq9n5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a073778890so1062902b3a.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=FUbYSDV5vsTQf5iRov8KZh6whUMMH9SGq/33HSiK01KIPZQD8wnW2NJJ9MyEL3dn1m
         qs66RRHBMtE2ETHAYVIOHuJL+neS/vGP6Dixp84xEXRHNDZgdhZqmq0Mponyn1Rqrdy1
         amx+hU00gfq6p59Fvos3mGiWuY57CfspOhbA2oEePSXBQjKkMLwe6VMM+jqpfw6R+El4
         s+fR053J5hrJzXpffS+AgOPzfTaD2VrmHlVcTfABQW48B/Za+EO3xl5aukxfZJyWeQRN
         uhpT35BKUBqj7vrCpDbVb3+eCpaW3BHVAGF/mxUk17aJteHM86z5yrD7bD0tLsFTzyUN
         9vIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=BiO3jI8+Z3Q0InJLP4x2Y/TSOIY81URAJba+SSks22o=;
        b=fb+1UgV1P2EHctzOA7ZVydxhtmX1JDSJBbHbQgq8XtSWb7/+8HG/bX6VvxTt9YmUhL
         aDAJnrjMm7zfRBi504MnjVmlb8qo1xP2eQqr68bArDHGRElxltPCpKlzMnpkE681bVVq
         FyXmCZNg+nvCOe4qLSlccPpcgsDBTBL4ptlI6uAp7k6K6OECa0HKqcL1B8uv9mi4U/PY
         PKjAVRrIxWl8qMcY8SxZuBOQpIXC1LbQEHDKMKzRcJ1BzMMsfWGayEahQyvfg+Mm4BJr
         FWh6WJkJ+AaZDN8qGveJ8evuBXx88JUn6rTnGnCX7KHKhz/PgcOSjCXr2LziO4TGOX9l
         6nXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=Uj5xMT1Q7LTJ2uyqkbEUBZTBAxbsvB7IY3aDdC5ycOsU7VGclMw+cSJGplrwyu+f74
         s7UswAHvJMYdFT0DXlmPlOSdqFsPsPh0Ts0J2e+WYKnPhdQS8hzzcseUKyt2O4ppsS4M
         xea+Cmy8jxoLAbqqg+Vr3oWlI11TUnYcgjEpqLCl+hyZTN84FYQS4ByOOEulFOv8C2o7
         gX2o79IjNSBzCxdQhvK3BWEOboEr+jU+Y5h7+1sGlmfIZ3dOHhLvOXW0F30rGDo0VEW+
         1wHr/DsWSDDfjLS3Yis1Nwt+x97FU625gPUTfPlkdM3KxTEwBu1KtpFo/XOh3JR1XlW2
         1mAQ==
X-Forwarded-Encrypted: i=1; AL+hErFh2aMjgK08o52lcs6EktkXGWRq9ct6waDwfZoMoLgZlus0YsMLr3czJFjmzhLxcblzeDE2HMCi7L4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkvHbXNVDs9g8wIbtbMwCfOVsZEQlMfDR6J0HaXKaBN6wBBN7Z
	zThKPlT6Qbjc+fkZ9TpmRSa4KiL8K6B9HwQY9vc+CCumsRlFL26T15K+vhPS/fFDZj758O+D9ka
	mlCjj/+EEO7pHdRzNtjqKo4/vdr9SHEb70273cUEwUQfJy7IQD9ZX5rwX+3XwL1JHOj99DdAyR/
	3owkkkJj8fcSM2epe5GJkCzAT957PIJHPqrC0=
X-Gm-Gg: AZFdTZdt/tb0mWnUBWycyUTKznD/mBDJzxcj+vezg7DrB2GaG4BH1v+r22OsNosu1A/
	NNXMnNI9VoLyF5U+YjoCtnQoAs1iyExHExqg1EflEL4Yy21G4WsCPucHyqqCUXLleY1L1o/ELXx
	Eu9xyRQ/+JMvKIGVJFNROqaT61eEFr5GGdzSW2YfyMnBjjGdUyYhNO2meo8cE0HcifLsycCr0ZM
	2b0eImYMLRVOPp8InVKL8DekvtuN/WzikoCkqhB9U6w8MTiqyU=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692737a91.14.1796427957791;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: T01RBfkvHEL0_9s29upPwT0G3hT5N0Xg
X-Authority-Analysis: v=2.4 cv=HovjiETS c=1 sm=1 tr=0 ts=6b1350b6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX4p7MS1Aa3dM2
 ZHZkn/8fzd0m5yFrz5GqFBhhKCkMP+nyueunbNcVspvKnWBG8lTi6dMcVellYKspGgYxECnv5mn
 CoC4nx4ISbctpOUj1xInGYIYBr7B1LE=
X-Proofpoint-GUID: T01RBfkvHEL0_9s29upPwT0G3hT5N0Xg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX8pTw84TrAH7P
 YnawPre94tM9YEFpdHbmmxn6RxcNQ0+TvgY9kd1kRVmdOK1gI6fgxXLKbFwlE/ldrZb8y4OMF7D
 N4Hv9+yKTdCLJlHQel4xs2WtvJRg+3zZ7MzD+jxqFaTKiA0saHnjV8gP2A4v76ZS8/yibxQaE8A
 nYzACFy9p/2BAuZq1fIvFTyh2l/FWSAOGKywwOzJciZL7QuYPxsWMdteliHL8Lrx94C6binUneN
 pznaJN3x9A1TzX3D7G/CN2ZCN1WG9SJdLDUM5MteM0xOnTiqxM/70ZNxtQ/PYIKzVX7RCiJAUow
 dDAWthLRGvtAO2sZFK1y/B79vY7A852NLTfTWHTwTIYIgkNNnrsYTn/KGD44VtVV5wMdo6IXXPL
 13GvCmRQ1EAt3TyZoLLXVJGvuqAwue/hmwwe1FreqwYtfZfmKAodIuRtMv6mwawZ/fXSOfWZDAn
 MFN8HVpF/NeGiCWAKJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd
