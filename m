Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953580;
	b=Zukk5NO6/vonkGbO9f0Di+AArmwMHS0LQ46IO1TKZdEBxN5D91pJ7wUS+Lcn7PKW5eoW
	 8zIjrrGzTwGm/7r+leswq8p3ouF7pzBMT9KwF53Z5jM9AAYqpE9YJY//KceodXruZ7aAs
	 obk3bQ0OurROFRtRSDSu/91ovdaWyJkHMg94yibpJx7JBkZwrhMsZfyQqNtl3S/cUAxy1
	 /IeUlIu9PSxtACTacHUetLIns49mTrOIhltdTra53WC/fI7kr0IEQQtn2RP20+xV5ZUWn
	 0P/E8FD4GabJCCUha/4FwrhdRMpzfj7XSwGK6B3CUGSHOOGrmk9rhAOG2PSrM0rxUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivRaKPUTg=;
	b=z+FVloy2N7yU/UDPMY6Xfj3TVEgX2ZCKjyNtoSykOi57VCNiGWhXhujT/BJjWICDJxAt
	 dYMCTrRirWC0OtkugAWNvwdunaerMcLXIV48M78eTdZRRxqmT8Cn74la4t34Xv51/dDvO
	 L+2YvzqQuOdjK6vwggCH01jmtHi4I0BRUjVRQmX1JwuJEo6EaJmc34qLZCPiymurB+gmP
	 ycq7MzX08VTtHjHDFgqNeY5abSKijz3w7Wc7l5p4gDm2Z5CTmOH6H+nfggXoxdOyVnzoy
	 CSxhappNHQ+CZ6Y5u0Ed4cVwKXVFCocybIjtWH3QMUApz3Iwa6OC2ghpTHOdHF93yHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E853606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E853606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnpE81229376
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:46:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivR
	aKPUTg=; b=ktxHXm+eB2uaiXy6GKu0yqTOgaF7s1OvipmndrFWWwghqSMWZYDxM
	w+PqxYPGrc7F92dhKoSYjJxspbT1o3h0U5ciDxiMUg5RJd4lK9A0ddcHezD522a+
	juB7f3k9H6vToUfq/hKPd/hIeKwRM++U4Sl3F5S3z526B/oXmXZQdwk3aqOoIDex
	RZT5xwVjBd1khjfpq8x7L2R4tH/+x2TH60MIoQzoRLw+uvO3HoUs+TqdIROGjR+T
	86LQAe+eLKiuhmlR2j4d3dmMl5aCB4vRHmAr08a746m6ee7jF229DVv3ZzMp0VAU
	R2T57CWn8SgEXo/iLUc6lPqrahBJ2RjPw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr376mxr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:46:19 -0800 (PST)
Received: from twshared108295.02.prn6.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:46:18 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 0A00A3176920B; Thu, 10 Dec 2026 17:46:10 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Ian Bridges <icb@fastmail.org>
CC: <mike.michalo@gmail.com>, <linkinjeon@kernel.org>,
        <senozhatsky@chromium.org>, <tom@talpey.com>,
        <chenxiaosong@chenxiaosong.com>, <ematsumiya@suse.de>,
        <linux-cifs@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] ksmbd: add AES-GMAC signing support
Message-ID: <20261210155853.54c49c62af02@meta.com>
In-Reply-To: <20261103171742.18816-1-icb@fastmail.org>
References: <20261103111453.84804-1-mike.michalo@gmail.com>
	<20261103111453.84804-3-mike.michalo@gmail.com>
	<20261103171742.18816-1-icb@fastmail.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 17:46:10 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfXzOAmAP1EGlVl
 oi9uU3y5wnwVDDLOnAiWnVWxCJPfSpryEEnbqX4EttfzMm+gYj6X6P0gu0pEHMACumi3phEs1SN
 OeXAmY7ksa2jdWYH4vDJHawOvY+B84PP23bxkFUT9j4A1ufr5Z8CHS9Nh39VuJBjHrnhGS7isor
 7Dovf9SqxU+IsjDMk74GkmegcDRS21Xrxo61wwqoc8TKL3XtqC6XxE/35qc6w6esKTFqbpCnBy/
 KeJyCad42udAT1R61lokrMJLkH5Anf9rI2G5SS/PSIPutMFjB2MmSIDYyaLQ5HT/X9r9Wng+EKE
 lTWSNxzGpWrMBBSwboGbxehGvvhrudqsRNUJ2p/rYRKvsAj/SePE3/3u+aRnLzz7JBZuJec5jeH
 WL4zMxBBBbmeYp7csriX8USeF5HOaNK4Oq6FFBreb2gD+5K9a/Z3zoBWK7NrLd9U9zSSbNFNE8d
 D8ExgurO7BsxvMAW+wQ==
X-Proofpoint-GUID: JjDaVRAeFR1_IZYpQDGOtzp7ThSLSTT-
X-Proofpoint-ORIG-GUID: JjDaVRAeFR1_IZYpQDGOtzp7ThSLSTT-
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1b55eb cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=hGzw-44bAAAA:8
 a=FMa-wb9QxI8EZPyzGBEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=HvKuF1_PTVFglORKqfwH:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX5utSzjw9YZnR
 vsuPQDs9np7Io627tNAHLJlf1JHdvaN8i0eBmXBRcSFMKKUenR8yrxSs0UuRn1mBXpOBQegZcIE
 X1coOg/aPfoJza2HkZd7FTqNPj+KmvQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Ian,

Samba's 10 December 2026 advisory for CVE-2026-126983,
https://www.samba.org/samba/security/CVE-2026-126983.html, describes
the same two problems: signed error responses to unverified binds, and
nonce reuse across multichannel binds because the bound connections
share one signing key and restart MessageIds. It states that the bind
case cannot be fixed without a protocol change, and Samba removed
AES-128-GMAC from both client and server. If ksmbd adds GMAC, it should
land only after the verify-before-sign series and with the bind-reuse
problem acknowledged, or not at all until the protocol gets a
per-channel nonce.

James

