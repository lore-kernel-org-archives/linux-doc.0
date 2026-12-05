Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491062;
	b=mfXw9jrE8I1R9GsjAQPsfsieg94r2RQ3+jM7orJKDwYBBeJMSZXgedKCka9cETq5NxsO
	 xqM328c49V8n5QkbR8Ou6GyyZ8TTLSLAtfE2+KncOpDc+FsOomWLUGiBSlBEDCzk9qGNc
	 nDnXD2q72Pqj1jr0YxMjhNKltpceSV6io5mq9evukMkgkJTK8d2nyzsixKABJL5Wjlxjr
	 wja34VxnnyeZC+9Kp6nxs8Ymag8cYwONPqQzt0FvX8P0ChbZexUqP8phLDAEuR/73bxjy
	 hdVmNQCE6bYq8G7aBLrI5xmRzCuASREjbVHslLQkFqrM/svvRlVaLCQVMn5SRI3Oyhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
	b=WIEmV2eF15BPt18BL78jAnKvtk904TkyZcv0q8YjcCEALoG0F9z6qHVbiguiPc3spJAf
	 91Nfb+S0+EdlRcoUtUyDrGqGYkeN8JuzrSCW+FuynIqklYMR6g9+ZioaO2aVtXT9XolN9
	 ORoDvnzEr9c0TPGUlrPkj9di17nGqD6nrUWo/wRKRop+F4bf56MCeLNHHOiOzyIvkgLWB
	 Bxlseg0QSiLbgDKzCzWGKdbInvI0bzwBDVyCD5wpZBnRxZie1f27aUCDzs1fbSyZ98HN5
	 Ee0zCDMDKUtQavWXdFN9xZ1nORj40cp62FzyH8UFyTw1Tdcb/O5LpDM4prSKi+8Rq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKJrJfVV;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A622606A31F
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 17:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A622606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKJrJfVV
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so431141a91.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 09:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491062; x=1797095862; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=OKJrJfVVbKtGy9hmWV5yldIXaNbrLK/3O/k87xrtfk2CSpb7Bh9gz4fiWPppLF6TYs
         IW5f0keFv13qeDJYzm4+0v25df7ZWOvkMeGSitanOx8nHCj2o0/eiAg6993waSRfcQR8
         biGPmI9N01UqFpjqtDANSA9K3WAyEq0YLPv9iXnTD6z+J7wjt4VM9FLjbFpqTGhEjCS1
         amwywhVNJlFm5s+n5cj0XrgEX2abUeKSnzx9MhJJYP/3DRyh99bZqRFdAImWvvQETjUH
         UToLcZfP/uM9FGgBH1lLdylma4rI2MYvjryEDrE+/HyMFPmNZ7urgRPHTJ0K3sNE79IU
         UnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491062; x=1797095862;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=xg6w3uT2QUZpSvDCbPGo34tPkuBulQECVEklCOJ7Y6AQnF0LEpQWbm4kAVzUY/Nr28
         6mLMGC2BqHfB5ZGfljEO2KswlXwUDhvsU078yE0jNzHmNVdw4Zph0uE0UVZtefyu/nPQ
         nFMIf/aO2QEWZQd2kG14fOxxvVHPQGAPab+75JXfuZeICjItL0XNz4sucf2IYVIKBjbE
         Oxpj/s6HFFyw4UK4gQtwT6sbCPo8GqFMbiNXxdYv4PPSZ2j4NNFZywvDWlZ4tySyC/4P
         qGU4vSmUzUgMBzd4Nopfz4Cko+l9V+n6cPVydNEOAJixM4qd+i9uEeFVFVWvR6AroS0/
         VcMg==
X-Forwarded-Encrypted: i=1; AL+hErE5rH4t7uXhk5ijJqEYoyySHqwsLTH5DkPDxmupwyKrZhxKcT7nnvl6u+BRgNPi7ovrZTeM5Pe9VM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVwBCnKLX7yapbB3AyKcz6b6JWG3O3gejiMojEEhUb7U22F8F8
	Ut1kRkxJGCqPry9siRGXB1RnqKKSyex7LqH6Yk8rq/WXcjeq8f7hYDak
X-Gm-Gg: AZFdTZegrSJEM2wlWywtoC5MV2DzpI5fqB9i2EMOIKqpVhAVkAw2yoYMkz9VV2EH1cL
	mkDUnQP3UVjFKc0eto/Vq3WI+IYVFCOLokh7EdPoLSnV4ryGA6H1DN8kycibU4AMilhszMczASB
	CBlEIwuW4KiuNP+mF0QEI587rSdj6+0e+Fk/BlhU9nw3Xwbtv3Ix8mMmAZihi1UCD8ihwLwS5j/
	QROihy5zo9mHCzluynVcTBvBIZH1YS9x8DX3AIJtLYEu7fLFbBefM7HdSvVdMtFsRx9HqcTdcMp
	prg/giWY1jVAPmPw/CboPZPerIGlKG9fQB2NcLRpfQBPPK+FKF4A+UZfYgy8h7eCxsP43FgoN5T
	NyDbcenm8ibinJyp/pp4cq3klxAepgIarJwe94ir2fKIutNfP2C3XyzFim9kxliGRqIJVCdC+Jr
	x4goUDY9kXc69ppHH6VZXAEJEdzg4ePWkTdKPp7Ltz2uKOFTpu2rqqJLLNRZ8NHiavXEbgGDKUF
	mkzxi+EufE9i0vTl0zqRvFl+l0FJQmR6B66s4EKHZzi6PzRi1AECKUg+XAtlQNQYGl9hmUWHXPX
	zttwMkJ0fHHnQJlDOOxnSVEGpMy337RQnKNXzbq3xAWvGh3n5hja7fzu4iMIQWGLK3iZdvSE8Dl
	WiyS0p3PULhQTMYvX888hE3E7Gli0kk8jolD3PFKsT/DiNUNVVJvPVrvsUA8cTQ==
X-Received: by 2002:a17:90b:4b02:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b5e0600d8fmr4435842a91.17.1796491061613;
        Sat, 05 Dec 2026 09:17:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm15381867a91.3.2026.12.05.09.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:40 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement
 DAMON_FILTER_TYPE_ACTIVE operation
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087812.104716.470941636811035781.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-3-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:

> Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> to show if the folio of the given memory is on an active LRU list.

Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
clears PG_active when it puts a folio on a generation list, so
folio_test_active() ends up false for pretty much every folio on the
LRU.

In a QEMU guest on mm-new with MGLRU on, the active probe never hit
while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
set to 0, the probe saw roughly that amount. The existing DAMOS active
filter has the same issue.

Since some distros like Arch enable MGLRU by default, it might be worth
handling. Would checking lru_gen_is_active() for the folio's generation
make sense to you? Or maybe just a note in the doc, if that's simpler.

Thanks,
Aveline Noir
