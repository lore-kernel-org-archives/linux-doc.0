Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386366;
	b=TVWeEAqP4JwnrtAUZZGcM2G1tcQpoGDsk20RWxoMQMz7JqulPxQmtbTbpx9YimLV8pEH
	 PeHMxej74EnwfmtpI1glRohYpitafPTVE7eKfeBLsq/hekUFwx1XI0eHSmDlgVA8eVnav
	 +vaAuKlWbg/caR89ltuC1f+03O5Ttcw/FOqqCbTXLxZhhTLmiq8lk1POcyuVDbQF8Cd8e
	 c43kqDWLlQ9dO9JGhXyi5NwvOmodO2lOsQiHUmyAsfVQPa6dY9KsA5pZL8EJckXTsg4oO
	 y8wv8TLyLYvwdyzprT5BxSmMSaxV6iTJAv0sC0PNx0YpGMyEFaAf10A8Ax6JQ+UZa1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
	b=KPfAdA2+R8GUMM+Nw0lBBh8CykSG5Fu0hQAk0L980gY2b3t/iy1H3A7BhTOFWMKrdN2a
	 mLzYhpCyWbd8kXBGnbreC9yJcISSW3tc3tjqbF2dzWvDMeFqGRw21olZFj5bDPWEE05tt
	 hOaFXBS5dh/c0RRJEjqTLeDPUvSZkWYtSfTfWZhjk3X1qsrrl3hfZyx+NVyKN657f4EAb
	 Z3xrsaURWoCIvzGK+Zx7oVlRk1ax0JpZsh2pJ7BhigMlNXW84r0brQOFxjfreH8LTRtWC
	 F3BvJBEoAPPa3INaAGJmSdNQXVCa7mZl9EpVxpC5jsvBbhrglTi8ivLuWablw0FE6Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DE2606A338
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 12:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DE2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f8b7b943so345197a34.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 04:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796386365; cv=none;
        d=google.com; s=arc-20260327;
        b=id14/US6DxMgZbX3btAFmOIyoOfanQgfUxoDDvzG8XkKo10SiMUc5M36pTFGuldLKp
         thFMjbtwjMNxFtUz+7IvCrg0dMC8HeAxC1hpzgN41dkE6KhhVR+7j3sLDrFFH3HyTlFR
         2Ykn0DpJoCbx78EbFbifKPwC+67oh33VxNJQ9DArXgZjG9j6D1iARviFM5PKZqHknGTQ
         uwZPS16dqZdDl/bvVYMdjYslgzzHGBg20QYCZScU3kVZEn6oTst2w02naOMwnt8bK3Ak
         RHmT1vxayX04AqVBhipjfDGZx4PS3Qt9X2n/ZFXBnjZXGytTnxOrXgVitvBsU4uxwn1L
         TILQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        fh=tjCkfmLpZwj4xhH/aaRdAF1HhvHmC4QWLA2pC87cEks=;
        b=sKIMgVprmicsYFELe8S6NP+AEC6wbbasHOGg5XQiWVI93vIugvFl3isgZXRwh6mQa1
         6vGQQ87waM8zqzQIea0VjQCqVAdPkmuc8g43hovDa5zgI1St0K0eHculnt8w0VqWz3Gc
         qaM8e4GRJcmwNXjTznof0LYnLGSE4bdWCiLylxxaOqdIlF1c5QE4qnEr3xuKmYrkTH6L
         ZKaJKc2IgZj57M0LcBvEEKt5X7Hx13aJ+zIOKgImH/95fHMZPtCUUkbrorEaD/azb4Hg
         6OX1tnNhIHIzpnlATL+S5HqNTCrfSg/n5f30d6TAsHmCg6Cad1OAgTO2OUXK9P1K6hMC
         92VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796386365; x=1796991165; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=f3egL7HX7D7Y/bxXi3rAaZPdfUzvE8rzrO8opwWTQOVQzuX4O0dGMaWPWtMjWEDol7
         LzSI8iPB4nnXLyXCL1gXR5FvYgfTxDjWdjeKz26GeLPDyFy9R9YUB0M3YWRxaTFyInt+
         w7mFxR+9uSowtqzuamP4cWZrL/wyPGgRRO3cQ41UfOfY04rRORgmWIBqjWKa7wqtX22A
         Zd1vOtvMe525+Tr3fIidd1tgsmIFymlt3d6lVe9jkoSU6rq+hroyc2VGy8rWhFeFzpMb
         VVy0LRHX0rXEExHn1YOhManzGSxzK01+WmnbIzPlXJmQepZKavYxv7QO7gSC0lMUz5h7
         TLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386365; x=1796991165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=xMT6JZFk5S9NE92xf5fzWqfItPCaCkxqA7HogP3injye8tI2ONOubKBeYBp9PixPUv
         l8/Nm4fm8VfhYAfbCVWvWKs594P7PrbySFQ+SbWqc4DChf2Ko3mGu0uMKJt4hAnRSsr6
         VMM+U1dmApqdtRCbTb5Cemno0DeSyRM9EyNnS5RwL3MWLJYr+YMJMipZB8joT2bem8d/
         fF73nvS+KO59uuPszh323H+M+urZnAw2OlMncd041EmwxUaUl2rD+dME+zEWevXo7pRO
         qVMFdtlX/YnKj83SbgeQomcsgpNXAN4QpZy2Fl+xEUZsF+JrkBH0SOCqpT4rTPQ5Ouaa
         BPlA==
X-Forwarded-Encrypted: i=1; AL+hErGrex+VqIbC4taFgepk6i9HqDK7ivqc4B9qLK0e+wlCuwYYuK97fF2rSeqTf8Li0UrEYNQwFp0UZhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KqJMbdClEwG3U+ZAoJXamgH8o7YOp/l/wUA7sP4VTtK5AM4EI
	DC4zQ+Dse3AnJTPeu5v6CoSN4BYoQN/LNcw1+z/aushtHI4CUyzTLsVSWm1N4G3Zdqh8VzmTuoD
	0YdFPDgQgmIEpBnoa0W/lIK2dve9ddT0=
X-Gm-Gg: AZFdTZdSUQoElaTpGmRQs02rIZWkiKdJZzpzq248VR/QlNV+FVSRo0eC56bbMAJvPL7
	IbduEDNw/TRTvi8ugUYZm/ZMOGFgi3VAgefCDKoPmLnsqPpoTFXtUZjFIWDU4Uy2iyXnzaNYDdl
	OL9RzTd9mYGAhRhVfjmBZ4rMyPEWIR/paYAxFwHB+PWSXAiGG1MtlxH27RlPT0Xni+TlJbIsNj6
	/1/ETBJ2BnM5tBxAKLJc25DWQf5UNwtoM47Maxat6q3cdnx3y6T28gxlX/VN5nfirROMP1mUvwQ
	ojpnE+GN0imWdvKiy0RYR8TiiSAuVl4qGEUOptYzBfKmju+L4GdJ/sA77edxxKXAgb4XPmekdmH
	OfsHihGS0XW88Nl6ph4fqp4MNyXRIvoZboTQiNnexW/+1fulJTMoErYxdMOKx0/YQTjv7/g0A++
	zK8XCX//OBM7zeBTf0EXG4UKAbzXJep2jh7gbqsM+MkQ4FHahpewTc
X-Received: by 2002:a05:6820:617:b0:71b:44d:4fc6 with SMTP id
 006d021491bc7-71bf206faa9mr1511820eaf.14.1796386365297; Fri, 04 Dec 2026
 04:12:45 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120153939.81178-1-dennylin0707@gmail.com>
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 04:12:34 -0800
X-Gm-Features: Aa3M54oaoVrSbR41ilh7iNRHX25SJpk1IMk9bouVPI4X0pZIST_AtcEl1c2rs8k
Message-ID: <CAGEkeHdbSPH1aUPKgMUVjZc1t5_NkyQjysW5XSnJJ0BKkhBkdA@mail.gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
To: axboe@kernel.dk
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, josef@toxicpanda.com, 
	bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 7:39 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.

Jens, gentle ping. This has Bart's Reviewed-by, and it still applies
cleanly to block for-next. Could this be picked up?

Thanks,
Hungyu
