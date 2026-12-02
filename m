Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240112;
	b=20DXzQP4yVJZYuRJ0ppXc/VNPh++qTFHHZNcYs1IMEb+AZ7DUI28cgeOUbuh+lK8AE4H
	 5lZpZjqIto43TtyBiYOQkFLuLomMyktPq8xwqOpzK96WBuQq/c9Z+E38Yh+EejfRmnvn7
	 nY6Er9NGVqL2qRfukX1orJauzIZ8selD2hjvAWXRNoyzy0si4wWx05bx+olHgUOVAqDoK
	 0TbNs4EWNW1DaWhqUD9mqKiq8W9GMdxO6tD3nbuQLuUxNQaGu1obrAeXg3dLDe+/Hu2DB
	 ZxvhFWmbN12gfIUk31y82at+70ziWOc1PZvbrVmLmyL/DOM5vxObx88OLUc8qPaW8Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=pQZe0mrZmIt9cS/ct1PMJfkJBZAvWl1GKzNb7K3DOgl3L9OzvDOJeZpXe9YB+2wqLxNJ
	 Iw3esXQFGNyKJwKjT1H86q52TCtkqGb+osM/oGvqlT1lGIDE1E7oWWeNSAFAGXH49uYiq
	 KmASpzh+Z4YUK23qhSvdFxzYB2Nx+spTPSyr3HTp8MqVNf6r5EEAAJpm1KsxpQzabi5pv
	 XCjJ7MZUTreeu534Iy8WY7FNkfd78BaWTKo+DvxGjns8XHzgVHT0nYLUzOgMwS+f9dd/8
	 VS8TA9mzWmtWXqvMoeX2VD6gvgJ56yM/YkyCJ2/5Q2/sHlHuLxSuQMGsaQMV76ikKUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFE8606A32F
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItVBm2105200
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jahhr3nbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0467a525eso105528375ad.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240111; cv=none;
        d=google.com; s=arc-20260327;
        b=nocBxf+b5qVYgcfhd/V+N3k4dIz5jLaDBSJAHpAb1RySAC73Z3rwQbEU3PSmcONLYY
         mzsoHfZp6PNPdiNqg9vs2v7e1UVHviI6u33zBUX9En0bC+4PXbr7VqvzughgRRmLygvB
         izTD8fCgr06BjGZ+7a9b7TEaZclRayD+xe+RNQoFNmvFGeqt2Wog9jI6qPHTTNKoh4bF
         9q5Hl3qvm6eb9zgx/VGqi/jaz6FzNs4OBAdkeu7HOCwycm9u67maxnA+pGrO1hVT/D80
         2czlFOrWXo/Ghp17DVUSrjmnucqXmKEK8RrpSFTawxbqY1/q3ymRPFXxnkcLWfZQDCKH
         O5AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=/rKxpRdyj05dQ/tfo2S++geL0Uz9oTlTfCw89nmSeaI=;
        b=eLFljscmUFtBeaseZ1GnLB2X/zxbfsj2VW+3yXG0arPqxzmKuf7Yikc15DrjNk4YKt
         RL2ZO7v6U/oleMTE/790l7qBShdJ/TW+Edjur5Ffi7GmDri+Lx7zV6zkxBMoDzrPKEhC
         VdipQCKhua/h2tGRxuDibxLqv9zYwtr+ruhCEL1e383c2qAjLJlUjLkzQ6gay/UZlsx3
         fFcELzOp9P6074koKZ8P7sSyDp+L4mUIS9da/N58mQuZcV0OWWqsy9OIx/tC30sq9oYK
         32NqX0aXFj2tnoZ2e6usaCfoIvZceV8pW+z/Efc2oA6RkUAuHkp7LgR7GMzrfiaNhNKP
         gRnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240111; x=1796844911;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=UmZg40Mmk0Ayp/YbGkmdmAwESG0LaQMikZgt21nNhzKG8rxjCUCYEhTVoi1m+TUSkS
         d8L72x2DV651NmK0eujAMK4zpgfbJvXOD1/wxUkiNNhvdPBfjdY7vyInaRe+jBHXILOx
         CKvNJUj5GUibBkwY4kNedaYGAUb3ZxCrn4gPSp78lzv46wWWgsSkr7Rk06tqOCNQvM3I
         o+MAw++gF//qMe3eHhcWL316f0c4QcbKtEMFZu1mUcZJuz2tNIzsvtw6OpvsbpLzzEqU
         62O2DWY9tQfiLLCkynpuyeFkqZpJoRRhhiv2DXO4eAF4XEeaiAYyZj+u+8UYXWnVXLL+
         Co9A==
X-Forwarded-Encrypted: i=1; AL+hErELHWJlZ8frfYY1W3pC/jkVK640HOwUwYONOQuSC2e8zB+Av+Rj2YUmTDo7qmkBQw2lvHMgo7PbUKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JQ/RnH0Kov8l/MMVqYm/eHT3jZrhHzsUMpvGCM/xamzAFg8lC
	KNl8F3LTy2OgLV5WxTacdUpQ0oL9CFo5+u27Pj/lGHhkoO/Hk7GBd5wVEB1zJ4N5CRMXILcMuhH
	lFVULupYuuRJlaMLtlZOvBP3Bf7JeGtEhahQE120wv4OPnt98YgjFoY7G+a1kLpR5Mw1y5C1bRI
	MW+fJ2Dh2n1yGvosvb7901WqzAUdIq1kM2aV8=
X-Gm-Gg: AZFdTZfNXr0t0xMrncFHrD1ezz4am9+3GNQnGwoIyJEBABBYYXb41fM4qa+dKy2a4Qx
	kCRnABu4DMJ3qG0S7dcTIpT7BepY3NUvi9U9f/aeEdHpOP1iFkzrlxzgrn+anhpD3EUIksmiQg6
	lmMB36V+uVM6RSnj74n5QQc0ZI5kzUfk/l/J8Cqeg+PjWfPZqJ4C9ehe6tPy8ufdynPxVL2B/VV
	AVpRkprNWaWQkSW9pMDTr7P3IXsbvTP
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463494a91.59.1796240110377;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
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
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: X_n7S_iDkDFWz82qjzwx03kmf5fT0x-v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX4ni3WBmC2Dvj
 7kAz/FPjdQXNoJfaj8SvVJ7/S/rqgwkV+nPNUCkMsrQYlDbMPeBITuyNiYJndcE/zwUqPVoYBSe
 GnUv9wMwbk6vlMGHEQ60kz64QYs8JkU=
X-Proofpoint-ORIG-GUID: X_n7S_iDkDFWz82qjzwx03kmf5fT0x-v
X-Authority-Analysis: v=2.4 cv=XJCl2ghE c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX0ZHAwOtYpEOG
 enSw9Mbf6158pwXpFVzA5MyYPsV5P5PsRFi4B9hl4oz0pVwqoHZdJk7UJ2doJ30CPxJiQLQEVxy
 1v7gdXvMh8iCYEaR+0pnogZfUckCYC44bbhjhZln7f0nEGgYiyNXqzBJdia2nlNEFNi/62OcLv0
 IbY4E6GsVqLzFyM3p72ahOeaYBg8YGqf/bTKMTDxneT4nbglC7eSCNyXEoOFsEGMYvH9J+Mp1BW
 VzIutxjyep9NCgfEvF5IS8ECxqB5KP3oz61qNpQFO/Ua8zKDJzQUDgOX8rIKXKsqvtsHvuh2nj+
 EesgJ4d0FlyxspNXhkbWrDvj/2sHQ9CJe1L/+XqW+OSJeWQjCcQ6phuLB1xnIcfMG/fBI/OnilD
 5pX8mlqvzHl3YFZ7ynsztf3oq7NDx04lflyoXgsYc+dwnZD9A0H7LU1FCzWECVyA9jraJLUN84O
 mNkDAB/eyiXw2o3bLmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
