Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501642;
	b=P4Iz2TFt5yQaXe5/YRHteYVDQMkz6tqNPHFgDQY+ivbqYAuX4Sqlr1G0Dv1D5s1HRnAA
	 zpaBRp97ZuYnzXwhXResjofjLiYPRsiY57rzbF+X76+yMmAQ3gefui8ZVB0YP3z/dNnAD
	 TwWU3P3/yr7fPEGidqDjPWP0W8RRXgc0g7Vuxb1GGMjo4BQdxIEYBLeZxhkFVYrPWJvBQ
	 SE5f4PAWXahTN9bV1GIthHVZxXlVNxmIshKMtiS0s23aemGLIv+0/QzXjCZpbojJQW5WD
	 YIXEAPyPwUJ8remMRLJzkjgyD3ZDe7O46cspHMc75YlS8/an7rmBrgogod+k3VqxbLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
	b=beNCODzu5Mw2ywhdvrPs/c5d2bSXGBOXIZfuZll/b1qEhaLEdymipRmOnHfWr8+DHz+E
	 HrleDNJso8BsbN9pA6X5namP8jzc2s9+PAW/n9WXxEDNYj7b68DYVTlN6XY44mQUt/XDL
	 RDWSoJH9sxOToKYQdc2pIqDMu6XAd74/uIHXjtgbMXMFmXBEJh2Pq0f4Upqn3Ya4ENmpU
	 U7FtTvRC4kup3mgYjN9sggNPkA75up/CtqKKfBl2KfEGXv4RlBbcOz9xFqoq5w9UDnWve
	 SGOntXhqFw2sffGVR7eAsXe60aUlgWgDmvwCb/Ic6yv9UTPDaz8+HP5mDCIZyNr/ktg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCMHS4Jl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2E1606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 20:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCMHS4Jl
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644b28706so34456701cf.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 12:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501641; cv=none;
        d=google.com; s=arc-20260327;
        b=rcbg1p+wcbEi9pwoQEjipJQSdtb8Ncr2doeerOaUzKOz22fuw79DkurgaGqBBcsoNG
         u9UkReSB5Ogtx2z0kiVsCNDewq77Gks49K6LCWGXuLWgfd0D8fJ1VJyRn9I3OfdNWeLN
         Jt2nLnLxbfN5ubeFc/KyLKZv8eHTpGTiC1/FYspWY8waKGHoshXa+ZOuTTcI6or6fLKt
         oSW6SPu/tQPDtNSu/4XmmYkG7Jstqm0WfUPhSXOtXoeV3Ql1KnrL8v7NLb95cYR7qHyJ
         B+D5AeLN8Y1mpgyCT81toBteEvA6hXuumlfdkTQu4UBj50PYLvRIlcPxPVBILSY/oDEu
         2OWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        fh=9eP9ehde64r6O5f6pv8wXHJxqHcSjnIF67mijABlaas=;
        b=bm7tZXqHDIrHGAd/PCNn3srt9A5piUhSJ+pingwWrqjxqfEnTE0FPWlek6mrdMZJa5
         ikARm8IEL3Brr+H5RIc8imzhbJL5SLl2O5WWhG4AdcWZ0xOi/pFHbzs/jRKILFHFeyaK
         DF6/3FecUkWx+wbIctMIlcukAPfSOSpbp1Yfp7yzw4TG5qlwX4GDpuLQB8Bf8tVnopOr
         r+IG6hDxPz/a61zjjpAADWXLzcSI1saw1rzG1qUqBaW3Kd3uhZGxap5VwOGi726A6EJK
         E9t8SMJh7GH+lkmNsy3M9y7FsQQldgP6HqoLoIuCamsKuYAa+I7kaGAfbusE7RIhf8QY
         LPVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501641; x=1797106441; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        b=cCMHS4Jl1RZzcX4/3W2WAn5G4CTibxz/cltql6z9zCd0adbIYDt38oHs0tvJ3beRvD
         C0V4+oe6n/JsI2pwvthoDi/9m4BwqXIuduWo6Z+os5vuz0WkcTOILQCLOjqxnvlgxTf5
         Pi6l96UU4kKzQ/ta7OxyLjMh7h3ZIt2RXFDdTYih0uFhjA5dbVAY/I8a0copnCV8g2oL
         vu7mAXPH/Kez3P2ahSgMsrsedacLzG9xhtIwIZ8qH0DPvZswcoZaInCxP2j3m0xcfobC
         hfuesuWMf4Hu/hDVeccahRv6ZbDm8NaQoZm0FKHqMS+Kmt3dk9vsfEL4Ibc8ue4zc3QW
         ET/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501641; x=1797106441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        b=1yPflcfTzqoIR3HV5CXLYg5zsYLwHGf7EnANmqAp+OvgVqH8+OW9tGt40qHebRlEGO
         m0VsyPh7cSyxB2+AClVxZhX98/Mp5+ywmsqQNROJpuSX2sdSe/7RUgwyRHTRL5ZOQEJ3
         +MzJ6eWwEaUX7FE1/mEObQRuaE9OtcrZ4vMHYcJ5Tjvn7S/DPG3Uq3tOPG7PhSCtO4SN
         yqLxD1EVtKwk3XwVnttyY5qMew9k1GKZ6P0Khi5b2dLZvKMJgG03wloTDqmu/D1kxYNO
         opVzZpMQnOgAGNhjYwRN8HPBG6kgPi8NWZfAanB96wAzqWUVlQusiSLMKPF/lHlnUV3Y
         f3Lg==
X-Forwarded-Encrypted: i=1; AL+hErEYIDZ5jTQCfxjyV+jC/5EGQ55sMlxr00dtj2JEMaJbeDAYYLQgvhXYlcL/jsmqeam6UKG3tdITx14=@vger.kernel.org
X-Gm-Message-State: APuU4Z/37J4f+MT8lpgWqcgFyBYMVLZHqFc7lxveD9dxFqImO7vEt4ZM
	xPHhLjvkPcxMf0Yff1TL+DGj8Kh3JBaVmAuxu62c/JIj8AEoIuPBjZ5kEYKnsRqFpAHPOT/em5P
	mTHnVqQDMJKItITzImmmjW0wdFCe8+QA=
X-Gm-Gg: AZFdTZe3HNRNdyY6b20wsi0eScrX318R1Kqv7zqwnWrJac6n2bWgnlBifyTQXHYcTGR
	c1vnKFMraTFvhOaOIlggUp+2gUrVYEISs7R7IdayJUGmwieF48UFDxUtLv/lK3EO6KjDBl6jQOd
	8GeyIUSRb9MnwRc9rz+qwVxqkGOHq7EWTwVj9fYNVYN0kl1zcgR531193FCFpoCWA4iB2KVNTdn
	oq615H4bUOPvcPa+Mpmro92oyQlwXka+UYWa3aHAozvi8uoFnXgnjahdBoDUKKP42P0JXMonvww
	em6tgN6QyDWJglkK6uUxaZfuTcvYBy8ZZTcp6pb63iFr9PgmQ4tkwTU1rNibo83Xj+qzHL1x2xq
	YdCYFXeB8lSUVvgmZptWgUiLR48qrU/RXabxydZFNUfUdTaHAzL5x+UARPRqPobJ7kSoCcC6ydq
	DfryQpTcVESwdkfDQZi/FGrpL6Wr7YumBo9npHCVp0zcF/Iq5EK+9/DziCs+X7Sd07ts762ZyIZ
	43kLYMg7c1p6buJg+CkhWCO8TVu8iEzE5Ud6GIsa3x+GQi3TdLgRA==
X-Received: by 2002:a05:622a:5e1b:b0:55d:33e2:a351 with SMTP id
 d75a77b69052e-55e3895723dmr89799501cf.15.1796501641340; Sat, 05 Dec 2026
 12:14:01 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204010943.65069-1-efraimvander64@gmail.com>
In-Reply-To: <20261204010943.65069-1-efraimvander64@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 17:13:50 -0300
X-Gm-Features: Aa3M54pZCDx1_xJENsQkrPB1nmjbcv8a4NvNdQ2tT_je2tYDA5Yx5RZB55VBZRs
Message-ID: <CAMAsx6e807GQp1S0rUp2wBVbeKWmAWDqRAeREWRoDKcMboRwUA@mail.gmail.com>
Subject: Re: [PATCH v2] docs: pt_BR: Translate admin-guide/cpu-load.rst
To: efraimvander64@gmail.com
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026 at 01:09:42AM +0000, Efraim E. Vander wrote:
> @@ -26,6 +26,7 @@ etc.
>
> README
> devices
> + cpu-load
> features

Wrong section. In the English index cpu-load is under "Core-kernel
subsystems", between cpu-isolation and mm/index. The translation guide
asks for the same position as in the English index.rst.

Please move it to "Subsistemas centrais do kernel": add a toctree there
with cpu-load, before the Todolist.

> @@ -109,7 +110,6 @@ Todolist:
> * cgroup-v2
> * cgroup-v1/index
> * cpu-isolation
> -* cpu-load

This part is fine.

The rest looks good: applies to docs-next, checkpatch and htmldocs are
clean. Please send a v3 with the index fixed.

Thanks,
Daniel
