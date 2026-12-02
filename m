Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236209;
	b=qYS1lLEM89F1rSRGZDx878nF+wZYZ87UajQ84zwf5wQZQpAgZynZkhP2XbGErrh6r7Z+
	 k0S5h4pJpcBUpKMPXqqorqrwH2jl3dkZPm0vyEN6S8cczXSIBtleW+PXNmETyx5Fi8jlQ
	 W87FR2whYaDMO/5Be///CB+O4WyJug7U7JCqHc+PBiywbdYYveHkt+HKaV3bSNvwbt4E6
	 hc2eYpwapRmkMb5wB82r12MTTllwXefcwjmXNYGY37OaQcsBZuwoaoVNqttkkKqrHwNzM
	 O0VC7Q5TGz5duh9pSfELIi9XB9TNPbkPML+e6kBWa5AsBEZPh5eDI80sYkKgxd4MkKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=1m39BnmA1c9rm91w3pOHNFAXz2kQywa/45eJwFZQviphRJbWBYUJIA7tHkmbvNCWcR/c
	 nouHgqmR/V8x/DTasje2jh56JOFbJUd6nuBsZIS/3QVzyTwG5sU+45b8xU4I8R4ke5T8W
	 8i/jHd+dYb+ZCDp/P+JkZhmgE3piLP1ZbnF67tuDCQcgjFPQ5Mk5jkdRXR5/hwkRKT4Zd
	 vdLgYr0pMW7fYIrt0tqsnYxK9gil87UhOz/pFT7gSI0snM0jLMC4qKEZrNhAPKre99fbL
	 K6GSWohQoMZC3ReEOdgBW//k7PiG9tq1sMrFFR4lVlDfK/JBIsa8mNnrycBs4HuvA2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A60606A6B8
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 18:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A60606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6GKK2185118
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52fycg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so11511332a91.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236207; cv=none;
        d=google.com; s=arc-20260327;
        b=O1vNxH5uCDmQpt7ZWt1cL0WIs599EQuAiivvEChOzB3flsykM57lsGjDlEKDmv89/q
         naRLM/rBWv+mlH7Fudi6hzCXX3hFDS56CzqNtyGPboZG0DFcduC1rIlWOiSM6cW9VQPQ
         WzNoeeyj9YmNQXRfzCenfI4UFWdghnKMRLa/b3YSokk1aWzZ1gYsSgb0G4EE3P3hukEQ
         qbJF4OCPHj7MoqNJ7AGFpfOGZ1qU+Qn209IO2JNvEUENSRY18HwMhWiIU2cuLFDtW5yI
         d3fl/CtQOdW0rX++UWGeysTZLAnvOZC3d7JElitrgmMrKmrqDBTfUaGBHIiXuAt9uJG1
         bU1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=s+gDuF6i/wryPpOhBTUmV083no1WZgRlty9xDBnXnEo=;
        b=KDA5GxtsYPF+IY36idp82ZG16zWCfNEBydENt3+YxZKOMAXAslZ/P4dlofMi51+a3x
         ScLm+4vq6aGjKOgkn6bNJ2WC9O368l/0r3gMuP0/q7ztiYafl2Vm2ycDmTLiSe1Qqpsg
         w8ZKMX0wPyFrhxfgMDayT5aDpcwMRjaUAPQhmvmQVb7kQdIDy9foISleAe1nIQSpGUIJ
         h4P8IQ2PV9wMxtZ+1XIbZpOgITcEkB6gdY5o46yrUOZrpHSgsZ+nGoL6kDrAuEQv1NMM
         IuTz31UtlveXZFPmpPw+SNsD2EO3N6hWJpq0a5eRHT5hxrxY3XP292yjDLjyxXXCYwIJ
         uvkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236207; x=1796841007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=NCOuC3Z7iOx+TkVMjav6f4q+Tu1/ozk0IrfXztL5+dzzHpru8bOMTJFHdtZVjuWKdw
         rvwIBpkxguprfyGwaZTWii4GrWvEp79wLy4rjyGCaaq+aV/A2Vq7ISfU6Sr6Js1WsbRY
         VFwGLdUP1uf0X2PTisnZXU4BIyAFee6w3cU+/pFUQ2a5Et0zpsrxBXG7I5uJR/NPrxHR
         lSnaFbaW8/YJ1ilDQ4hlFeZYlWRELGMMAeZzyI8q4/VsB6BqCOLV0sxXUiW3xGAvzUy9
         bc/i2PNWms+iTuLXmr74srvDK9il8wzC6b6nYadtWOABybETIwpoJlD4ZL32GZ/vtVX6
         BkwA==
X-Forwarded-Encrypted: i=1; AL+hErGIzRTGBijZbZufW66WIFznBNsLGAO0Z6xv9FSOgHMYsa7oFmgqakIs4AhuYbV/C/K5Qp2N6tn2EzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/L9wL8xQGsL2L3dEBCyJzfhZ4dCVt3ZnSnD8OPLXpCahQeb6gA
	5JQF18fOy6Z5qQ6kIRcN1oLMimQwCE2q7dshQ7Nin4QKLD2Ukw4xAZXTlz9tbcNu/FsxJDtFlBT
	XbVBpkYKd4yx1TBjbgo4NUzJUZ1CFB6nCgl98NyjzNPFsyw/zLuVecw8IhcZVIjg8luWdnAtfkO
	B9IAGjle7D9q9G96alqEd1bsxrzzbubd587Sc=
X-Gm-Gg: AZFdTZfEa5BKaM+E29Ede7QLErVauMEzHQxke2l/8i7Z2a1jCDTTAzYxzUBe5VPZpSr
	AWrNAkf8p+0a0vsZGAsMZ4y8WS1qaPsStS7p8a/7YeFcUxMbgu++JzaKU3A8rWl4EoTnZNsSUIM
	jNKdCw2K5GTSJIp93MWvNy3s9Yt/ioz2GcRiD/WHTDRAcjC4jo5zdPUwbUmsFrbwgbC9FU687bI
	X2DdVwDrodZWAw7UzuoS59PIRb3XTRV
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866712a91.56.1796236207217;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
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
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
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
X-Proofpoint-GUID: XH9I9COuJiwf1tQy7WNrGJ6VEBtQwnVP
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b1063b0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX4cNWRWr884Ie
 edwkLjWxxbWM0VKw0kFXCRy7liSmRd/fJn73U3V7400UzqwDgifNmbOMk4ChaFEGJH0ua7RtAtO
 7FfyhXjlFLqGQN7Xka3EnagVb4p6HnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX1x2WT0BK0SaX
 +tXvFzh/VNZbe6SW+Gjs6D+7A4/Ru2rvuJ8sh46XS9iWUNrYsX1sJXIvHKDqA7CvUltd+hYwTsq
 nS3+00USCFH6ZXXsvLYtmXqHHNpWf8acZ7bKCCaWtD7rjSDuZX21fiK1sY5Ij9H0eZJOVIZMw2Y
 dltJzdzp7rAw2tXyH51U0E4akSCP+uGItrXa4oUycMMbFKVkXs13LMLiLK9twsj1hy8VXqPhjIq
 +tbuRwpd0EWhnCW/k0yWdJEQG0lZFcxpXcdxpa4Vkc4AOCnzQUGPaVxF5rHjMM7ybmvBMt+/JXq
 HAjxIK7x0/WN9RbL6jdLadqPrCDwyPDWLQSDEWlIs3zdqK3RDB5O2V58sEexS5tlC38nYJIIkEh
 tuf1suLq3Yg0HWQAfxhoW7gaPrv6bBJ6KfLVD38vUKRxT6ksClLmtd9dgIWhEbRtqzGW2tFec4X
 YhSquiYVidIeQVNwUjg==
X-Proofpoint-ORIG-GUID: XH9I9COuJiwf1tQy7WNrGJ6VEBtQwnVP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr
