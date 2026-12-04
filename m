Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423693;
	b=oi+rOLyKN0jPvk7wbuBSq5cDqqWm47VF6N99Wgi3Hm5Zji7oKaR1dh2ivNQMBhDx7INE
	 onPlCBwaJZ+DO8B5RA9pUv25pSdRv5uDnpjXQPk+ippcV0Bh+xKN4VwALhbPWrDhzRqme
	 A7G/q7WwqGr8mQBLoJ80inm1Qavd2Ei8sJqydGQSdQlkyS0tqvBFSGTZB0hAGVNTV3xy7
	 /fHcJJJILPc2cuyYMXH+eQ7n7ZKu35mzXDfWJY63D9hBP4OqIlzPwwXFVp1twu/CjYP7f
	 1safZLIlgiYOKxlJ3L0uxL9oc3dFM294ugNtw+xJTARk7/TQTvY+a8yGenFKP8wbWxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=LagAxFnMCM3BsOrGpDEInsZbhjRWsWkVEc/+VhY5JIZgqXDI3E+TpAAdzm20PLun0kfQ
	 VHBnTNe+/FqdJShECVYauUwjCJWbp57TjSNdfbqM5FvVdxEyMlP/IasqIQKm+uPsknSHk
	 p0qUvBFlr/XTTUOvaVn/jXGVGOwzF2RLjuIZIto1PA2Wilffj1uq3d9C5oLPuhNdrp4E4
	 IStdnqzihFTwVbkJg6X96vj/0xuACLI9SU4UbE9cVvNmGKyLwJOQr2HEh9GHLwxqAVbgj
	 wbmxPBfva2TqVXFmzfB1GJY50L0cJNroTb51iLZlrV6CPBL7ccM/FmOhPM9Njs3XRKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A34606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 22:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LekfP1888599
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 14:34:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq19ng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-703a37d970eso1786423eaf.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=cMemTeYtZlWSclp3pe5AKg0XqJ/eXUfTor2hVa4iKjieUqOn8gRkeNpImPO0w9Ax2v
         ECfXkWcWQuVDIcFCrXVQvcOkgab86iWQij2tDdNIsI8uqIVahws0CdINNxbKlWtCDP6V
         wbS5dPsTk1r8tHfdRIGRkgCQCUTnYMJE0EbsUL+C4AJZHy9692YyIFZ02ewrghPDJHZ5
         hiveXJyadQawFXICrKd8EkHInqbIgVslRPHP0XxXbKybIC/+NmrZcvCvVJ45bR9BhhdW
         Evy+tID7ml0PbYIOW2yPCkvifQWIFk0sDKGdt+WbMcxOix03NWhIrvoGZtGOpwnI1ZlQ
         MNwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=kGPvcAD30X5FPYfi5VY0qX+tTCVQektRR4IRJ6rrXEE=;
        b=nG1DA5pLOtyploWPAC1LY2q8vjBa/tVbcY3X/z8IZQZs2QmNiWq/xaLP8XYgRxlwW3
         Wlz5qQ9ODWVILRwdgJVy0yOgvtp5TSGcqm8/Dh14+4Ab996KUdQxeEQsgcfN4S4KMlmH
         y8FCQCtJqB2aEB80z23W4xUB7vOhuG/dc9MmY3q+1Fh8nP6Q+2cF465DPAGCPLtR1tJq
         hywU7Z7DOjwtcfACKYRoOB+uPf8TrD51e8K+CPsSqSmUqJB1gUCtSwXhRo6Fu0aW1hlt
         hMpT1KOs2Sa4AvN4TSK+dZZ28AihtoQ90bocLCy9y5qCK8wM5wICcP605WcnPilrXFp5
         M15g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=w3l+E6/dBofQTVagNGwhDX1tqBByQewU39SKPVBu5Nytbn39b1GqKeG2WDSvyWqSdt
         XYC+AFvWoU92rzO2jnpb3U4ioiQmZGzNsb8lu1Borm8ZoAZQBKCw5/jNAsXxSQFldxHn
         COXLGiLrm8SJqfjRveHYWBmSRniNuR6SWBYVMLgQkWyymyymGzvoqlDb+yECyt3OXJMw
         vm+vvvfG3kV8lGm5Uspk02H4bm+Vfw+gmj3KXNCxsgWmQ22omlbxbVrHkw8kCMhqZFYt
         ek549ioImOkFaVAhCIJ84q1gX4uE56JWp091XKQ/uJ7qdpv+coLgXrpI0Sm1g5m0SW4I
         HGxw==
X-Forwarded-Encrypted: i=1; AL+hErGmtTyznNlX0VhwJjQqmv8hL8FBUw4q7zjGI3z0eTe1WhXlSAtbOpA+3UhMoxPNh1zZO1SzTfOeJsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z86P73J5BaWTxKj/U6goqsDAf28Ov0Dbd9Gwm8eWTmkvxjsCDIU
	y8LQFEb0Cd0zmdObNPdyFHXp9GgJ8eDh/PxfgJLXxlQh6D7hxTq7Pv6gPbD1gJnQsnd0oAbGowT
	WNVJsFMvgubxCoKI1GyoS2OVrEilXbGKf9V3rl7rVxIxc3nsg5Tk71B3lX9OCzJsRUFgAsi9Rv0
	05aPqn9dG4oFo6kSomqZUkLsjlL/SdmEKxiY8=
X-Gm-Gg: AZFdTZfLSn0Jszxs+kPH52oio19lvFAN3sIhTYfecQpt67KXuuNARggIQhwvKdU7Lgb
	+nIe2XsHX2CS1QnrN3Ve2hJ07z1uHgfub61mO4fPWRs45coVRoTfiSXMgc20hkgTHv9dFB5HpRI
	dDbJvLN316tWQ2WVsuk/t5paouTF6CzIdnsgAlq3qiYM3nqYmxH8iDV9bDJE37ly34AR8H5dec
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472348eaf.35.1796423690407;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX3o0skx/kbvDv
 ViSqJbC7/i9gVUdalWo+/si+Rnx+S0WXemFevTjOZw7eQzUneJg1V2pmO9K9pvRsG0ZxiWaFYS0
 T+GOzoWsLNAZzAXZkebZxZidVLrBC+pDizw5ECr9PG2mj/qpddXoH1nk6LpAfuETJ9fy03QGKh/
 R/8AgV0m9BssQ7Mf/kSKkl/J+3b3GG1E5jNRd5ryYAejtE7FL07gtfkDv58Y0hdvf6g8L6Vp7io
 zJ5hDPQ6YiH9f7LQjgJW1mg1R8e5UrbP10d5Ak8efYQMZ0TIyOYg5wP531+yBzoEjanSoSGh9fK
 SyZjSkRpSFTqPEJnFI0R1j8W6ACWOX1+A6aJyUaIK5lGVE2j+NYxUXFmxcWhXGbUQ+Zp0gsf3NX
 bJneq9xsOpjEo08zUhsJ31rEoes0CYkcWHh/mhIAKcqJzr2XvA5QxrWqOb0eqIKAFp1MMkjE4S0
 opI+d6+PJM6Epo/qv/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfXzLcw4YtMAoVD
 7DFkQGO3f7m0RJGMYB1ohiW8BP08/GeQWVnPdzlGveV7sBHRyYSMkt3aJaKRbPcLO4SzCSauei1
 kIupy1bli8agYoRobBoXUDB5SzPEeuQ=
X-Proofpoint-ORIG-GUID: vFKAMfv0KsE0Oe5TA3uRLj2Zhhek8Ocq
X-Authority-Analysis: v=2.4 cv=WOLqzXsR c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-GUID: vFKAMfv0KsE0Oe5TA3uRLj2Zhhek8Ocq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
