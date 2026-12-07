Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684198;
	b=fON+0PoJHm450/v26P6x3ktC3sM7u0upUlgqz2j4DJUYCM+Rz9DayiK9R3NYX7r4/3F1
	 sdaGbkjU/Y0ywBMK4cRZ0u+b7GQ5u0Ri+jGqq7/5YQAoMfGMmfMVyjT6RuKacGUF9Y9cd
	 t6WD5hT9FQCrwIE/eKx+X1o+AUy6PacxDXL8hGPEncLX3ArWzWFcBILqaNLLmpq+dd0zo
	 RNCqSRVnJKDBYO0Duv++3UClQkqmAE3FmkHjOAa+03tQql56LTyZ2QWIhqLKTo8y/XqGL
	 cUQBROKqI1eN6J0d2eSMUX4YdRILmjdPJIAASh1O5/PZ+st2+qnP2AhO/uEPjWEaTWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=KfpOOiAdjBRmOo0HcdTIr4dsgxMI0TvphOk3cEw2Dz1NkWdgJ2eoOThLXE02QJG7QscR
	 huKmvAe4bpnYE+iHYsONJqW+vOeqKy/ejPB5AKhUwhimndrwlPeQjYnE9gscCp5DkNien
	 MozgUNfA+/au4NKllvo2n7IRtWul53pU2qxGZTecn3N6K1tvyi60t5PxRdczAahJpaF//
	 ixReoA6XcC/h+UDgHuLdSFBYiiKIr9tEVkv8CDZvQEiNY5AT4LuG1bk4dctDkgl3nRyqK
	 mTEgeFT4LHDQQnF8dU8OSVaWmxXrhh6W0MLnx7QtvpEwVVF97sqtt9uesrFIPM+S6dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A02D606A32F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A02D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVwPK1615787
	for <linux-doc@vger.kernel.org>; Mon, 7 Dec 2026 14:56:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcgk9vw53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f09a37f41dso37806935ad.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=J0edLYLNfq2ntXG3xOqTejt/j2jDRCl7+GRs54IkExFfLgadFWGzgZFqkUvr5NCVhx
         SsIB8KyXt3bJWCL0qca8NwBljgpZYflrJklr+TOIgo1fxOHWipSosEQpHmMag0sBc5Y3
         HsZJlKiqMLVASSl+v1NprmNSosqCWUUI2UCSJr6h87ZhJD2tPoapUaI9kWAG8HVmRwi7
         VBZ0Vh1XwqLJsgAGBEabSzh0VqK/ZSx/+Kyy8J98mRBAqGw31TNG0rEneQk8X1tFzgva
         bECND3KEYkyleoyXHRn8C/XrMZIRvEtdYbuS2PBgvThZFAtCpNnt/8U8Cm0LbH03Qyq+
         SQcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=YrYOtut2AlQtmJdQfWqRaZR/Tm7Ui0HcEU6Bfds3Tok=;
        b=Fe9q2BYAVI5bvS8JJSgW1EQ97HJ9SJBJhNNP/33cnBi1PYPdal7dKBOLwPA3M58LtW
         e+uNQ5zzOYqN6QAXaNgjrBHcOio+WIe58UrS2DDW5RfG8sRQKlUfkZyFj40fLeVK/PQj
         WR3p0X2ZNDdOfyUgCkqruD2DFqym50xIy/ASMhDmZm31ZjnftpRr+ldZ1exi/JA2ISr9
         RdI1mxQ+mUMpOWde0xnp1aV0LkR5Uq4ZNeRqN58KXquuGGtJqiQewCae1nigSQbvQIu7
         pRXAEgEI5FgbBqPf6McElVszM65BQob3DsyGntkaKVH8sUuLStXh8ig/CdzXrQfKdh5L
         usnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=cob9xOUCNHbGUyvCb9BJeXZQqSFhSdjM/B+5GSZMOEaVpUjh7mx6XVz8Y9a62Sj93v
         D40iot743Ik2ttjLBx3G2+QhNY7XXbp2CzJHQJCWbpytFsz3IGfghUmZ4hy2MSepPT3s
         J4lq7wvytlFmY5Sjm2FMyhGynCYowwz0JLs3mCPbGCUQQDakS1WNweKNTsdO5MfOziPj
         Ny3EFbv6NM+zCVmBHSpohXWgNjUkJGjXze8NsXTOf2OO9MQGWia88lMbBKtd/OZpmtjK
         dKwD2ZYa6ZtHs/BeEokZx5l/hhX9u4t1wVtp6DJjidkeF5n7PwF/JiJ8u5aPwOHFJrc0
         Blcw==
X-Forwarded-Encrypted: i=1; AL+hErFjxBNxj2bZhehbvPkQAgt0ssxH3Ddqg8WbGj3QK+k5Q6MB8MVetFNR1EkKhheYRrOjLNmmmFDI46s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGtkYvdGXu+/A7cGbrnAmvG+kSNRVHSRWKj8++B/KQhxALuSlt
	6BBrRc+LDvi7FpwJLrooLhq91g7r9YoGcNUhcloYOkouR0PVsovohkueRtJl5OA4+tsXIF0T+yG
	XSYzw0CJI8G7prNFWVpmoDN0FrWFWSelwl/Id6hZYatS3a7tdVSIRDpg/NhMb5CSXPPVeGQJ8xY
	1nLZy0dGzua70W2fn/sRBshBxnTSFX8JtPzmk=
X-Gm-Gg: AZFdTZf1CbrCy4//8CY2joAcJjFajkGwPteoXo8JxPNKzWI/1dGyRGUv0G4Dgi0oMdH
	ZHq0nkhJ3Mgcx31VMYgrcAh53WSmRmyHDArvalsWC0rMR9/6SrFkALuxZXxMD7VQHHBSZNgodDD
	Ki8UL0Wzj3KBj8f1v0T+tuWZbi+GmOAb85scqBvOtANvBuPdUE31XCBVB1P7Joqz1ZsmIMoIhJW
	9TKqwHlUweZczr/kzalCe/drp0/aDi5UCSwY5YguAV+qLELOOI=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070145ad.6.1796684196707;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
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
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: -tnmI_jzcfjaMcbDHaXE6MxTUJDbWh5u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXwY/zrk7pNgeu
 W6imBz+IZkGVDqFbg+8gbVtrZpYFiZHtjFDfgMMqdQbVh1UJANp2asyOl15lmepDcfKlRzfJOWW
 aXMz2MAcst5f8CYtpv18x2qH9EdMC8cu1jINNl+z1MpE2bOY4ZOKHTU52f17I569zLnAnwoEfEU
 AHOGkLNrIbF5byb59JUcyynUoo3tg/nvzerSkU9wPS/vnAXbgZwUXOeMrvBYWRaWbc+d1I+bd+G
 4hCN5xtJ13XpmT2YCfToLyIbDf2cwgsP5947kVIaAqwruic8x9DK5VhtL3Drtx+ZrpNtMImougZ
 zJKKTZd6Lbngrw11Ami4EhUCVQLeB7eT+UJFg18JwagnzGK+A0/wNYl/B/A2F9jqCJIvRr5OB81
 lGWKC/8A47lVs4GazQOTCWBKJyNR1QdyReVl7x/HSNXLj5nETntoKn6CD6eQgkZu/5pdg2gvmTm
 m6RlmhKHLZHTa0E5stA==
X-Proofpoint-GUID: -tnmI_jzcfjaMcbDHaXE6MxTUJDbWh5u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXwnXPyV89jX8u
 vnRs41cyNPGYlPQGq8huWSi5VgB1tpkbofDurMY/cyw9PLUOdtymezOez1Yazy/O90A371uX/Nc
 P0xfM5dxb1nL5cOvf64KpPxiio6wfJQ=
X-Authority-Analysis: v=2.4 cv=cPJ1IVeN c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
