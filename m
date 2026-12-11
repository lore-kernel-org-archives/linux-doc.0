Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016311;
	b=Bmzl+RqM9U/n9NUCpI+MGCS0gIb59tjwZwXO65co1u8zglc0toH21iqJr3wZFMc3jRY1
	 ILZaRSb0n4YroSLomDAaETYqKXV1OX35sKq77zulj4QRhIhwGCVj+mZhIozhDrFglbVPL
	 LzCCemZh7rKTyJWaWHwv1ZRmKVxvk8D6OClcbRvHsyI0MGPdQKX5zFpGCUR/y5UJ8SL3k
	 tc5AKIS+JTuh72UUnPsiaDnVfC2Yk+KHe2TfAzkgNbLpHWY2NKDaIUKhRi0ose2uiZj3s
	 OTPp00Qnn9PpGybsUOVZqDB+WRIKW4NdbIvEZO/O9ibfONpKx6OECrWIjDCJi4dwFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
	b=lrzgxo7bujBuV/MAACUJQX/IIOzkFU4fH7jO3jryjCf6uPqtsJjK9Fs/vtUWUpLsh3Oe
	 V6ZJt7v21mA2/PxqiJWI4WYRPmYzB1dnflSkaZa8BvniFTyTCYpTbNU4KArhzO5FQ71+N
	 9KtCm+y9upL0K8A3yDjymMcJ5D5VEqqzcMRaF0u4//o+LrsMkoSAhlYU988WAl1oZuHBi
	 d/iukhC48irEQ9jzpRC9fk/wg2aO6Y/Rn9geA/TgND/K2DeCAErp5MbbuFfVm6yOhQZQv
	 tRSjnBh23RXO3tzZnATFLPpCNORi/ZSTm3a+xSTjzl9swnk6hYEdCW4vxCoD/3n3Cwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k9cRQFIp;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD654606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD654606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k9cRQFIp
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b335eeb340so12963767b3.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797016310; x=1797621110; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=k9cRQFIpL/GhHawEO7GQh76ZGcappUBBo3Xf4LCS4DB5vSDX3UnIOEj6RnJOczEHNC
         Kf4zqOyvkdbx1Zv01EgtH7ZG0hAaPDQAfCPZ03yGduvIk32NNAwiCDIRWDdgIAu0hx0O
         NZgOd5o6lPEbw8qF3E3bAShxxXKZPJiSF8o/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016310; x=1797621110;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=Ztxt+mNrbsg0bTkr/Do7uOMR2EP622I16Cj3hwUk4bjO5McY+MwyH5En7SrlFZ2Y4s
         uKwW3UtCFuCePcexSOVQshjQy4kTgNEvBD1BmnKfs0PnkLnq2ZtDjUcfevLtc19b76TE
         S71h+llKfpWpSEeMUqARc/jwl+2U8xa++g4G2RjvMG9SAXMC9/bd4WAuvPIgbPY87Q9X
         lkACfmygqgQMcQHH3AQoYlBlVdjn00eH5VZipcmqyXEdkbADMgumfZLSu10ZQcN/Qf4U
         PzmiByrZyvhLXrmas6Qrt3BtNK1fBe10et3Kg9WuxHa4Y+VlKKz94D7x5QtJcthgc4eE
         hoFw==
X-Forwarded-Encrypted: i=1; AL+hErGS1nnJynO1UMaqyx0vYPDN0sodZB903pIuEB8HsPrTmOC4u/gbzlnWEXyXo1wbmEXY8ifxKcscMRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBE7CjdNlCjZ+35vT6UbAE5ScaZBSHbepbZDU0/wnQtiJyb0am
	VfNIfoy5jEyv9hb8PgpClYuxnctzaH/MaijA6DI4biUxGu9lN1ST5lpyRBmqs8EzQqQ=
X-Gm-Gg: AZFdTZcq7zRh0BJiEvRj9jt5KvSQnKgZTUg0OXOkxbblx5SwN+xjTG88piZQI5z9efF
	hL1+m2U7hvn3bUBMUxw39EPskoCgpIl9zp6qLKTpgiAJsRcfhikNqfX8iMbu/5BLtzdQB0ki/5+
	7c0Y/FQyBaNSutmefIP4BNN83/wwZiJdzkcLKqgHJZNKm41gAwy2HpALHTWaMXi44rdfAON+1gQ
	rO+O7/BS+/Nd35zRHyS73upn17uVp23v9ZD5/y1jyr0lge9FGfA8D8nwiQ6sLbfR4RPulzY5ZSL
	NqtEaJcKA1GKVR3vB75NoKkfxSBV0qtd+RIuHwlsAjPPeIfg5ERVMOEBx7fhB+sFqLUx/Bdc+Mn
	qmWDfkpXHiSIIqsDn11wRBXYX5dShYJbEjmW6i/ImLiTy9zyIsdN/17pE1MbM/1ge9O2/WK5ziK
	if1qEkVzuuAXks8m7o6zUYYC1g9qTZOrug43spL/XHyNhH+YIABg4NkX38hspas6GPcyFoSUw5o
	MeJFXqGoyAB8/uur8JeLnz3MGbX9jVwsP1qkHunyBt0e6pY8Bs6UGNOJ+vA5RhbdJXOXKfhwW5j
	jgE0gDdbbAYqW07dKF2ideIOF51mxf+lYGKYLR0Y4pArZrRiYIJ4cfg2D0qAJXp1I1sEpFREQd0
	I4oqFHTz6IFKbdYLHFrSq/Z+4000Z2T+9uUoTGYto6pauvJBN6Sn+NFF22zjxpssVenB+otMOBe
	NNsWBnA+qMaKCN0HVxTNDUlE/FFJTeENtYMSUEHFi4zM3j888+R1PZ4LKhzHtnMItF9c5shOhoi
	Eoge9ZVGFteL/LPhEs=
X-Received: by 2002:a05:690c:a188:b0:8b5:a078:1ce8 with SMTP id 00721157ae682-8b75ead7826mr13433267b3.64.1797016309788;
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm14185307b3.44.2026.12.11.11.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:47 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Message-ID: <axxK87BxpolmhEgv@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mukesh,

Mukesh Pilaniya writes:
>I hadn't checked your other patch at the time. Feel free to use
>Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

Thanks for the review!

We may also want to hold to see what people think about my other patch [0].
It makes for_each_free_mem_range() only walk memory that memblock itself
can allocate, so it fixes this for everything that uses the walk rather
than only for memtest, and then memtest.c doesn't need to know about KHO at
all.

If we go that way then this patch isn't needed, so I think it should wait
until Mike has said which way to go.

The two do behave differently for users, but not in a way that matters too
much: with this patch memtest= is skipped on a KHO boot and with the other
it still runs, but it only tests the KHO bootmem.

Thanks!

Chris

[0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name
