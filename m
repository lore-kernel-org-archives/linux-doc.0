Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727437;
	b=F68jXB0gmBghxQmEf47fsvrFyrBlo30A8rCmUVGZ2h+vGRRHbVIWVtkIUQUU6hrr+GXg
	 fZqi2RwuFAjOKhGmHZJGE3iC7goHrtA+a7kmyLknxgiYKt/o/OPXpd356ewEsOD8oPK2l
	 qS0DNlBDKO7jf+TdWDRohyr0KA8qgran77xhiWZLzNADhrKxfu2fq2r2VUqqUGx/VL8da
	 AofJsriWaZe++kFGECjMmrbjW/u03UhIKntOP02WSH3bFQ/DLSrCcqGEoX+RfyKMGpfNJ
	 fgyaMtF0m3VQreYgewPYnMw1Qm2r7El0b0x9Nv4FLZhJrP6AD8L5JpmlHYHSjFFGVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
	b=ycW6PHJyayhd9+6V+wiCXyVI4A7jDw7tyvZp2i1sU6cL+/SMkl1O8+M7aglFvxIcdRxp
	 sC80aRneAFQz7og2xyPEBDVtuRElS14rLR8ZLZXNs8lKh8bvOODMNq+Q3YSWOq/GGTARL
	 CnXFIccNO89fWMCVJyjNcX3RZqXdQ8O9buoMbYjVKsgQmgVwtg6zXalRpQcEbHz+1Rq8i
	 OlajGbcOr3uIerliKK9Oak/DaLOMHurn9IgmN/Qn1qjYDvsVuJB7xuXJyA9QA6VCOtwXA
	 VGSeEQmXEwZffQ2Omv7ySp/UU8gdXFBnooGvTdfBNj6v6sxRLh3Mmn4iqrYqyFW2s3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CDB606A33B
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CDB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f71743cfafso741305ad.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797727437; x=1798332237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=pgw1YGfYS/yO92s7oU6hnmGj/4TE9jJkiBdoNBC9TV4CCAMxvRCbpPRAqzsWZTkUqs
         mL88lf3PRpr2OLerrI/UarNY1Rr+ra4XY8UHByvBo/bFaZq9Qz0YpWSi6R7LSa2RgJMf
         2KcrNUWpb1ko5mUEk1ARuViNnUeDdNyxpfbZo4BmNyjCiIQGPc9mYNSWoKzsJeVRskhZ
         BUodh7IPL9TLreBwI5exmYe2/VaOwgfRKtZnnTa6o7Fnqe+ze9bPK9tko2kgcbpHmIeR
         d7nxAVNi/+2dTHKZqEITsGqGT8MTcG034Ia6Z0EacPca1X6Q6x5I1t9QnCb7qemuzIFv
         iUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727437; x=1798332237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=kGxZG+1aNZRTwcXiJ/JbAxEX5kgHomhNTWbuE+B1jQ7MaE8BTdXXfjWdBywIpgA0/6
         MRyZxvaPNZcO5XIMZTeYoe9lLBSMRxCK8csQjRAawlWgwp7dCS4VM3K4fF2AXJKKIiKK
         d9O/i56tVvIxQPOpZGTLRvDPKjr/07NjFiNR4iYkwOdGK+1j48WWDmTiTMotJuEvXIcl
         9cUta18dB3BHEMC9r/Jz6PZ4OM3chsxVU4A4m7FSjHjH3sVmQZB7IKnQ1g0sBKcTidkY
         bXcVaos12ZZ7PH8ok+Wg+DdtZfdnnkAHLgQvBg1QbEtKlaPQqMItC1503XfEWWq77Jgc
         GlEg==
X-Forwarded-Encrypted: i=1; AL+hErGrJA1DRyrqFGDEsYg8Bpn7AQhfez+IL8ypolnZbiniu6oiaRA/xhq61rSBUGBP0WkbDdEUyKXHTB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESxQ+Td/nPm8WO3gXhACv1hiboRi141gdmKqcDN23M44Ye0e/V
	/pJm9VL9n7sOf+HhhhL0K4sa0AUJvircCGelxNrA9p6ffc7Dz/my8KXo7SvXgC8xSkU=
X-Gm-Gg: AZFdTZcnquBPwrDr+i7URdRNoQXsZNZJqPqzo46D9rSuU7kDNlv0FLoHvZf+g2ijKqg
	NUlLaHlUrHh0VHooxmeVoWoDq5Y416lHyLp6r3rHc2qJqExt5B4xnCmJ9imma3If6lvkQqvha8X
	AEA0008OPKQsKcj+ADXQZ7WtMPolB5qPIlLKIKG1m/lxJFSIKE8HIiDihAuCJauWcRtcs8ZKUOI
	qjGTjQletGc3p6TKFAw/NARLQ/Hz/DoWvs/lECsBoTe2FsBX6dhbvqHEQrGiXQgHAK2HyTxAnyi
	T9h0f4F+X3iAg6Va5t+jaxwiMMg49mRV20GBcIS49MMwgVLDbI7n207bLZXjL2RxIxEf73viYKZ
	3KrT19z+pTHscGOaXelkesaoXX0JNk28eaOWUQBfb2/na/VOD+EEPcA1gEU+NDstbiMOaOTUirs
	4fBlCJIVyRTOFYK7QrKN1SVXge23ClxULh1Lhjh66Xo9dmvqBtx55TQVVIJNrv6ShujdoNYsxAA
	dhKKzrRAL+uqXxup8iwEvtt1YsHWe+RIrqlCTqPACDi7sK2gqIXQFDT6CrxAiwCNfpVpD1QUeZ5
	8JPyyeuwgW5xJkkpmoejJ6+0tiiQKwJnQgcei3ux0ZJPQNAhNX4Rgy4oIXT8fn6kkTBD7TzDy1b
	EVkAo7xbs8F0KuGwNtg==
X-Received: by 2002:a17:902:fc46:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f590f09f90mr22061765ad.61.1797727436807;
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52db2esm17237825ad.76.2026.12.19.16.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Date: Sat, 19 Dec 2026 16:43:53 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, Nicolas Dichtel <nicolas.dichtel@6wind.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Danielle Ratson
 <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219164353.19900be4@phoenix.local>
In-Reply-To: <ayccvAE0a1XrSQ_a@L30177.local>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
	<20261219151215.0591f141@kernel.org>
	<ayccvAE0a1XrSQ_a@L30177.local>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 01:09:32 +0100
Vincent Jardin <vjardin@free.fr> wrote:

> On Sat, 19 Dec 2026 15:12:15 -0800, Jakub Kicinski wrote:
> > It'd be great to get a review here from someone with routing know-how.
> > Perhaps FRR people since you mentioned FRR in the cover letter?
> >
> > Is there interest in deploying LISP on Linux?  
> 
> I am one of the FRRouting maintainers. I prepare the LISP support:
> a lispd daemon will handle the related kernel LISP nexthop.
> Before I emit a pull request on FRR, I want the kernel side to be
> solid 
> 
> Of course, I do not merge my own FRR code, I will ask other FRR
> maintainers for their reviews.

What about interoperability? If I remember correctly Cisco had
there own non-standard extensions to LISP.

What did you test with? Linux to Linux is uninteresting.
