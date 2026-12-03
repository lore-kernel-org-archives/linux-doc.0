Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334275;
	b=H2Hd+57CW6FPwy84C/MNRc2b5761uPGZulZpHxx73Wou2hLmM/0xRoR2HMC2i/NwY+F3
	 K4xqUzeGIqlQrK5QDywYN0XTCJqeu166Zcest7m9+Z/9adk/tdMk3BN3irsWZL3FWgtz6
	 YTENS09es7eOmeSce2NS/w0BhKSP5+3YxM2LQjHNEw1C/9iS2rQGJ+bpo+xq4626FRVVT
	 v5dgwe8GLdSk6R6mHuufd9ciMizvcBBa0WyQ9Kjb6/rzYE2yz508n/TeNyN7Xltal0ifV
	 Z38IjbpF0RoHGbT7jonbH1egTsDvjHh8Qe+xypnTCoBQWTIfCbN5W4Njzle/6zYKC2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=Kiu/W9/yGo3NTkdf1V4+lLgPTNEMpseL56eX8x0tXK08UJDFtzILW3kcpStUPT1Y8xvC
	 b9wfODyfYAObj469BCWFNe2a+qUcbhS/i2Kikvh1bNW3BuilTiTB/LnoKOEGqm+ziPe6p
	 xOlnOJAcqrvJtzI1+WX7VsGAsFtaJRFJeeGJ/msk2Cn2+hvkRkLSaspteopXm9d8U3QjQ
	 RRJGzBL0BDQ6aW5e7A88q05DZpGb5fmdrFETVXaYjcNgRP1BagPRKmBiM7xzpX8XzoSqv
	 dg7Yf4tnsWDB140bjXYmNNC0uhDSwJDrsN+TVzFnxY0F1jzqpxDD8yUwCSEu0PoV8PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF69606A332
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 21:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF69606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3LBKTu084627
	for <linux-doc@vger.kernel.org>; Thu, 3 Dec 2026 13:44:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jbg4a09q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso194789a91.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334272; cv=none;
        d=google.com; s=arc-20260327;
        b=N7H85lvY9ozojtf7v9K7tsY4Wj7rrdvPp/Oy5OSH4f2y8hN8TVbvInDkwk0bKuygOB
         Sp6HXWKshYdZ+XK0PcU420Idga9XCNQoe8d7L48dZkIMqbWmzL4rQ6vEViLwrRCpjMBm
         S4XfvID148Vz0rBU3MliGRuLoTu88GrEZ1fWgoPQKFGQVpB7AdRaFFoYZR2bwg8/F6CB
         hmQZWqbH3Mvp4fOr1KH3Ijt6trE57oCV+7pkeixuiLy+0Fbu+cDU4mPVvml6cpszN+Gf
         a1BcfE6/p5shy0kzXqWGyLYp4R1xq7X+3e9e2LRuMkIVJPrKvvTvCndyFCOhqm47W2le
         v3dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=uMQmLt/ZWgF6HtuWjvi8dB0XLw8hplttShuD8RTiswU=;
        b=Ox2b//4PLbEmVDmGL1YkBM0kZ9/Im1N2qIS88CMq2TZWQ/6JTHoosPCNbuX2OFfEZd
         ZmMbgld6d2yuLuRXW8CXPncpc+jFOlExxcp9j1FM/L3Cth0iqSws2PpyznXpzvxh7q0j
         l3A52Nsscp/cTLBl6gzprVITfnnOFfI5luSKMO8nfbF6+ZF+ZBIneBLEXjkhqE/HjsPq
         kBqnYNBpeoePkRBkqghwjvv+JneqJ/NWYM6NIvHQxYLUiKfZspA8xD4sJ1eG0XBHVbZ8
         d37zGAJKes4X2L9dLesodsyzmy1D76WnJ6S31ReZbIO9hSX1Y9jqA6Hi5SruDpO9jTRq
         yXQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334272; x=1796939072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=x3Xwd4dSc1mmvJUxHs9qCPfiA5nvgxzYYBPAyqwFBGmWCjnHk+x1IxR0qOa+NVaJ0v
         plNKYfZbyVV4niQhk/cCubhN9xNS6EdumV4Vmgaws7wRz+3LiUNxpyEMOuowyEvMpwll
         0xZifM6kNCRRZSLRlySnSpz+aqEKmpue250jiWDiXikVZC9mHr+UjNHg2zbQhFyl7vQ5
         syEbCMLtW43tsNJ1Z3SFj+FDT4yLzzHDiTKc7yDSS00Je4i2YM1fmzZ9HzgIm63GscdR
         rDAZawd9krhYkTxhIhJ4L5H/OtDfB1srdyJikTP8NMeGlYKiYKkxu2k1YA6QKxacfvl8
         tmxQ==
X-Forwarded-Encrypted: i=1; AL+hErG/L0kW06H+Kf1L1Bm7dBaOaMpupP4m18zXGhq5LVh4gE6Vnz4P3zD8NC3QEV0r8Xgble2V9Wh0cH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ewl8xJ1oetSRWxP0/lH46SW3pMQ8yGXDfbVfckvaEa2eWrcoZ
	vr0f7ZAac8rxzMajEDyB3CPdmT5BCCoxWIqCorgFtwircPoxxH2skkYWW00UxTSOYkGm3MKz0RT
	2NgvU7aLv1d/eitG4Kv8RvYBuZOZEFg6ubQvN7QKbSxZuA+UpWnBm+0du0+KADXuqKWafJfbuuM
	DpLDA4FgvRylAiRjKhDsQgprwiwK9YfkBrs4k=
X-Gm-Gg: AZFdTZdij+kLdmY/h11KlMdxAjeFuB/NywwDOJVRAkuiZO+nsyS30yTVe5wUMG/l0sv
	W2R0Kqg7yWAHkv3vp73Oh8GrFmP37weUc9lr4Z3PzLgHosiLaxVH9i2d2o5jLZB/gfoyHhaCVU4
	4KpfmhWElNES3IQ3GCG5OHmSZu6IFRl0h6t7Wjabps2aeK/1BSI1YRnpUTsKniIzTs64UP2XrlC
	yjT2ajAexbjhKoX0DJfkQDRY7d/C0L+
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426139a91.37.1796334272403;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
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
X-Proofpoint-ORIG-GUID: KiZJPT609JDkszVN_PTmVpSGYTtxS-Gr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX6/rMojzerzol
 5La8FwcCySzse/xPPTmym1V5GP5KTk6pSB6eda/R6rObTjIAGBh85AaOjf4f2G8i162ilvlGS/M
 fdQiFcStbsQrOoAJngRmeizPSXnSFb8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX45IhSv2lSgbv
 dKKJb9Hq5F7bwvM/jHvzke+7qAc0fQBmsizWkQvC5c22OXIFRMqxL8ymy1AAiD3rEnMiv3BMHaV
 BLBgFB0ZLzBFF9FUdkz9WCMPElyZ1dOMA1seR9Rzo+4qZtdjioYNWfyo7lkcMMPRITbfAdaGidW
 CT9L4NIJDqHrdWjIk6jYSLMMM9B9ezoNUFgnSyCave66I+HIzvj4yrKrkX4hBA3SMr1iP3z/me8
 Jb99/vd7WMOWaXZhU0dZCI1kPCmA/v+kUaxN60QgVUKMAttYCzghH9R0NZN6OK+EF18NdIEKTUw
 Ep1JSE0Tr3RifaiT1Q4i/F7C0Yl1xDIo9YZJ48ke5+dx08AezYrEI9I6DHhaUf2tHjE7yAVtkl3
 w8ITFjlsl5dp4nnBlrkWw5E3xVDDzb+8yrUnbz/4bq4jQurq2hxLAcNgUQHg9XNS/B9ecu/198b
 TjGf2hAYX9KrbdPVvIw==
X-Authority-Analysis: v=2.4 cv=Q+hHcI2a c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KiZJPT609JDkszVN_PTmVpSGYTtxS-Gr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd
