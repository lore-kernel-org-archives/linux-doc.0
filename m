Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491097;
	b=MupOBZ5mWpDK296Hy79HKNoswQoAlcrBs/V83HN6zxJQ9I7ghZGs/dCpYq5CTVJTWe8L
	 aR2UxfhDzcjXxd+Z8xoVnQP99IjBOBqbplXbqOVUUMRs7gor+tdUJ61pPEnV7FwJzmK4M
	 tdYvt+M5p2bcvn88GEAM6mfXCtlz68l3J+/K2BBLiUTH5vykrwEr2txNehD7w9Lqehjrc
	 H9Op0UI6lPbn3X2GcrEl4sdw2zEE+eFQnumBMCSQNC7P90C4owqeykwVUJuFEQiKzPJC2
	 gyEznpCSxFd8N/SpSCpKpik2Y6wqtxEU95Gi5Moz+EhE/zgN8Lph7glQiu138EKQJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
	b=473COKRuUxklyzE5T2yuCKHI+5yF+S4QzWDaWb1vFi5FPyRIQHvkEjhU+FKCvInDFNNi
	 kGDKOM0wa3FpswcZ2MH/gpuobzE9+wKDaSxlNiOejfOB4777OkP8HFvUbwy79QesVggJ1
	 SpePDMqOSUSPT04F2son0LZfFlfxydJuMAIBIB0szfpFSKe5ZaIGxdW+TUo+q/87F/9NJ
	 GOWPXEUs3bkkbYwZq42aLrIvUa9iTJ86m+tNe+HDgt4BwLwS/to816EGmKeRF6NBOsEP1
	 GZ2NaaLCxJj/OvANvclYUZRUiHKKjdS1PenHa07Q8p446w6kvVSYyjpVnbSgZINwXIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYodoNMj;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1B0606A32F
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 17:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYodoNMj
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso5738815ad.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491097; x=1797095897; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=eYodoNMjOWG47shyuTHtpXoex/OB/J4tHCjhHSzyk5B3Unu7B7oWbv4VNY56GwhKRE
         jFfp1dOitYvTgXXQoVcJTyjrw/PXiWvprDOE5WeWdDA5KmOUubWeRolwfwV09Y5ufR8D
         eM7IyNmZAneR8eL0t5q+p3MCbm5aGMdYwiBRnYeYYBPmP92OykB3tepJRpvDLRpq7SPw
         /cweEyqtbOJVy3mscOjXzd+b3qRZaMsMmoTL8+ZESjTJgZTqHqQzDqLDNSG5MeCFZFhk
         MdyEAqiB/SdH4XySzYU9H1e6Xj6TpczSMKC/+DxI7JlfO96O1mirVMIXSeP4YgGLira1
         k5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491097; x=1797095897;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=OG+Kfy4iqySbPPgN5a2+0zsz5NnYikX8Af/a7JX+VjOLIRCajK4IjS2oTOS6SZqNmz
         R/zz5d3bAmAcAQVzWsIXXSoV2nPNR9FHZ1BroFxRrTzqrQw5QWtlSbVBwVkfrFNCMEgq
         c2HnjCpQoOKcubgm9jitg2HbAG5llSxEoBSdo5TIvBHGooZFJeGi/yOaYxQuUqW6+U6J
         5kIvXG2S4CjUd7IKFTl/WCvOtPbCwb0cIIRClbelZypYJlsjcIZNxS/fKGF99scie190
         UW8mHg52LoZr6jt0KS6smqluqwgnvBEG2zp5c+GF+IOFDEtNTfWATvPACDc3e68x9e7I
         eFuA==
X-Forwarded-Encrypted: i=1; AL+hErGi1mZ43pACWpMKiZRJUlgHyvquf94aGlMoivsoyFGOf+qpWMXDqiSSJuBVDzSK1WCoivbWdCrlUXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhMuNmQXWqXt/+8A3W+Jg+5JRnetRndpAnlChwVJzB0tIzuXwg
	zEBTnhkF6AE0Qox4DIVRnCXTI88Cl4ABtdRy+VQmhRmjjcNkxeTRBiSM
X-Gm-Gg: AZFdTZdOZVglAJVmbrWDYMREtGm286rkuFrx8dP4O0OQYddHqd3qkdCuoq2Md0VBzO/
	aEm5JwQXlSAWz+qmfHrOTXT2FnHrkvkT243Zx36eCzhMjz3O1QS7a/g7kpRbiyR+VQe3dLpzwlm
	7vJx4E2V0fhgWypYKoto2J2/VLogt+ZQiCAKDwTVFQMKicymekblqbWZ5+9uZ/c2ysIJAD+yXj5
	BfiUM4FOayET9UGlMrPSyjQVZHhjANMEPpaDW4Z5sP2q7KfsZuVqahVs3gc0Nv3CpFJmiPltnMQ
	AP6WpJ68RHzwNml1DeT9whBZ8QLv5M7z5etg9lTLNsF62VnDUr3+pb6emm6fzBVpQAMzeABLlsh
	QETooMOSSmo984MRGeN0W9l9ATvrI6yRSnkygh54Vt+h/1mqnlOq8EKfBRh3U99RTRwoIiI7eiI
	A8RSGwQqFwlXinvp+yOASZ1uCykwee88Ug8DtqM+4nGgXVDJUIGzgFtv5ByNCNdA90c0GVbZSMg
	J/QzyHkPnn8RAZUvRoovAkMKQh29wuEDo0C0ZHNko6hZNhuPItDlmA1i/EYRjltpQWQPQD2cFhx
	bNOnDs+GzesVaW+azG2b34ujeqolJpQnV4T6ym3eTcNtpoeHI9e3CK+HFMirqep3K9XfxkBXvf6
	I6ihEWnnCmkDE23mBtFkvxvuNGBVaDlD/d3drQvUIbIAHfZuRSJWp+QL76V1XbQ==
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr55512575ad.6.1796491096594;
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm28247945ad.15.2026.12.05.09.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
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
Subject: Re: [PATCH 4/4] Docs/mm/damon/design: update for
 DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087838.104722.13116699003234234587.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-5-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:10 -0800 SJ Park wrote:

> Update DAMON design document for the newly added LRU-activeness DAMON
> filter type.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
