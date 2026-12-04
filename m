Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428644;
	b=fuX9xIDjnsNFphxcK1jn/3XVkDdwc++ohLwUgPCgKrEmtAfon6RHH1h1JDLu2UYyxt6+
	 7ZrGwAVLTCv+7dBisCSX9UurBLzP5nKjtRDspm+eMkwVu8wBx/5FtC5Fj+yoHP7BoKu3v
	 f3kzzpx3XwZR0LXOVTPi8aXY0HSHTevKcwCIZ3ufc10Hqfo9pZ6XgduEDfKWcdfx7c4T+
	 41qvtGuZl+MPJ5Ktt9DkT08vxbOPqSJr0jqi6M+q3Zf8UoE+poyzsUmAYifLjQluDU7aH
	 qlk6KRuRd2khTTEo4XwU3V5yP7vkpKT/qAJX9x9JP3ppdOnoNB5TtQn4RHfxelMOasg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=sCOm7pE1VBuDBcbegi2vHn8mbw/roquubRgnPTEXRfLW7hlsxCURFkWzG0CwrHi1R0OJ
	 sWryCqE009xuncj3L2DH21iTVB8uVL3x4mdud3S9ZzDUbGnLmmDzCRbImwafsYBkaaYF1
	 EAZZjMvZH1q2WGN3CnXQ8qlk+TyqMmxPuM3z9mc85qzkkJL670MUsTZIjgfuaJiRznShv
	 eimS1jTQGhAwzniW96ZnNi86e1XQT4If/gcDxvw3qVStPYCRQMWjvZeG8mRvNIaCOHKs9
	 fKM1hqqbuhGTkhnChThq6Xr7feMw2SQ+Ae1tgyYVRK2TdChkC0WEe2FO0Rs1n7et94w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3C5606A33B
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 23:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4NWt8a2832939
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jc7998407-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f14314e32eso10724635ad.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 15:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=gO9FIn/Cr0XUG5zSIJMvcCcOCzZm/kBb8DiRr14HYoGIDtXbPhFX/hg6jwSwjK5W6k
         Yn6GuiHxv+/yMlO1JzJwCKpuzuqeKWtroNIPYNf1Mut5y0o7cBF3gw/ZmO2pTxpuePR0
         b7UncOiz+zvV7rzwpJI+O+obZ2tFt9akv8PuRwAkRr48OG4GJ3cWBTNiXbz8WxOn/HeE
         5JG8488J8ptAirdRNv8E62PoxR0adHPnslF1nesff/l8rnXZoPM6xP+r0lddSTiknCJ9
         eoDUQH8MMxGEK2qRl0SMec1MZvb782Cji4L6Bo61Y5+HtEhyhIgK0rCxrfb1GDUhKXLN
         tx2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=k7RMx8UY480kq/GPygFRWyP8qq7U7LpbSg9/zoIf9ik=;
        b=WKQixP2sx/uOV5FnY6qqFgBLrmritmxk60C6zlCMGFoaqrMii4R5LY7iQEjRDugFUa
         27fRMZOQETa8BJJGS3XimCLvVeAMtKWDVgx/H4JCL5XNCQJpwhjlJ0XZXIO0aynHEhPH
         owlpznVo60gUU4wcgbZDMjIGtBYMDHIF7nTNtdTiDSGYKRdpZbyZiBeSio7H2L8Ae/Z3
         uxJV1S155gDRHfQpYQfJ8X1DOEi/XqaG36Yjlofqea6PU8Q+4KoZG+rGYUDI/myZfEao
         p+DeJz7KkCOHlPyON2GEAShbw3T0H5KYG/AyuzfOp35hz1T+etdUG1QejwZ51hvJqmd/
         SKvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=VFl6282UCBTOmV6S6WSltsNhQyH6uamQnOPkcP8r2weLKAmp+6b0kAwNmUjIH8sDGp
         tw0RttCUdeJubRoI7HZRWcAUVH2wLz/1/sCUZzCb3IOBgbbF0vWpnCe9h/kS9NauYMX1
         6TIOrlz3m3zxiKtoFR5IjwqxJIUTwf+4Xw8/OVJrwxkcdMpW16LSIaeTTD88encHhN+d
         scTs4nX8R8+QZhT2ge9+SOveSZNbczWcubJQuWPYh3+R0Qbrj9GERU3AmdpOLqP+m7Sh
         tUAWIbXxQdfGUco87ucKpm0knQM8wP/5OxPVHGtQeTH3w7Et83TsF6u19FyhpHYmIJVw
         D5nQ==
X-Forwarded-Encrypted: i=1; AL+hErHDCalEbyQiuUm/8bjA+FPtCQggCO7fmYq3FYrFgdXOP5FqXXsvA3XKnUam+Aj0c6EPNcWA5qdOEm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEISZAUZWmPNax1ymYXMEpS4suaSGfThfsJl27YJ/s9Uj5ViKak
	nbabq4v7Ah1QC3jY8eIkSksIKU/fjtdmA47lRrk0oMsmvwdy9AXkt4hg9hxq3xZld0XJO5fxR+r
	a7z675OSh0QqJlPqLsEw1pTV5CSJ3WTFDUb1jXhZy2XLCEiR9OAI24y9KBDa82wKPVWntNG7vx6
	OcrkxRMtHS2nY77BWTYpDaxsTt2wUDVB34IAs=
X-Gm-Gg: AZFdTZf6wkCpQkp6YqckJ29cxjeiV4RillUvG4ke+3Q33L8P1ixuahhNn5VdTmZyorA
	qHfRd9mCnZfHpo/s4R0qNYqi6PKtz5lBZ/hg+Y4UgA40AwAV7B3VDZ9tZxYMPA43X5UUH6yiXmA
	lkJAdhepbQdOoKrHkZq5HFEiIB+7wepQYU5E/InhkvOGiOdnD2K5J++9XztvFJS45D3bBQ+icLq
	uChqTA9APXe70/4BDJFH9S1rnBWISRj5Jk0s3r7UzCMrJ4ksXg=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966385ad.29.1796428641172;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX6M1jMNGBQx9+
 zPI8A8JgKSw/5+it2GW5eApKJ4aTwfs1q+0CgJ7TQhyEQRpFLApzxXDf10cfCGR4zVocFTWMafy
 tIl385m2Vi7qYShYsseOy+2M1ZVxcinRw7RI5WkT0ubchbbyQ/MAhxDmZAi68e9Pxt0FprLxGoH
 qOBursG39uqeRFTwHjAA/8m0790/vH39SvTKN3v9CluWcs0k09IKxPaWJNoFfAVm64nHXyvAA6M
 GlRWhah3V8Zm4hdxRE09Zk3JPoRwEzUFMh7QmtzcfTjMlkSzXviS7x3wDNxZt6IikSGRQV1mwbi
 Xyj7hMny4Cd7RHeOqNqk88dorULcFViSqXn8UKceHgiDv+G+4lzy8kPWRZ+WKH6vgOpimWBw5nZ
 f35P9HuvwB9kfAjUoeV4p+ExlKTFfMsjEL6HZa8BEQKWEul5mMox8T67t8zp/hDg3C8DQjoMBov
 aO0OekKjuO3gEP+p6zQ==
X-Authority-Analysis: v=2.4 cv=FLeOVOos c=1 sm=1 tr=0 ts=6b135362 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: qGkbz-6bU2yefDxdJfthpPVHVqE2acnJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfXzHe2O+cCdmHM
 lRK7IPuYbPi7VJ97LCFDZVP1aM9L/CJkAcGOFklKIB8s6s9Cd/a10A/5jy7NRxgJxhpx1/XJFsl
 xElnYnrFRUuAi4+SUwbCA8mVFPtL/bQ=
X-Proofpoint-ORIG-GUID: qGkbz-6bU2yefDxdJfthpPVHVqE2acnJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd
