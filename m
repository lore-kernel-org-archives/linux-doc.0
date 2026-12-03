Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319751;
	b=Gs38MjeRD7b5bg5R2tqwiLCKuiSx/fo4Wh6cbWsl+7hp2UmSSsd9hjAVLqds4TVV9vs7
	 mIkEr1XRpPBW4vpqVF3HxylH2QN7mjRE4FN/KWsSaxnIVydO1p2DGZS3VWIyZI2u2Np8i
	 A+foR2sIv+KEInnCUJORU4PUwhqUEm5eqWX3LxvSNieO8eUnQLqoSHKte3c0vfsqL+UbY
	 ma+53g2S3O6QNebfC1ocGdqs3tmr1BNEEIRPD4UG1MLCeWRNdvAoBj21eYY194P9gw+GF
	 fgUaewZOtxHOubBUdflnPLb3lox5drd9kYzBj7XCarO5cYVGeLdcxMcz5mQrH8+/LUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=ybo/hTcIddvT/pxLFP8TzP9k2Rfbx9/iGCxmdzFfs+4sOGb3uRQHl75G4RlL+RIzVxkX
	 EPYn4fnlQ3zjpF0w0ToB+4OJGd8wSkPzoiB6ta13fxwqw7llIQSC6ArAbvAgTXC3EHldM
	 M9J4NcG32iaLB+W32jMtiyYBnurnypy+UVgUwYbFhnapgIS43v/dylc6YYHZHEWLAQY/Q
	 LcXyAhL4H1LckyjP3G621hgJCl/cqlzakvDcRGA9N6tAgWnBSRnyhd/Ml+J6P3GyecJ9X
	 FZYykvJh8vJI6IYga0QMJbLkxrfPX50UbkG6fxOZNkVxCfIEJ1CVAcLGNT9sq8G1hCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32A5606A335
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FocIv2352103
	for <linux-doc@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jawbvdda9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so1385485ad.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=CbrLXsS7c00J26Bdujoos9XK8ZRAO4fhOiMTLP0j03QINxI5Z64TyfGaJq4ZxytTYV
         F0i5V4B1UsGYJLg7dolJ6RaRrKxFOK0p6mnAZitAcGeSxK6M48IsuYo2IyWaCFrK3waD
         f8ggTNBcppNWHjXGJ67oOvfbl3cva3pt1ZOwHRM9Ubyv1KpmpSGQIhLAOAiBqmo/ZY8P
         Odc1cj8wbrlPSMCufvz5yTfPYzTBmcpj61j8MZIe+9mcLnAYvapLdWMwgQUbgdbt5kQf
         wOqt4OSm/Nhy31KATdP7H00zwYQOaHSsQrKniNQEB2idSISxe75FMnT6c1QnpOI6yk0w
         5eNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=FwpS4ta/S2lgbF9RCMYX8gc/gK21hzXKKy7PJxh2hJM=;
        b=p/+Zv1nPjvFQwPloKqNNZXpzrfsfsflf1aq+jr9ztyKZ+QLYE2T/IVCZV5ARuqsqWR
         6F60rs5faUkgGksSUQvlWvR69CeyvJ5U9mSa/oYLoYR3PRWlxSevMiuZkP3V1kn2Nu44
         q1jTGIe/1bQ6W8YNp/JwWuaIN34wiUq1SuCtgd7EGp4CX3TiBbA3GwpoKAC/TaoUymbm
         SNNcrY0GMrC4RhbDy8Iz1BjkeVS07kHHuagy7Yv97r/jy7BXNiQLmkFGrya+EUqctzr5
         1aDXz5cy7YsFtNra8e1D3yZtoWRHfgeR0Nqj1r/h5sQTlgeTmynT3Ls5qff9j8MuMBfU
         dprg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=d5TCaucuCP+hPNsV1m/BMqNwsctnm7Nzhuijmc/RFII8kmefO+Go6rRGJdaSalHCls
         /0zLECojXpAgZiIPYkgNVZkC+5JSjWggr0WBwAF2Zx4hT9ygZFMCFc1Nh6z94CGXDMFe
         MbQHwyPA+YwQIJXBAl1MglT4LLiYVfpdqgcAdNe9YqWFGzfvepv++xUFhmxJtykGHltI
         RdgT5xkoJTxAFC/0Q5e9CGDz6MpHQEk++QV8v0WXWREhwandZDMthEYzOmXMVnfov31u
         rg/1QDijM6YDvBnzLkn19QzLWkHYU0YZhUlScFay+4kUkDhcbIXUbmM4FmTqy0yw0qJq
         Rbjw==
X-Forwarded-Encrypted: i=1; AL+hErE0BCL9lkNhV1UPWQW4VZuMkBUDLlbjX9WeAL8hvuouMdoPCTp1kcwj0jMk7hlQH1Np8MAYUgSAkKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6CzOqRhYOkadr/UlGnApi/uZE7GEYUSw+n0hWOi47r5KIJ79d
	KrMDEOr8ww71j8nOy0AeMLCC+jlj44G2NZ6sd7zPUEyip/IodDSdIxczEWQVB4c0CqKgLZDkPlJ
	gbgXxKCcOyfWbg8jigo5grXrDBNhSVygs6ORkzHZLpBdCcu3auoMPk10iMvLcHlXKvOLuQFPUll
	RsPnq+WJur6iSgQ6lt7pbqs3R7i2HDcww1R7I=
X-Gm-Gg: AZFdTZctSgynfTeABKE3aTBbpYg1Pl8J0AtfQiJ/wM7S+CVGQMvKVN8jk6ZOXSi0tGo
	/y5sNRHK+fBS61QMgcgAv5RqAzDrV/NOumXB3BsoQQ9GxUeG3w2hAg/BavRJquHdssJcUMSX0N0
	CX+mQFHW/PpOApLKBGqSbYW8/gsBPASpA7fBYMBkUv0MwxDWtIPXjwQk7l2b/awBOcwj4HVnlHf
	GGczgmCkWNYU2jFxk1rB9RY5bM6sBLc
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741765ad.26.1796319749222;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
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
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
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
X-Proofpoint-GUID: CILv85wG1ywdpfcmDuyKipXhaY-RuWSF
X-Proofpoint-ORIG-GUID: CILv85wG1ywdpfcmDuyKipXhaY-RuWSF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX9yafoL19CN1R
 z7h6B5djcbi1LBmthpXI1w3MF0/hmmhlgHPfCzY+U26y/swOsGiVcmM4w+bU7AVBvPnXZwOVEQu
 ad2eWrFc07PW6F1n7oCZ6owsg6NmufI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfXzM7rHlrDrphA
 EDzHw1u+6bij81vNYHqitSE62BX2Se9JBhIYLBI4/LRYHcV6pK77dhESugelXPU+pq1gP0IiM2j
 XH6/aJiMdXy+BErZMgfWHlkRT+nB78fqmTjhtuFWf9QeYvljWkq9u9cE6mk1jB1+UP//Pb4hcsj
 +jqqV6qeLciSPtUdHRSgPX8zOgaPHHEMG9BF3V1cplWULlUB3PTwfPUAL5LyOqsDfmLi3jkvNoS
 6RmtLIuedswjhFHKyCKIJ5pBoofN2CMxUyCgXiCq1Be2HnGCpRgQWOfUXyThMPNOLlM/jX+d9HU
 R/QfpQl7rezsCdiKM/7SkC6pFi58hZw+cvuuoOXPJgguhI4O4TECNNmsYGlGxRxoSiwGG1catud
 Kf/W2sDSjQlHhjDE6mSers6AxWeRgbspR3kkqJtNEGGbx/l7v0l7COHS//NcAt/fJqGmhsjvw19
 qzoFcwFQ2NG72UBq0sA==
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b11aa05 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd
