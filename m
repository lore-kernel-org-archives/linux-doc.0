Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964307;
	b=p6rkHe7I4zwHFMyj9mZ2085cwxvFbmB1shstijAP8kROdveE/rbBt/ofgMXrhNdP1pwK
	 A2C8oF+ZxiryBL3y5935x9Q3/TGvL142VYsLCGWPCYxR+Xxx3yRXYA/kEbxCnrXFbNOFP
	 Dynqhp3kNVOBnuDHlU9bR9l/D7yTjTUqDAMfc2L+QkNFQbalk3if3hcwd4O4jrPfZW4Mx
	 gW2EUSEZysdW7e8B8LObr8XkFx/Cr/aa49HIXZGrKHXlvt6PZFHvvYXbq/PKiSh4uhi9J
	 WG0OmK+DP1A8fvVMPvy0Kwa2yMfr5m4yFx+3W2pydHkkXhCtOB7yXbyOsAHXwJXR2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
	b=iyzJy8JA7zi2muhEpCeJ8J0jNoRoIyL+wM3Ai5MdLQ4Uwzzxi6RId1tBqxKT1YgNSPaz
	 L+MN/JFQJLUINYDQaXDOL0KcV7ZjJ8zi4FiXrJPc11UXB2brjRSNl5Skr6M8Mm7O1MFuh
	 CfDrUMe0Ocw6jcNg3jt30/SxYYnmLtcLG9ar/UlqXS3WqKqIPLaKZO848wOluzx12X9+N
	 gAvjVTYlmikGCsMDLZMbAavVI5dxZNaQLIQbcqP0ErsWiz4RnJbLkw4OPxPKjMRMGTCGM
	 QBaV530oacicG6iHHPI0W3TxKS8GFJIJT0LmsCJA83i5fKrEZtHq1BtYuX/qAjfOVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A751606A32F
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 04:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A751606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso140455a91.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964306; x=1797569106; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=kXqtMjBGFQqxfzVmLel/SJsmPXRWCLwA8gPukHFUef9z7FI/VQ2falWFp+LOV9why8
         6lYU+AmdO9h9qfal8V9OIH1/Lu2gMHiRbxSF4MrT6IAYsERUx0IuWrnOK0eWqs5lrTWu
         0jnx2sBv3dFKi0kK8jHV5spdzC2C6wsAs6JA/R2Z+7/67KXR0BEt1QbIriKffNIdkNvs
         SEdQQG6jc9cX+5kpVX86Cxe3B16eK5adFW4Jn4Pw/e6DQU4VOujC7SrFGq84BnNxRVaY
         b8fOzJLRPSEpS1MUprDwbUCmV6a7vJi1o8W2gwZw/RM0HrW225EHoCqdKTCO6WNZjmI6
         p8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964306; x=1797569106;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=Ieu47E8WLbbirJfF0q+sXUlClTNtDEh/hZPuT8DrWl/ZKZwZo30uMeMeKRRDsGTBIB
         A8Xp1WuO4Lt6P0LO4TqJL7rYEJZO0Qxvsl36NnadVfJsUutAhgzZWAk95EA7Ohc9gc0O
         QYP0Raevk48xymNo44/8B6qkArkH/VrRiE48IUv/bSHLk2amG/xo4Y0LUE7FQO86+bnR
         zsfGWuln9CHdYZM45AhUX2ndWtQhj3ubCMcdGIPTz7dTay0DAfc++OW5yzJPHXcs2mXd
         O3EVl0khGVjBfA92bjCM9/RT5n6YpKtUl62eWSoNzjweZnzFqYJEZPhVJDSwQ6XfNq5A
         46Jg==
X-Forwarded-Encrypted: i=1; AL+hErHmrFQ1sB8Xts7Z/R3GXW35jrGhEhJb7zI7dD66cJoAcfY32+5Gevigi/qHNsPE+v5UglcAdBIstvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvKhQqMPqKOLIoP4ruyUZ9/j3eVkiG5Q32aDwp1ksP4ubk2RbM
	J2hUaSpRikNcyQLo9R0YphRJe71/SK5nwhqVpMNklQ4/OE9q0dmIv6/E
X-Gm-Gg: AZFdTZfyr9NwMRKW19AN3iiPHTngYaRok2Bs80BqC//ITufG6lTeq9oWjSwmqL8m0Fq
	Fdq9oRVGmd+LHB2zeQEpyPtdoHobP6yBmy1Nm/7uzwXH+oX451RRCYgd2t/PmoY1qcckwB3J69L
	ZTg4hs4azEKVc4lyNhQAZ93DWlA51Mfo+i55lFsOH9efvI/6SjqC/o5qpZJ2Pg7j3T5MaEZ1AeZ
	kooWhqDTzKghWVw0YeKdEEaPAt3sv68ai6wQq42cM7h9NT2kyiG3e8O5GqUWMmnj82jmh2A1RFS
	Y5l0kdLInQuvKCiXeHU3qpIZOJCKsbBG+20VMVQfuIcdHHkczfZMMS7RgXQxBONGIs1whSa6Imh
	ILmxVp5I8OfK3U4xLFxW16FNu1bBPMEiT84zICG8EZTqP/TzAk2siXUorU2/J7k08Ytu/Pb77ZW
	VKB/h4vogYNCLVXG84DCYtAbpJZXV3+hx4SdexK0QixCj4S3uqoSHaW+5VTaZdoNi5J4DSWISyF
	BKANMBxLbnsFm/1bEWY6biAiVRGkmJxDYHO/eyVT38jPXitSHh5JTfl4zG9kSlSdXN3TubwZaH1
	AcmB4nslsGNUh8Af1hhx7ut8b4cdL0PFDcZMAXfAxOdyvxUkuq00vSKo9NG+a5VcYOWAp4EPrNe
	7QhMu1OKUKZ5SwijEKRTL7CMhRlahFTGNtg==
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr273154a91.29.1796964306431;
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1322958a91.9.2026.12.10.20.45.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 04:45:05 +0000
Message-Id: <DNHMOLKD6ALB.M4B51Z9P0V3P@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE
 relocations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Haowen Deng" <denghaowen59@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261210083724.1489-2-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com> <20261210083724.1489-2-denghaowen59@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 12:37 AM Haowen Deng <denghaowen59@gmail.com> wrote:
> Match integers before the general name check. Require equal sizes, then
> compare signedness unless either type is plain char. The kernel builds
> with -funsigned-char while BPF programs can encode plain char as signed,
> so allow two plain char types to match regardless of signedness. Keep
> signed char and unsigned char distinct from plain char.

I'm assuming Andrii will take another look and land.

overall lgtm
Acked-by: Alexei Starovoitov <ast@kernel.org>
