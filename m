Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924036;
	b=lDdEuFNuGJOZkU13oEqPNePfrJ3c+7XXyimZSK55a4P+45L+pDKxXVIo19OwDj7tccM/
	 UIz430myo5CfPnpIHXHdOcr/SArtiFz14qfqA18rCH5ZEBfiR4hCCEmaor5WLhFu05lrP
	 zDOZj7RXFr4+y0z51UqhPXBBsCZcwzGva4VaduOvvMyo1aiPmRo6HNfIT8WpqfupJH796
	 3+bQS+zkirDvCVbtp1rFMnrZ6yIJIL0ldFpaYdq+eY0xhS2glTbsWwrk69KG0VRYMcXsz
	 Qex/hDNqzDiFnfNpWBcpI8qeJ2BDYxuU4CaQ9hiHd1DudlvNkAEono87gFjtrTrPRVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
	b=l3BoScQAvDnm9A4KdT6Xdw+tl+1fMLMPuyU6mnS/eDiD4WwHFwwVxPSgSimuR3rPP/0b
	 RgA1cGAOnvwabeQL7HMVB1Bcj8+sBhHhySsPoOCqzl3UFf1pseNjgSHVf15FRBWnOcMVX
	 lcZexkt7MgejnOj44cq71FX+fUMBHlFqSZEnhM84nxokw/LAvJ0lGw309RpGvd8F8Tg0Z
	 IfglbMe3xclpJ3D6aBSWsccC6vRENXxA0l3Ck7ZEiQj7nxLI0WFxh2g0Q2l1ChKK0y92K
	 w1RLXICQt0SBu5DXRcxZn4IlyexB1Z3QFN39+pSqydr1OVXMzSPkM52/ody7WlJRn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7FC60A3827
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7FC60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c336eab8so6027734eec.0
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 19:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1795924035; x=1796528835; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=Y985qc9QTsi8XQicxRoAvwDdcVKtLkvwPYn4bwnvAMrsQmGdzWP9mJPn8gaVedqOSs
         PquTBFP5XiZcx86C27/EeOvy7yW8PQ52IKi63EHQoXbeuzok26hmkuNrk5sUsNzIVgff
         65y0jkYqvBh6TO5KY7Tv2ANCvYUmMs2+rELYGBH/klsN6yv5nY4318CTs+1k0SZCfWVX
         VXd61LhxgVB8GgzLdfdkIj8JqcovwHW2YFrEhdjy4Bx+IYyp8I3mvSLULsxlyHbHxfqU
         4Nq3egg4glmJZMkQ3KZpTsUYOQVuKgGF5f/jXLTHJh97C4S285npHVPeRqyET/1wpHZu
         z4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924035; x=1796528835;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=FR/rSa907HzHmB9P5Dm0KBvmuqDoNDTamaGcgLTNPIrhF4bCWIQFkxO+F3kdlnF4iY
         JYn29EwwMoq0ukUBu7vG/jxVkCeds2M/EzBU9z9wxdBZ3UwCGlotGcKfb6Ia65RIMlXZ
         OVgEGsXOF+VGbbQ1vJuYmV5No0ngMfMJpl4jWlmDRtuMFxJbJ5uqISk+kj6tK0Fwbd/T
         rkwp4J9DEuto8ioLCm5pOoz+NwZVlWuvdv8kBYHeCRjFw5Q3oEz+Ii66QLJFh0GEEKpy
         fh1qd7KWj8/7BvRREg7S84AC83ZoNs+xnCWy3qvgQjln51uPRbWI/cHoMjYqBTAnwAkO
         N3bw==
X-Forwarded-Encrypted: i=1; AL+hErHCh4gSRwE9fLvqMnPM7bZP90rJ4rY5q9JklIuu6s9qoQzWfpfJavr3S5urSf7eUOPCJGod9K7IL/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sALbIRHB1GDcIcGpTWqFUptsyu4qKe9+HTE5C4TVYM+llydE8
	kNbP0+bOhICU4ZqFYqU8qme5ajTjhI1juqC3t36k/SVvTub4ThXbQRtW9b+e9FP+Mg==
X-Gm-Gg: AZFdTZf8qfuBQw/1wyzzj0SqCBPvfQqpqOeiNdg2A3EMY3a0erzUKzA/bGqpuFx3qzE
	ZCmmnS6hOl4+6aejjlMiC5WgbtlTshAzi6Lm+PrA8DhqCeXz6n0HE87RaGSnXU/bt3J1BzK8bt1
	HQ24c52LRT0IHTWQGQ0OULi0IBWUVhoAgrdBxUCi/H+8MFuQ5zC1OGKlc0/+Fggrr1eDjlOt7qp
	sNdpKXcBi2r4y2fIFa+4YRIEbtWrf9xLzt4iX8GGnPu7EEQkS3E5Aqh9MJw6x0KI44xogtU5nlt
	O9dDwEOXa7FhWlr1BST943Bn5gDBPYeKLDXAjuHCtA/fPvxknt4GmYYO9IYINJMKDNATOdSNBaW
	jYFcVmQNuee7hRf+QStTSE0KHVDOzeJjHOxzUXEusSIqOvHTL9fqYLqIQxqXXIaor61W/JG95Hq
	LJdQNX9FszqfFpycBid2MoaOpMtipZVDn/nQZUd09qNiT1gcapSKnIEXSTL40zyksinKdPCWDog
	8LcvOJhq603YbuA8So8k+ntCjgC/sB7+uo0DxjfiLMvgUxfmSUNklA1liKM5tJkdU838ZOJ5TEw
	zAE064zNJVkyHygbJmZ1l/OIjw0Da8wErNuTdWJRQxskwJA=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr10680511eec.2.1795924034991;
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm91276018eec.6.2026.11.28.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Sat, 28 Nov 2026 19:47:02 -0800
Message-Id: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>
In-Reply-To: <20261127183351.952174-1-shaopei_1012@163.com>
To: Shaopei Zhu <shaopei_1012@163.com>
X-Mailer: iPhone Mail (24A446)



> On Nov 27, 2026, at 10:35=E2=80=AFAM, Shaopei Zhu <shaopei_1012@163.com> w=
rote:
>=20

>=20
> exFAT has a single size and valid_size per file, so clusters can only
> be appended at a cluster boundary of a fully initialized file.  The
> destination is therefore first zero-filled up to the end of its last
> cluster with exfat_extend_valid_size(), leaving a zero-filled gap
> between the original and the appended data when its size is not
> cluster aligned.  This keeps stale on-disk data out of the file and is
> documented in the uapi header. =20

This is weird behavior from an otherwise fairly reasonable API. How about re=
jecting a request that would require inserting zeros into the middle of the r=
esulting file instead of automatically inserting zeros?

=E2=80=94Andy=
