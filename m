Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246077;
	b=VLFcv44pUWkxiXwC8nuffLV1yfzlRaocwN+KDjyEc1k2X1ZDSiQbl1Cq+Xc/f9H1pwlH
	 aTeEvO2sOTLQWntTtF5Srd5XwFS6iuTcXWC4JwRkZAaO/tCyN25ggs+sjtWoZKT9hxPP5
	 eEpsZUVNtOK6TYx9oaGe78wNu2mViVVD51YsW9UBoXYMK4l864anJR2f3WBp2fipv9n7W
	 OFZHTTgmYDU5cwN6ePsenXTExMO7egdrhz5UFXc3OW75UMK645Tvzm98npn7j7f0z5c9t
	 5p+AUhiVqvYCXF+0jvFEnC+ks8EyJIudcobGV1+4ZWmrDjw8fnKkurbrqkaKI/dGMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246077;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=iPP+vZPdNYgI8ntndWbYn1fAmoMS/3x+rNvGRyjxIr8=;
	b=g0cgdOnnGFxxLHQDFbjTLqVHsiiYY8fmh2b8pEH3HHXi1kvA6BiciU1+thbQPHKChWra
	 WqGqnDH9PwP2dBT/2V16IDN9B75Jg+N1ElMDb1zsrF235Sm3cd15NquzseknocvAGZXEi
	 p7ZLef6XfQeRYRswL+nXZgh5jJ/fnF81fcdn1bGXKAp8j9hw5UqwzkshgNSoZa9SCpJke
	 PIa5322TGstr79WBu77uuY1g6BlDhAcgf1KcHn04SpAqJc+28jBWMvkvhlq2Bq39Dp5b7
	 WTsfDUXF6xv9qsRre54GH7GKgorFMVPpmOSdHkUvwOpluFZi4M76LWQFdfDhakkuiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e2YBeZdF;
	arc=none smtp.remote-ip=91.218.175.134
Received: from mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E42606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 11:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e2YBeZdF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iPP+vZPdNYgI8ntndWbYn1fAmoMS/3x+rNvGRyjxIr8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797246073; v=1; x=1797850873;
 b=e2YBeZdF0EZGVzF9XkqkATLCE9FPjXQpSsQCfST37TE+bm8rzfj1pOSW44Y08O09HnMFUe7l
 qJBuWHS0e9s3mAkm5uQ770OePGQ5pphi7zME2WumYOm+cAAY8SYV8hBVZDWFcftvV5TJ89bY0RG
 xZoDZIxsLpAJbX584jGomCQo=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3503ceceb80347bd;
	Mon, 14 Dec 2026 11:01:13 +0000
X-Mizu-Trace-ID: 3503ceceb80347bd
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c390766295so6343e87.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 03:01:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOkgqs7cY0t7/a9JLtPlhTBdXd523ycmGXD1LLxva+p+jExTh581t+RhzVuz1icNk75GzyTKJg1BU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU/EGEtB2iq9kfkqbqU27cXffJqPx5cCIaZvm55yDXveDm88wX
	3ELigC20X0AiX5mxiEC+gY0+NpwD5HuDSHtCaS6/tU+4EzvjPiCq6EtoY5ufJM+5X7kVZ7AqvCa
	SCLKVRh/msYbTW+vpBIMI5KyQl42IZ0FR7eP/ycYA
X-Received: by 2002:a05:6512:31cf:b0:5c3:9e8a:9619 with SMTP id
 2adb3069b0e04-5c51330bed8mr121384e87.33.1797246070371; Mon, 14 Dec 2026
 03:01:10 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net>
 <P8MJBJV--F-9@tutamail.com> <20261213163629.3947803-1-fuad.tabba@linux.dev> <P8kfd-9--F-9@tutamail.com>
In-Reply-To: <P8kfd-9--F-9@tutamail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 11:00:33 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzDq4nc-CwUL6=P5iX8Chtgd-bAUGrWs3hxPGRZ41wx3Q@mail.gmail.com>
X-Gm-Features: Aa3M54oDxVZBtuiS_m7udrtWW3cllQIoTyosDR-Ef_6CKsPfw5jVtAqyjXFUJF0
Message-ID: <CA+EHjTzDq4nc-CwUL6=P5iX8Chtgd-bAUGrWs3hxPGRZ41wx3Q@mail.gmail.com>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel Documentation
To: diaa.hanna@tutamail.com
Cc: Jonathan Corbet <corbet@lwn.net>, Linux Doc <linux-doc@vger.kernel.org>, 
	Mostafa Saleh <smostafa@google.com>, taimkellizy@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Diaa,

On Sun, 13 Dec 2026 18:33:53 +0000, diaa.hanna@tutamail.com wrote:
> Hello!
>
> Yes, please CC me. I would be happy to review it. Also, could you
> please CC Taim Kellizy (taimkellizy@gmail.com)? He is an excellent
> translator and the same friend I mentioned in my original email,
> whom I am currently working with.

Will do.

> Are you open to collaboration on the Arabic translation? I have been
> working on translating the eBPF documentation, as it is the area
> I am most familiar with, and therefore more comfortable with its
> terminology and translations.

Sure. The series I'm posting adds right-to-left layout, an Arabic
directory and its first page. If Jon applies it, other pages can be
added, and I'll be happy to review your series.

> Also, could you point me towards some resources where I can learn
> more about the kernel development cycle? I understand that there are
> specific times during the cycle when it is best to submit changes and
> patches, but since I am new to the community, my knowledge is still
> limited. I would love to learn more about it.

The two weeks after a kernel release are the merge window. Maintainers
send Linus the patches they've queued for the next release, and they
don't usually take new ones then. New patches are best posted once the
merge window closes, which is when -rc1 is released. The next one
should be mid-January.

Documentation/process/2.Process.rst describes the cycle, and so does
process/howto.rst, which is the page I translated. Greg Kroah-Hartman
and Marc Zyngier also have talks on how to contribute [1][2]. The
videos are old but still relevant.

Cheers,
/fuad

[1] https://www.youtube.com/watch?v=LLBrBBImJt4&t=2350s
[2] https://www.youtube.com/watch?v=LIdznotOxvg&t=1851s
