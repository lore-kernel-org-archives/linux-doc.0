Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182505;
	b=eOCMGanLJ/c0s86vSbZvHbRPwWCrVhOMd1SzVSLPOFL0RWaVIEqcZAinVWcxchEUuJr4
	 xzPY+9s9QWoV6B6eDqbOC7ANnvz3hVXlW9z4FoQ+7iOlGP8HlrrvF1lfr6Tr/M4JVRbv8
	 gg4ECU08jaYzMx+fE64YfpVsXAM34ME0hGqJMQGXRurQwRpMtm3xukcBpwwmc56H2rU7P
	 Tn7+3RbuD7WdYuRsIK1rxbJJVpFCK6afXdSwbtJ9ZONEAUD0NtNa/Qu5n19OrGF2RupB3
	 e9kVtSDvK7pk/sHELzUmKfEc7KMSGuznOExjb1pb5OOlogbrIiDfjTgomnu1a/tPf9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:Mime-Version:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
	b=rrL7M8vag/igP9wriPqiXGjH8GR4ZcdvDFO9pi1VCGsSwDNXaYPlfU7xqNXPd+RZsJ3b
	 6fSuvj+pGXlbmkL2MKvwzC2s79QlBoa2O25b79tdfI6O+K+FR0i/sFxt5qMd/2gSFUBW5
	 edajKinE15x4a5Kd4YlQk4J2nsYaj3MlNv1t7tvjxWuMb0NY64OFZe9O4tlpOtJ5bNS5D
	 X6Ghf5X2TbXtnvygw4dKWfKQ+MHe1mmlftGZXlp1VcjmXdflF+jUGe39QbAq0rJ5kw04h
	 BaIFIa36duzHH2lonvc+3vqSIzTs/wlTMYPgYdtC9ZF3vYPhl7DescEPU8LdbBcX7AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/avgfeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F30606A32F
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 03:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/avgfeV
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4e2fcc300so113180207b3.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 19:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182504; cv=none;
        d=google.com; s=arc-20260327;
        b=ZSUGrJj8SJx53/8Z/EQXG31c7znJS2Wat/fNkEQsY5lBS/DJfhQQ/vheFBMZVTquqp
         PTlieDlyrgk4rFp6ZFsgnw5x9BVfy1VoLFkXhwIGgHrcLS8KTlS3M4gg+diGBtE4ABTa
         yW6EyrbgJcq7OoozoQY4q7EtmnNmnZwK4zEjphA65A8EkL9YWTDikhlWZmKDnZVn92e0
         FD9XLvD2P5XgL6QZrHbB/maw5klN/60JD2mVdQ3kZcQmI2HHaZm0qdv+2Fv4sYPleWjp
         vUTn1GxUfXNx7nW33RTdCG09tTirtgO/4+sbfMg1QgS4uGdQTfXW+tIvvovt0IFLYuqy
         OskA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:in-reply-to:from:dkim-signature;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        fh=uyEZadhb/6/UHiEkOxyfcQNnxDoVGqOFTzsZGznzgOg=;
        b=Ywb8WNWaLzyiEMBV/0oqnL1WPaPeeaRwIJ7p4hjEMGSFUzyRFB/c5O3B/DXfz01zAo
         XziS8+D0iAvWAZY7jN72byiZFKs/j9otAj1nmerc2E+EXMNC8DMXMf4RvFc2JD4ZPsOc
         KUHZU9J/XAPBKLEhL81Yyh1KoNHvPnzW454hWKr3CK29yoyzRSaCLBio7RVJGf9v3O2d
         0p4T/jf71NhOGGz1uh6kDAJ6Tx9Hh2Rcs1vhZAF3tWChzFEEsGmx8+qgcGRFAsDbJjSy
         E9YYvSQSZJshbAyft1kP8PYEL4T/4rTJ2wdsq3OEPAY/jxs7fXP9Ra2/I8XxArBYo4FX
         U6Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182504; x=1796787304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=b/avgfeVSnsOLIN78Jrk1jpc3Jcw3YpjIJVaR8GgiMIQcoiW4E0jBO3WK8aYn8BKNv
         Dnt5/H0OPgoMIOBmcllZ8UK32yzwTl0vpiUp1JnF7JppnWiRM+HKlH3K4AHPQjnOb6uI
         UB2Hc/RUl1kja0Wjqu9VBQWYOo9U7kAcitM8J1Tdi7gTJtBCNa/t/5xZgz0js4sAV5UV
         C0gTSInO+Mggd8hhaKRXoG9kdiNJ9RxTH56ZyJudm21y3SBbSteJ+5Nsia9cKiwJdZMt
         AZlU8FeuNHVnlk4rrEXp1dEgUSS/hxfnMaI0m1dIs2fBx/FkyVd3FexVeY2X5M2eIHfI
         XHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182504; x=1796787304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=Nb/u8jWFH3cg4Z5TVVUcHOporFECHo9tYxgSTTuPgQ7R/tDCSJOIuhH/VGInCkd4Wk
         lzlj342d9GP0T+yh1bkYeSUpqffE1Hb8zQ/Dza6B8Oq2eA+JvmVDSULn9Yn3B/Pxep27
         Z1HySqpT0O1WQyKx+B1Rlu57e2OjwCLtQW/++f9VdTop6ZmRQWxA01jkdaM0p8GCrNet
         QGuCrUaTJfgvk5rWF+KsivbaCntWYFRNliUkpS8z5alv0agGnR7JJawOGGrNUrboS2c3
         FNqqquOpBtiSrYOMpkkspdpRT5AnMV5H9dT4BT4Yjoz3gSypzTbKK7Npxo2WMALTFnU+
         9Yng==
X-Forwarded-Encrypted: i=1; AL+hErGolF990YH96olUUUmdOEFb0jsmH82pCLWx97BM1LmYqhM/9aBz/vUedainJwSgn3KHZHsKGeHsWqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FqXuyczYu4jOuuKCayQLjCffeTEt+C5fa4D45pqrA65kRLhyr
	8nDsEBc5g068yXSRlygMqlrhXA1sk5+OOF4wu4RmLIGSY99n45YfA2nTr0ojlnrFWjQ0cHWihf4
	bWylI1NL79F3F2fyyGlC1D0kCcc4nmdTTTekO9Z3ndw==
X-Gm-Gg: AZFdTZf3WKJZ3WiYlfy8R6aO7jcf3Uw4K7+I33NXMVfvZFkx2ah/5wafhxhP+2DPxtN
	Bih+Hv4yifAc6l8/PfeySDq783vL8X/hIjJtVGSNx0KgaebuXRh3B6TyONbDdwHftrnT9L7e/qI
	Wm0PCBAudmJ5lmZQJheBw9nYFelB8gyV57b3SQKYLv2pHUbddiSM1zmEdszBd0fOA30Jh2RAk5T
	a5FdNU/ZjTOl4+i6yfzA5dAJ07GWogBdRWqJGMfiGj1NzRc10MxEp4N+KHAu4euOlSDO4RI3ahM
	Pmvu9lcmel5586Vsu9l0jGBPV8xTzQB9gAWAGCmt+CCdOHzQS4H+I+RGWOMoNw7fxQieBA6UCLz
	TliHYAjwf8JlaSgbOzHYZi8fUd7ld37n8o4M=
X-Received: by 2002:a05:690c:e3f3:b0:8b5:633a:d5ac with SMTP id
 00721157ae682-8b5633ad6b9mr96961567b3.94.1796182504195; Tue, 01 Dec 2026
 19:35:04 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:35:03 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-19-zhangzhanpeng.jasper@bytedance.com> <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
Date: Tue, 1 Dec 2026 21:35:03 -0600
X-Gm-Features: Aa3M54pQLKVOwp4EmEnJcuz13pWfpfTDtqJBCvIyW2mYBcDRiuqmFzhBgJjKt6M
Message-ID: <CACnXVnfdFzyqsMCkrAMvuQmMPMFP6LuAwoRBREg6SKpnyBhBOA@mail.gmail.com>
Subject: Re: [PATCH v13 06/11] riscv: enable NMI-safe lockdep irqflags tracking
To: Clement Leger <clement.leger@linux.dev>
Cc: pjw <pjw@kernel.org>, palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, 
	alex <alex@ghiti.fr>, "himanshu.chauhan" <himanshu.chauhan@oss.qualcomm.com>, 
	conor <conor@kernel.org>, "anup.patel" <anup.patel@oss.qualcomm.com>, cuiyunhui@bytedance.com, 
	"atish.patra" <atish.patra@linux.dev>, peterz <peterz@infradead.org>, mingo <mingo@redhat.com>, 
	acme <acme@kernel.org>, namhyung <namhyung@kernel.org>, 
	"mark.rutland" <mark.rutland@arm.com>, 
	"alexander.shishkin" <alexander.shishkin@linux.intel.com>, jolsa <jolsa@kernel.org>, 
	irogers <irogers@google.com>, "adrian.hunter" <adrian.hunter@intel.com>, 
	"james.clark" <james.clark@linaro.org>, will <will@kernel.org>, tglx <tglx@kernel.org>, 
	corbet <corbet@lwn.net>, rdunlap <rdunlap@infradead.org>, shuah <shuah@kernel.org>, 
	yuanzhu@bytedance.com, "yang.susheng" <yang.susheng@zte.com.cn>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-perf-users <linux-perf-users@vger.kernel.org>, linux-doc <linux-doc@vger.kernel.org>, 
	linux-kselftest <linux-kselftest@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

> Not sure if it was already suggested but I would fold that in the commit
> adding SSE itself.

Agreed. I've folded this into patch 2 for v14, so the SSE entry uses
NMI-safe irqflags tracking from the start.

Thanks,
Zhanpeng
