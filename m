Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256208;
	b=nLeKmxKzwRrUjI7lXTiCdzBEB1tVvhqq5AhEfPPY+PC3mnQNJ1qdAVe1+B9XFD+EvOjH
	 WUVucaROLG68qOuXAk7GFe7LvuyrMeidykx6fCt2BqpfTyzhtT+nFtp/K9d8LO3TuW1do
	 MjphcOh/ZPxqUSp1N3Ox8EP3r4BP6MMSef+HtQ1PN0GCZbDGMH3zcw9rviNiznzsJYj3+
	 ErwWxcFfHu663sjtB1W+ybnW3qsRYBbgDO4BRSVOIe3WKPBz2/YOY8P+O2BzoTHBLzI2Q
	 mNnhc6n2UFgQ+f3qFFbQunxK/uqxz+kUcec0KjlLdtoB21OCID3kVyzfgtnFsEgRBug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=X3V5klWqQ7maWPOFqSo5AlUbLdYEBgZfODtIQmSbwvMGp5NdMk/AA/R/IjVaH6qJR4gq
	 TNeq7cJcLUfFJKucR4XBFArtQ0tYrvrKggNYbhluOqB00Tz9e6OaXLO2IP0OKpX4yGvFl
	 h+nvXsct+rauUiyhL6FVMG8iLDvEByoMQTfNZqdfSo+68qX/2nso/hUqm2mguVxsn5EVh
	 Sw2TvkjW1eQrcPM6zv3i4hpk2Y9L23CMB66ENuvLOCVOTGA49XyUrXR8x+r3Btkie1nT/
	 ScE0I2zUYYhaed4RnCCg7iFszrxNwPB3nw1aekH1lcz2+oqcaTw9bZMI/u6MNglp38A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F3F606A684
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 00:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F3F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFNk82410095
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 16:03:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jahhr5jhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 16:03:27 -0800 (PST)
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48fcb657f32so8139236f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 16:03:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=pMX/ZFWJMtTqdVV29XKMuqOvyJJGtoRrbCxSDsqcG1Kq+BPdfwg+qyRPwdZwGysCD0
         Ke+ATroL8ZleZRGoqzUq/uNq91nzg5u7GI/EU9PkR9jM8K+NxsnLdicUArazWSryI4wZ
         CLTR9+807w+IINn0ELfOBNUVU6rT16AVF8PRjB7cxdZYhiaf6k8e52i9GY+RsksyplOV
         7ZhuhdWlfuizb3MfqHNFFHs+bkbFCf4cKV4dcfoN2N51FV+q3f+nNzhhla6Mdol9xAF4
         37TxX164EmvppIcBWPfx3WYsvSjSJeq9zF68IEelGkXXl8E7BVQseIzkT3jJ96dbisNF
         jHfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=XFBSDLUVb4qkBw3wVPS7rsY/cxM9qTUrpOR9KUyHfew=;
        b=pGC3MvTcX/XM5hZd8P2G6LtiBFspn4GbRGWkXcsg+lONBvmwmK6G7hs4T07O1D/wc2
         q8r2kWrEtjfPRCLz8aKpTa7WdJtB6sVyTUneK0qBhp0G1GjkhA3W2YCzF462UJVJoy2O
         I1Jw1XX61TVvx8SgFFsCe3HDdhdGmg4SYEyYLvR6cN3xddkWzbQoEFW1UzkzpocbuJ9b
         pxsUEEdweHxry8ugOQu/yu9bcMn8tnYAe+zpLOvFiJlLv2YgkSiSD8uo5vq2x/4z+rDo
         uxdpxoqn+aiEAUi+s8so5ULrwh2zlObxwwp6ysDAuODkjpTRGczbKdy1SkylAZ26ymP/
         I80A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=RlFnfe/bZpu5SMSzheI/NTrBWQyb2fLkWQNiNjyjDmQDrNGlPuIJHK9U/VIFAWDCDH
         8S68UiooBy3tcTINr1CaUwmcFHXqIY6pMuWqoylq+SDTZ3AjH65sySXyqw/M2rV8DX5T
         +gKrLxbmGuxEOUY5hmo59wJfGKQ3/87KPvt92URDq/+tj97KpfaSB6Orqz8tAD38U2xB
         6YgnImLzDza+zmOt1s/zyM2YfsGHAJKSoYYfKHIoXsrWzBc7N/ERtgwIw0XRz9ihv4wj
         KU5afcFlZSSidzAEUqRdHXMeeTFhY4gXtm9AkXmoZkczvaaNlfw1KXF8yH9LSfdPSHfj
         v+Mw==
X-Forwarded-Encrypted: i=1; AL+hErF9qTSoKX4llSXRA60KAZnjuOv4nIheASAmP+sGZ0FaBRVLwZUZnInHC4n1BK2/9i9vtnKQMOTX4rU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f4EMgX2nqdIC5CiMbYDJwJtnE2tIsfoQphKS4OrYqeNfOJqk8
	mkvzdc1bO5wD5TBn3lv9nRaQHOgWJ7rUHiJS5Ko3VMx9pVD4wl8ycck4+y8PMLlFgKHppG2rpXK
	uh02IJEzz39Ob9q0sEVWh37yj9zw7fX9uJIN4GBd5cs+qWE4C3o844FSOX10n4tHp1ZSq35qc3/
	zy29dEHDsy4eYbh9JrrDQYwcuiR/3klzX3Qns=
X-Gm-Gg: AZFdTZdy3ckP63UdEDxgZZbJpAZINnHtfYltodArgVrUZnlNc0Ee6+6T0kX6dfFfoP7
	H3tBIRdRbMcwHriIJ6d+YrawlnmbDnViCUvyaxuwGJbL2PgkPgaUs7D+qgD6BCXLhW7c14lRHPZ
	i1zCIO8w9koMQUMdf95mj5Jg6Gb0kCQnz5F0LNqdZSk834BjZGTzdYEi9cg/d+JzPZPd0oPtH/Q
	+ItD7ftLFGMz6XtUXv6wOj5L4CtLMTc
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743585e9.25.1796256203630;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Proofpoint-GUID: mCcCdrhq9YQQ__JfYqsqkCPAOjY-bKGh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX8eQm2gGQZ7sw
 4INHkhpXuODwYXt2rB9fEkdw0forBkA6dESbs5FMZBpshCuzK9Zc6W7rCO+ZXR5eKo6aqeBltpF
 cGPqWDhVqMpIbdDHeZAUyg0CJraxz0Y=
X-Proofpoint-ORIG-GUID: mCcCdrhq9YQQ__JfYqsqkCPAOjY-bKGh
X-Authority-Analysis: v=2.4 cv=XJCl2ghE c=1 sm=1 tr=0 ts=6b10b1cf cx=c_pps
 a=C8Sa+zVB7PeSwznsLr31Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=eYhU8IiCvE_ms1W8Tcak:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfXwhmq5TIO8pGK
 e8kxJ4ipQPlfyOGwC4eFJ4lmJ77qjmux6YBIai6TYBd3LID+gv6U5Lomgy2az9Nm/LXkFtLMspB
 h97YNIxAK3CeJNdxUgNfLJGlYZ3TE0NiBkIILchdv1iErBJGYjF3THikZmHSZDaEa1S9Kib9Quy
 tC7GQhPktK3vZPE16igoJ9HFsFG8C3cF17xdnndzx5pSu3p+AP8dNJSWTGoyzgXP6ZfnEXZSU/A
 A4m1Po0c1t9fXLUM3zoBGf6Z4pOWHWII671Itq4P+dcdNYOJWMIEGFvz5RxtvfGjwjb2FzXn6k9
 7sbL9r6Blk6WEUpRNONO2mLaHemvpOYoH2vdvBkGm6toI2c0/gJ+0rFLclBbNyaycDDO/B8BL01
 83mt+a4n0+4XBSALNKeil1ndW1JeDj8rZMOppL45dZJlvNWLb507PfhRq9VB0zakkgI1NpE+9Wt
 jf8R2z2cfSLRFILQJAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd
