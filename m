Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=BWEMe1CcYyaqMpsG8kmzQul/pmUrUQw7mQO2UGSqGxmgRm2Ei4eI3cswvsiRt2nICzTw
	 KeuuT1QE2J7lzSognEUSL+sQetKURdUcPsDVu/EXfzTPGlGV0nqNHvegV7LYA8qq7SIQQ
	 98IPqWs2XZrz1ztaTniC+jw7/mPDhZw1fzywGZBlAvWD8ElmO5owcU0S3/CTzUCrLWjLd
	 uBIFnyym7kcpotY1tllj9rWA6lajD6iU3/15wIvMjbAx8MHf5KqWxXHTRxLZLiJ7IZ5Pc
	 knfSpw1T53BTSO+YYDwdxrbjSCkGbUhTtxi7eGW6e28wuw1Q0Qvd7NADDkteMKDQTJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=tGe+t/SMDsM15fb4r4yg74iFyWuuLe9kEns0m2DzpZccSxWcXUbuo5JGNQVjdTiYJhLw
	 oneFJzDsl5MlaU9IrjTPX2qmC+7o7l01IK0WyG+A2Sky5+kOqR5v8p+PdWTvT86UeD5Ru
	 7pOpfFs2Kw7e1KUM1hK1qfK4VdPU/JdeM5rftFVLCqfUhVZPmKv0MsOgyT3egLyx4TCtb
	 r/w+2AqhRes6daP8RejjNIT+B18mlbMttWMaGzPJZ4XtfP2IkgQzGM0wAbVOylL8hPxIf
	 xqiAatmLofG9BTf0d0ralXFvUWyi/9gQxTl45oCaGiASv1SgBDk4SV9/39vrYMYB7kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD980606A688
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD980606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVn2J2971486
	for <linux-doc@vger.kernel.org>; Mon, 7 Dec 2026 14:05:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jceysneu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so218450b3a.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=jMGRwFyIF9A5p1FMNlPJo8YT74FGMzBM2RlmNC8iR7yHta+ZpPxbKMTeDas8PFk91A
         l1z8WuHnyuXIyWI13Fcgm5Rf9zs7uD8ez+wuAXWbyjIPFEwv37JOAfWYqoKdsdzMmDq5
         vz+sNwMza8Hm0F16fnaQvpB64ZrXDwaX9u8qZc7IckS0sbAOdFYHY4TRZnOsFejw7IOu
         RJaQBkYFrqLOhsLn1rUdndGC5QPPzpjTBfSbceT1ecqoE64fpxUCR7kJg60QJooYTHiv
         eVdlTqjoxcJvc2aZuKcULBpCaZylb4h5ma8Z82D/8r9iRYGwxFRCdWyBxozpAEcPE+r+
         fu4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=mVcLd0IKbM3JXLyovjWjt4+9FT4IlaYwZjnqRDS1GP8=;
        b=E7xy4dkeYzsz5nuM9TsxGrqpRZRstJimkaRDQ9wIAqQ9OyfWbSvhbCE0JUwRv4DaoN
         viAhNjfwqVg/p+aWU5I1mVAN9ckKDs8uWCVxO3MBR7znnrvZ2bYhwxZyfcvcA8DeezA/
         4VrJJofBb5yh37DcHNplJXHwbOponziSkq+t3GW4vBQlAtsqCoHBO2TDsY/hvHTKlAun
         5Ub8qYB3TQLwi/ayN0xQsDR1wTZjdL5VKUxbPV//nUdyNHqsm1S+07sDIs0GiByNSbN6
         49RK9f4tYo1BG5FdlbAPA+8hBj8I8kaEMTzPFbKO0LF2PniLyTDftN6dbC5LyWwNi0hO
         2ruQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=GP15GJd12t1L+q8iEUZAdAnC3pjc/Ngpsie2wY/3JwWzQXoIRYxXmhTV2m+/8YK12g
         6uiO7oD5dCZ2SHwhbjuEj7lPl0SlQ2/XdxqjYYoHS/hkZvhvaDnZ7wLfka4d7uCDoD1J
         6TKYDpEmUdxHzVz5+UJsb24X8RJ7LYJ8/IMQ6GyG/nrgRQ+x13AjYnp5N+o8T/s1oL7Z
         t6kxob73YFMkj4QJYOyZdheM1dwAFflPAiPJjKVkUKZ4KtYO2B+9PcLIvzWKHW7YXsG5
         X6i0SudjDAEdts3/qDvzcQsLIMmCWyDe1q7LNVgn1dCpMYfQNY1DvjEDUPxwIE6JWuDV
         2e4g==
X-Forwarded-Encrypted: i=1; AL+hErGrpLZj5Gdqad4dYyeVmRGrQ5tmXf0aFXJhTVltDbVNwKKgSErZz3ZxB6w5CJJWb0H4kScAFoSFoKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8srZIG3460C143U1K41MzPfO1Ha6VP7UIrtZD/FGUez1Cwdzde
	laWQFipNBOU7ZpNHFnDvokU9pAXIvaVZWOztqg9UiERok4Wxvb3PAktqNzeSpvvk+Lb3VmUU2h2
	vitDVt/Z2V1eHveGCBXPvPzOrnitj7d+lwnmDxgr7/RGOPFDTG1oNO80rPaDcFrd4iq9JdrTKvv
	MYh5bhpRbaAdrn5l0xSKvBurFDat/fJ3jdyPo=
X-Gm-Gg: AZFdTZc1LWQb8ZQphPYEQvuKY2lYnGdfDeepUcHW8kyAzbgL/PIqckxZFPVbJMc2m/7
	6DNHojYqOflEji+mm+n/75c/iLgy5dBZ3R3Nj4EhAhDEbUxDkpnAsd7rJLQ/0vixIHhQjLvV5P3
	5Srw1bt18NCogoauoXrpPWkjp2BAZmNt/Nlv094A8Jjv92EsbiqhtP7EFOWT5h3ybUG+1wHsH6O
	O8VWdr319AaKTonOeVmNc0vvnbsu9oRmfmzidFie3HfWl1Fb4g=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458891b3a.21.1796681144615;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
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
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=CM2/zhrD c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8SGP4cGaMbUk
 E/tzAjcv6OiwaHYcVVuIwq7w4OfAwOe5IB2qqKa8xfhZxHsGYIFJs869zoDmHYhwaWdBVt11ikl
 wiiejnqSFezGWhhaE3GFGn49pPYMsdE=
X-Proofpoint-GUID: WyCiFS7LqixxyQmIbmNjd7rqreJF-ZuX
X-Proofpoint-ORIG-GUID: WyCiFS7LqixxyQmIbmNjd7rqreJF-ZuX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX/1UZhwtBYC7U
 Uqloqf5rSgBKY+E5Y+ZzpXjn9STRBbul94GLscigp1AtgOOCJy9TiFlPhhVI+wWOf/VmJPBkEmL
 mmbPgGQJQau/l+r7j20rCqbvQjXDzoO966V68ftIYmWPF4Y3mQNzS/synS5DCUocNfkdBgzyVc3
 2U1wSZ8/YckldzhprRJP0oier5Lx+G7kYaEoxYEEBj9/Nw20PdqSB26Ro1zQgZNLfWM986B2qkw
 NKiVhnQeSXt1+4MqeNCHvRn/6GNT7eeqztdHsy5yFp7prAKDa0v2BRi0f8Rp3ezau9ALeiSnJlo
 fSxy0A5jBnKQqUrxmwVaCsQz6EcGGIEZx/5g4z4GVT4ferNqL1ijmm/zEpuNR1fV/NtPsmk9El3
 0tF/1c0+B7oMlUOhCbtHXn2K9VaAcAsGHe6LOwWMDvdSek8C7+WIfbzrl8USQHd7DYv7VkZkP/7
 S19lkZ2Rl7jl0s4hcyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd
