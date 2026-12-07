Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796680938;
	b=aHd3dUyM36D9dx0vy0XEifYcApixrJbTAzC1176CLJjr0hg0LwsY3VvLRQ4QHTYrzZQ5
	 dYt/kDdpM/BedHuvsVXbo/MLC63foFOliLGqOJcY3qS5HYsO6QJkt6oeNxngfIgSZKLWn
	 OyrRUeiuJMyT1N+a22WNVI4hnOI6dZz1RdBR/63WziudO3qupvVf7z7c+FUsxGePDHXU4
	 c6FfmW/QlJyFSSkTNgYzOaeatKVMV1uYZyRkk1mEbApT3tAf6IAE+86uQUjNoYOpgtFF7
	 8rNmZoigmuCSOq9+2iA/qvItjsipwCGW/2xP2KxC83TfUP2fomPX4Cl7VlxIM2k47gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=zd+lzKWj/rb2kbzKycVtiSnr8+RMpvN1HUcPaDOFk/CkfZqAl2QAKkT96QMDZPFU859x
	 UMpRQWvpKkDM9ZCJ+VRGjSJ8VN15lwuyyOa94oHQpgYk4cOWo/FqydUFozilRjPASw2t7
	 sLeON/2KW6odgVaLEzgk05u9gFFOJre3hDVLK0GCMh5Kj/KSQsDQ4hs43owO/GkZMROYC
	 oCbjHALS7aomOa2kqlAtxpCzDcZ+0Jog9foXj44V871zy+Zt5ZiBlqZ5fbpV7K8qQCmYb
	 Ot0y7+Av95/cvNnqFenA7FYdQQYvQSNdyqQFUbWxof8jKMXUd9q17d/4HXkt6WOr2ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98029606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98029606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVgP42374396
	for <linux-doc@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcjskv50f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3394498a91.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=pVK7rz0SuQ6lxe9uiMk+ojt9Svff1uLD+D4UrckbzzKRRWLGihW7ucYPopCDz/YNTd
         q89VM1nalzxYhCSqhDBWWwlYgm0MWG4vez7E26rHjMrllwhTQpyK+E27Ymor5axZvOwH
         AcvYRwlZBWYLxSSC+3BxGacMsdMLbFl8Q2Jy3q6Zv5hKa576r+90gWe1THqzjsLjf0U9
         kN7SDdniXpnB9Li+pSOhmnpFddy9w6pEnsWYnDUIg5dmaUPZ6pWwfInawrk5d/cat5Ed
         SKJCfp0vXZw2ODcSoLQwOwzQgCoJ06/93x+lx1xICCaR+yqjmBWGWqE/KT/08voJGxfZ
         OLQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=DaRxjo7v14Tc+2LbgaQ1p9uvCE3CUxftJzjvNuOB10c=;
        b=h5OxxrpweV0ES27h+ANVb8IykXR0GWsbzF05K/GEki4b63Es1JeYTM2i9M3kWc2o6h
         KEkKiQOkTujt1/nEqaSIJf+JBFHlTb5MnQqovsE2m8X/Ti21w3kwIcwmUN4Lsn2kpFFo
         F/n72WZz2FCX0/JNUBK3PwN2yFfollIgwLF/LCVNzGAY3ZELA5N9oeuJ7etGzOU1mqlN
         YJtnWEJ/KQLnNOtG7vhfKVcu24makbRLZYt8CuGSSTWqAtf8e9ijRCDKbPa/l5JbEcZq
         08AFY2mw7Yc1NW+WFROMtXj4P+jyFw9Fe0JU4Adjo8lYIguQ0ZQ3FVaSwdVZljMIV0Cy
         CdJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=MUEDDtTLx2DXaSP0b/nJZtp2ajrpP8xtD4c7ed/33CWGKZrk01CxJ2XjvYqKpp6+ch
         Lw3nwJPNRXOLAiHFCiIyJzp2/OtqJosZ/MAwlh5qdPo3zzLH200j+55c1v4cizvk7dp0
         LPlLkvFApFUoN/s5ailTDB4aZLqL+81GC86sKkvkCZMBvDYr52ajtXT/04ep/1mvF9hl
         afuvGcUg+WwSlfdnEipVgctvuuYDIjjMoGUHLsWk29Vx4L6pNdbXkhGDKkUiEDuLLgTt
         eP5YC92qExrO68aqch5+o544AE19XmzWm0s+9QqF7QMHTlAVCQrgxAcjP/U9ICkC8GoO
         VYSA==
X-Forwarded-Encrypted: i=1; AL+hErE5iwelzPoLBZjI7oWcGQ5nubWlHgnwL+gmLpGE0CyyuBzKZ2e3iGn4F6QmPpqURM6H1IwTPuDr+r8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmqzqVHIvZf1knAHZjUejveu2rlcwI1VgI4Kc7zhrU/SnwFM68
	67uQwEqofnoHznSlScHzs9FXVemShtmySfCvN5U4vLha2grrFN6sRNC7Sk78KTS9IC6xDBvKxZg
	c8SdFsMDc7hcBsbWTfe+/7v3+E5CnHo14nqicznNTz6rBCt2puoZweUAdnJNp9x+8KPTzWJhDyk
	KHj0nVjVjJJmyi3pyQsDGN3SeQLR18tGLuiFY=
X-Gm-Gg: AZFdTZcE4wTQqXhuWLhVzUWFOzyj+zzz0UUESzKGP//l3JjkE1sA7OGxOBbmdrDReGv
	4osuPixkNhTbCnqwGywlWvavz3k+/mkm4mY5iFchVrhm/Vmtjpn9wyL3Y6C94IAkFB30FbBK3F4
	HHsTGsIJcgEUML8K1Ws+MU7oHwK9FsfZEp16MLS4+0lXePPtZwPyZVjkPNK/Z/6TjAQ9OufzUJF
	EwnJxUTuSy1f9oiu/AIpMZ/i9wT0KdZ+fv2Q7Wd+nOilV6TflA=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733545a91.59.1796680935947;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=HqPjiETS c=1 sm=1 tr=0 ts=6b172ce8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8V1NqLO7BQCr
 cmGEn3FhaHaSEXV1z9PLqOjWyemENhYQpMapn4BgIgYOtm2nSTmcGJLj95dp9Ws/wXYve49/T7s
 2Fwz5VRX/V9bMur+GpPrHP8iqdWs4vI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX5QAveezzUexd
 xPeIK8O/PllU/jT/FsMBwaNqGEbdt+DZnSQh4YIZva2l6CH8mAnZcSuP6XccnZ5HtaOhd8bwDi5
 dEb+rRSRyYctXd8pcqKCebucTXm1Rjtnbv59HcS8ZhIOVXc74PIOBo5K3XM5lt9aQNNzmqklb+d
 jMqYIku4emvOJpqTv6nZOoQ70Ic60fmTupyUcgY0GhNRSB+CeVxdxEWBqKR3EeOtNid4ZT94ssq
 5PPDXy5e4ERA43p14lVQHs6kWw/DZZAEVtrdnBwZ+7pQRtJhbRgEB8g2vJ834tok4AMqtT7Fuqc
 uGcfodOif/5r1hqgZAPt0L87TnOce8HwFHnR2GRgLJKQ8wL0U9Wrg2CWzB2rd1Pg1YBtWtR4Ju1
 df8Ngox5PCwJFeCGjwENeoChV7KC3vPtmcRuxxJwm4FR8vUCHsa1bV9RLITLw4rU6festaqF/Qb
 3nOM71OS2IYmu27PHuQ==
X-Proofpoint-GUID: 6Pw6DpvHF4TN4p9xFCwxYdL5RA1thBTf
X-Proofpoint-ORIG-GUID: 6Pw6DpvHF4TN4p9xFCwxYdL5RA1thBTf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd
