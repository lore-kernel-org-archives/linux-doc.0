Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=WCEqbnTaJKmbrQ1CWdeIKR/JPEQ+HYnssjcZhRmkUEnE4iF+Pt3xogqg5JApomFwHmK3
	 DJbxE1MtfDPmjdGwXsMZOfIdsGcX1x+ezGyk4IZxtltfVxumtjvYJxJKBLV69AmNwqMQE
	 QFncmMgN4r2aG2N0B7cG/VamOVpAkB+mp6tVnUES7BsU0PI6EJOKJ6mZbYUTlqQob7oF2
	 CnMrZpHYIrkc9n1rvmti1nEYMN7Be9UfUAMkYbLU5wS66PDg9GABm0f9AfaSAhY6wNXjh
	 VnfEIOiduxRS/ORdcY0VMJixp6b6uWL4VrWChcPkQ0RYybLEDXgtNHs6ISw+3URvGMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=YZGFa7DeAa2BHRNHHeNw7fKmyLT4jzpCaPRF6H7QuLA6kB2Sfy9FDIfqnXEKAl222MHa
	 ajbjoBsG0G68trjTWvfh0lO5FRECm1n7KmWhZR0MEjdQyTpS8JQuCwn7P9mLOnpia9PWZ
	 Be/pNiIfw++qdkzmE7xphvsmyB1TLqw1o33yCTrnslqG+TMHN6U0rlwm6T+U8eZQa9msb
	 ZQpmoXa2h2sXVO0aj6Q/mtGOaS9GnOhJvRPV2cSycklZXtb1ORsWQfpCqI8442dD0fMHy
	 i5RJZF7/XW+DsjS3o5m5mdwyN6w8t60zP+szMHZLcbOeRw5P4O/pE1IG0zbmBsjQpYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234D5606A330
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItqeM2012704
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 11:16:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1cgtk8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:16:26 -0800 (PST)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso7222895a12.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=HgPpP4jizHoW0qhHh7K7Clmib6duE9jmyzH0MvfB1KqJx8rg2dzhecgMfPasmJs0aZ
         Ka8I790QVKPoIwfGcDrgIyIH4F49DJ0zwvo92s3HdemcUlOiu5ULYVIIHu9qS42m1A7X
         03KWjA8Iz4g3dHU1cIvNY29OgFlO9bgALXYlPLjy641PV22NnEoWxX/apgyYNLQUQG4Z
         1DDYsR730eh1EEXKw5N9mW0L6rCzY6HQeMVpDR9vHQDPSCSzNe3IqDr90lKOht/06iMw
         UVMNFHkUQosUFNwcWRFBTz6ynl8e+cpR2rFnpx02T3sbdbfVcas9wPIEFABrGhyHYyLd
         VPxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=qGZSx0K3iKjmGSU3S8lMknkl66cET6Vrpy5td0caVas=;
        b=RB2KNUC8Bm6gpovlQKqCEW/2a4M9wkwEmhPhla/NpHoeS6gdfgYtXoXjlcwebEWJS3
         FvVCLxDjcxADxb2mH8PKTGG8L6xpienI9gMCQux1Fu3Ctc8gWOGFCoZEeP5e0r+HXkSY
         VcY2Jjvm7BrK5wnsWgRxuqq3ZIBk+MlSRaGvEq4g6Y/hTwb/3JtU7Re+4ta/KURysVD7
         YOUe4If/x90wdWJo/zmTEomQcAXzBZqxHJqBl31j7lNgSgO4xUhzHdQurPyEHn06F76/
         cOntycelCGzDvFVz8V+emTFz6/DgjauhX8rs0B81kM1dK+14wzNZjyM/o2eubTuziG1g
         QCAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=dtJzbdn53IHFkNzf1l/oOz23AKs9BHUqTkd9He20GofypcVRxQQmQMrEjCgD0uF+sj
         GZuctvbAv93OKq5IadmxTO3h9b61A9MISFg0KRtLgYp74Uyorjnj5hRMgD4o7h4Dr3zb
         etnUBYwMmu4DH3RQV7P9f4T8mtYPdh4qevx7vrUZXx7gBkWJgNBtD5pE8rKYQpfT8RCU
         ZCaWU5vzz/D5xDxBEagnM3HVOu/1thSlSc1ejckmvu4hZTTlVHyk0pllmQVsckUI9sRR
         rQO8O71waLzbWwhDCeJp4/keQ4ic2/k9Mk4L9gtfiDPuub7b9RCWMXkBFDwhNKxsoFw+
         5paw==
X-Forwarded-Encrypted: i=1; AL+hErGPgPxmUq7AZVONaCpgowiHKk6IMC1rPpa5D0E8G0XbM5HllOR1f5CpX6kY82UxJUf2D263RfNVOMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wmsA7Gi3wQPFwCOiJUQMkh2lSnKBE4xPITuT7Po6Ms86gYmHG
	ohmX7OI29GP7F/Opo1XRCOzU7Lo91Gkl4JQm3cyuulLS0AsiMzV51J/63hdm7/kf3tsTXFuZYmQ
	/7NUtK7jctzhnku9EKWuS6uesaOeAyf5FwO7tbK64ojcrdxx0rNLiFQtifBeGL2RBfCZdQlujh9
	IUvI0ywWo1gRZVhNMtO/843aVs8STxqNBze6M=
X-Gm-Gg: AZFdTZcFlmxCEhafIIZMpMdL6SqBEgf9+Dkmsjkw9yq5ZXqPwaYuEjXrQ6nyDJItEm6
	1xtwE2OmMtdshCOoaMkuY7ZCNI3v+crXElwW1FYr/WlQwFyOquAymAY0mspJ0LHrZ3/XPGoJHiW
	xZZNoFho4XOwzG0sc4Wm5mtNmpXS3zmCgziO5fh4hm7P3cpwOR5G6eIgaB2a7JA51mD7Lb0o8EI
	COxtv8fyF8A+4kT1huqFdJ2p3xKSBl0
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415929637.60.1796238984998;
        Wed, 02 Dec 2026 11:16:24 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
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
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=BtkIUoX5 c=1 sm=1 tr=0 ts=6b106e8a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfXwXqIefHO06k2
 SWFrfnXotbGYxwog2ne0Kt5mB1+7oO1AfeMRpvQGMOA3JVOlBUreA8vSReJmtKnmHde8fCkPe3y
 m5MzwTfU1sQjZYPWHCFcELsPWsrNASo=
X-Proofpoint-GUID: 0aHX0setvGtUuC-VgmGHTs2UxbgVrDM_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX74MEYZzZj0KZ
 f190V9CX4HREb/UCVBmrLuELnu6h+7cDHe+fuNPJhiwxnYZQfuM3nG9rbxYSlLDFA4SPTP8Y2/u
 jT1TsiwTdybgXvA6pBRYXZ3z/k6ds/tmf0hLHBE8JJtDHVA7zW2LEf/OyAIOJ3c6Ypo8zARnRKM
 MvE3MNGmcT3n8jicJHokKA8kaoTUP8OkGZnvIyzvZ+T5K4FvjL9ZtU8WE0zH45+8yDk8CqnuN7S
 ioiUBg7BB+JbR9nmb6/zZd/exw77UUKf2DlGCTNY5SmEq5/0ma8THgSy/SMVrAg4BTJTsKflqEv
 GZJy/eZV1ZVkGzzip2cs2ZnBeqQo8eOc7tAkAxjGudds2FQsRYnrPMHCfOq3jIrEO5TN+oG/eUT
 6E/veKuD9wo5u2JB+9rJkOGuEy0fIi31/Hbtr0Y5i1DekxKO5YP3G1Jp/OYFl+yNOS+woyGZfcN
 VZfxaoYPXpOQUKQvyfQ==
X-Proofpoint-ORIG-GUID: 0aHX0setvGtUuC-VgmGHTs2UxbgVrDM_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd
