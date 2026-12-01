Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796146391;
	b=qKO+xYNkyP69wMGEsSNz/i6Eh7aWa/ubG7aI9z6txYazBeDi24ozeYvP8ktVkCpkZJP2
	 ErxDomZDObcAfG3cZER5O1L2yiQKNEBWtfV884nZE/XNRb7HqM515Sl/7J8CqTwB8K3Tr
	 QHfCHFsDDG6mR2zeV+D3yirZKFsvNQ8SYmEcw5mmZLAlvqArrCn3r8GjqJnhmoqj3kpaQ
	 vZ9RHnAV+aS0Ose3Dr7QPLm55rnAn0aHAOsQqi7+i0a1IA+PPNrdkxHnGFfuHvPx9SSeP
	 wnODVN9A7NP19oCc6/VWmS4C83NrrubYRd5ImXfVyD+6QZwBVBWR9QqmMUoutxJWKrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=Ex+ieDzXYSW3PGJ5CWrHSO6pNaq3y89dsEcGVz5ZUV8zNG7vov5sgAqVz95sQOknTLlQ
	 CUx163G5bhktfSRTAwf3YsxiXLK9B2qQLSpViXQ6/WoCfqxSH6b8nHQa1tWcy23JBmGEG
	 xnx80rbXq22CkslXBA13lnhXRchZ2aG5+fw1eTiuOSnux3ITju2WxqxY4wCszAJgGHIei
	 Vp7kWIMjlAAlpYBUfSaaAoJMKtdCcHDxHMJIffp5WOBabWpxwAt7JVE40Dd/BNjwjuZ+Q
	 u3t6svRBbkl4IqAsxQvWJ3+6SAp+22iwtK9D9EW+tMPXr8XtuQ62Ilj1CwF98QNRQyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779FF606A325
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779FF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7DVS3762259
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 09:33:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j8hka7h7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a05b68f851so9565223b3a.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=X4Vzx3TjdXsUG7KTugCopsTc9VBcVHTWC0eGZGWNzc1g5PyN9GoL+zDABbNiV4I4rt
         RJkzfkb7t+ncdpeBvCsrxEcWjPCII8OlVmIkUJDFOX6+C8cId1KVteezdcmO5kVN7X4o
         mPtaDmq+jTWUYB8ZwxGOf5IaIX0Pf29okIWbggcf4bZ+HmpBgJBIYEGvNtk7/UmLi1bE
         4WIyGCxNs3KvPSymKdjVHC+U8Z4ISaK5IwMOK7gtdzVm9wPgOaHqvs8dyRf6uFoOO9sD
         Rjnf/lydXYzSC881Lx5jkQdP3ug2eCbDoIOn6TvSkiEh3CGF7LPh2QFzvAYRgV5VdYQn
         c71A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=DN90zOv/Sza60bONL0OWA9dV64XZRtsYNdtN0K/+pq4=;
        b=ITx2YsvUDAnCwjlMld34kbyRdNpywyGHQEcgyNnj7gLMJmhQTeSSeGeGrJkWRkQ6Kt
         6HpPfwyorgxUOZ4SMMcgnIVnKAUiwcx69qprN4IE5js+04OX0o0F5XrFnxp23ym/mRFq
         eZy4FprK665/SsyARY7m/fk3613xUgB1Iw3Oq6SRpe+KSJL0xa4XBLzqQjDkoOOiM8Zn
         blEA9ufWj7lK8Oqd3GdQzEeVzLKMexTaQo50+1+qGNcvCPQKTUeK3IuOPYWs/dnCnQlh
         gCVZSM3GJ5dH7wj7j3YY6bPltkXawyt4UsOTV+EQNMmHolxdqm4ojMEfRJ4ETOQ62Eg2
         eJtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=M70yi5fjTv0AwVhboZFg7eBWGvms8cyBHSTyjkxqI/vtofYeRAfufpS5UwftffjOtQ
         0+RWQrtqWupvqt2wIDDm/2PsN/wKITaDi1j1PCaUh0VnmMeBQcTc3fOATwhw/F9IqGwc
         MuK8Xk6N2mXJeYbB5C6mCE+eKd7lfxeyx3aLgBoB09Zju4w7ZI1fQ96q4MCV8bVNAJlX
         5Ffj/wezhj5Q8yOZS8XhbMwracL7Gl5TJSpCjbSMS16C8mk9dvB+XJCgBoDA3VR+z0ZW
         OpXk6mO7DPDzWYhCqZ1TIC30WElWumWlgHOHpGMxA6xeHlkJBcFomJOF2GuMVF/1NfLn
         03FQ==
X-Forwarded-Encrypted: i=1; AL+hErFnPhaLCztDDAgPmhTPOrmm2bJJ0DhihfHucTuLJbCUM1UhQV4PlCBah6ZEIVQp916YSbJKXq7RudQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l1udYoisG0xtGEFszHJWlDJOX+QrzB5x6/sgJRG6w/SNWr+2k
	96zd/y3dqAH8ZRGUTsuDnVTr6EkMQyVcVoh6PD82ylxzfC2NRSyyzgYxeoN1KnVBpux8eex9TfB
	L/orSsjmzxTgb+o5NRc8eX8SkdDA38tfCvQ/q5cY71vndhHIag2g0j15jMl2oRL/Eg2+kI8HxpJ
	gRpTi41ZHYAXa2ELSjyevF6m0DW8jNR9GIgsc=
X-Gm-Gg: AZFdTZcI1nbpXS5ggHDjn7OTaUQQBKrMYjP6RPneevEvLOYAZdz9FDB/J4NqmrGFKbs
	kensc80HUkExbhk63lTsX6F5k1Au/sBRDDq4giuie5BMxiFdC+opISU0UGQh/vGxJOxozVyV7mg
	GzhcDxpUbrqMFQ0Ru6IhXMsDfoYys5A+f5IQaFGgeHoa9+iWvrGzL8h4Lc3xCD6xVtH9/ssHflf
	h/7iMvOLXAUAWNsOj+XiUCL0ihsB11D
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887548b3a.12.1796146388992;
        Tue, 01 Dec 2026 09:33:08 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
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
X-Authority-Analysis: v=2.4 cv=WcWZ+EhX c=1 sm=1 tr=0 ts=6b0f04d5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: ze03wymYqyRw0_IesQk__MFksvNH5QvZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX00xwIsfYm5N8
 P0JE7X0/GHeebKixvKyAiewhMuhHEF97Dr3t7LZAZjClpjB8e+7OcvuiL9c9OpElQ52ObqbwFod
 bM6mbmC+eDb3tkjeXer6CqhzXF5iz/BmoLY1ob97ayTjcf07t5OH2JLRdM+eTEz8NKNZB31yIw8
 LKoi6eZb87ogmTMV4C2XJOLvz1nwWgm8UpBN7IqKhHBw65seRlzbCaBwGhDQBmSa77cmmdfss9Z
 lL1TaFDMwv50fu76a3HgCNmqTEJwfWM7FHPPZqtxrncQd9kKIklA+wENCEPVNsLlZS14oDvIuuV
 pasGAmbqDLyfbugNbRuTVuiwjNyrJgu+is63MtL0WMtCnEG+N60Q2wMrd8rzae6DoYEa4+f5uWk
 Vnr4wB+eDhnp2SJMmijle/GTH0vllfuo4/2riXEnMpUtPirChq09o2VkasMKixGO763L/zxv/VG
 cr5ByJP+04LcSO7Q3cA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/T0a4K5KsW7r
 K2V4CYwrg99NizuANiFA7tglygTiYmL5AxOW7viL7AMRUiH1fGfGMbpcseLs9Iahi9V/dfW9v8l
 uRd7TxAvifQuWRGZr3/wEWpv1u3JgWI=
X-Proofpoint-GUID: ze03wymYqyRw0_IesQk__MFksvNH5QvZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
