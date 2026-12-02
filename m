Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182176;
	b=YU4kpSYsRRd1BufXodcQIcc5gju4iMfoG+Uwq2QVYQkhILfKVYvTfn2PEnmogj34dob0
	 /gwKlKxV9GbfRVDe5KUmUNHevJkcH3HRQvpnHp5Zo+TnXpGatuB3zLMA0FuV6ySpgj+0Y
	 wTPTzWN4iSGl1UpB9dUy88xfK99TCQdCUJ30rhzPiVn9lAD9aGm7U+lOld+ZHpzUl7OhJ
	 cKH7BbYAySdIJovppt96sOdP4FjpxmOFlGJQxcM/iU+CZQ0PBp9KE/eeB6ePxPFV6Ilfd
	 DihDdt1jo9JW8IklS5/hlMTk4ZIUpkCYNYEX1BscyZbIzjaq/W2I9lQDBM3WApkTPNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:X-Original-From:From:In-Reply-To:References:User-Agent:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
	b=IxNT/yUUVwXqzQ3wJc4MQMdU0LgkZ/pR91IsXt0lB0Ld+vQxPvfHqk91OzRo4gajdNuY
	 ihPA9xlLz5R1wiTrwLA01NzjMBq3Spz/dx7OeZFQ68OSK5QcExSV6bvc0RIOlfuP6MtXr
	 ZRwRkXjKqUHThOy9VyJFtXMcZP2NcqGsy6vcxuBW3x4AjG07rZNltO9vtrTyerXdXsfUc
	 2+YS9IHNQipbdo3mE4UcPg7qZt9wrnVrSPQfKfjjXuaDoeIJBrhJaqhhwZh1lkg5/DXIT
	 WJ8Xww3UpqTTp4Xoe0YTjOs3ZcNlJ+53aIk4k9m4oywnwto/Oj6BSv25CfZDNlJp8kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29917606A32A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 03:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29917606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e2fcc300so113149657b3.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 19:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182175; cv=none;
        d=google.com; s=arc-20260327;
        b=oL6U8hN/9pRea5jOXnPvljBA5PFuSDkmPyiflZq5n+MonLnrybClefhr1pIJJ/fDj8
         fnaVdYB7YP2fZhnnBJUvNwgfCY3PK1xSWLrlLxQvS0lmTST7VtGULfH/2kswyF1NpETP
         DQW/bAJ/sJDTEeJV0b5nAKKbZW/C4VFrarDSFOdoplMUvWNUJH/kTr2n4yHALnFQP8wV
         ULpTscm6dlgVN88ri6dHyRdKRt0ARvfUlxOXLl8KaBXz9V0JUiK00uDeQL1uaPyEvlnE
         /6ZhwAHNw2h99ViE+7Wwau/qiqIsyxauw0OsTQB9hCHnV5JNz2B0Tj1kriaf6b7s7ryM
         j3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :references:in-reply-to:from:mime-version:dkim-signature;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        fh=axzd6n7We5Tpgk/KJOqCGr3LrJVyTc1zN2S1PLH5jls=;
        b=J0uUT+yOqyxhZFu/UsJVOsJDo1WWAPvVqQtC1lSiNoMqQOhej7lIfVxYiWEzwoA/28
         vq4eb/FDuIbtzMStMz46mV0QMcncVCTCnhzgu57XHvjr8OtNmP3Zq+//9j/8H2vz/oFd
         rxQ3FpoZ579LwxMCUDWDub0Sxse9YYfB0DRQLFXB9BzS0MycjLG44aCCAoPrUNPr6zaF
         F+lAORnTlS7X6+BcNpBOciGg1ELdfcsm6czJuaGTQ5eKsTu1LRjlGctqs0nHyaTISesk
         rEo0B40CFybT1XBKw/zSuRpRLAM0o2AlJLQiY8U1397hnxxsp8g4n5R7TG7SdavCF4y0
         +T0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182175; x=1796786975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=MvTa9N2CQchTSgBqfae3SksusOVcrbAlQkxBgDG7nzALvlc/DHWD4opnE6KX4AF+cj
         mxf76oDUjnHccKmEI479ErDPzHKtMduW2KGPS+oliJLz5r4ySw4ZqA/RLP1+28mPFks3
         TkWFWlZuu1BucQN7GzrFvf2Hy03d2pngw8kpBQuSyrEjeOMbT1/wxF+VpWahurmp1CTC
         sqYr6ZjlDtxOqubSUwRJMeUegfxI1xHswx75opjzT8+qTQvjV2JM2fEgRoYDVj0jfCxw
         Sn7I3XEjzrljgsnJHvn7veBYqhaqzq1nx4LFwTCFAJ27ee10oddoC7Moel5b+VP5uPsM
         jK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182175; x=1796786975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=058uEDb1/K+NXaVMmeU/ny4qCx/Xj6VxP2OIWztWzC5y4Krs3AnHl5QJUK2BgfsK0z
         QsM5Sk2VVybJqojXkZ2Et0wA502mte1JKt3AdwWuPvdOFymw+c+wF5A0QQrSXIXiK/nz
         MaRpxAo/GgZPSqpnkys5tPSmF0tiAdbO8k7/nc1f04a2JuzXRjjlaACUkAFCvWNzhoay
         BWD0UshlirL7MXNAieqaOjw83UQesLqPckQWQEjIXZIESdtgrpM9ZBeyvRAxQJsVQcZ7
         kBHd85LbVREBKJQooshfpRK3w9Smab+LLBjittlzIwbzaZ56dJ5UXo+Yd4/IwxPbZHn1
         YPUQ==
X-Forwarded-Encrypted: i=1; AL+hErH4FozVAfbQHj1+ylqh9vkPd92beNIBmLE8RXzEddx3bx5JRwNUDpi4W/o/oqHTYKJwBKbvI/Bh5+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z917NH2rRd3TAblXrXtMwfRb/xMsWxDo/jzgEDOgSyIWCV2JHUL
	Q314MIp8wTrkxo+rOMwEMwlz9uyuRG8mlHQ6WqGUS2gGXKqekb6FPpSxciPWRAPPzuAhlC7tLlL
	4DBrdQ3KmCYINi5jHHWigsbATBVPRBxfH5XBPMtidAQ==
X-Gm-Gg: AZFdTZdssk6ERLgNwlChwtkjspQ4f4WMWsuq/tcaM42UIvNXTBY6ArZvJsZUs5DCJt5
	vSh/P8aCgl1GLmKd6GjvudU8s+5g+NSrY5t/BwDs7FTPYMxL5lR3gmt+3MzVznI8AZeOgsDBzZX
	lfZ6LqG+LOaEFRTIBXRFpRs4HbhEgQnrrfIj/Yjdn6oM7pB0u1s1ZFDXHyMQ8kRJ07OihuAxMuh
	4JVb9f80ynwCN6yGtwiz+OZebnzgcE/yX5s3TMLDt+kMWkZTPZ4roBIJG0OZK2MIgzaJ2o5fHru
	uVfK8hdBSVxrIoB4sedE1vKYXvu9OHsccsxdwEIV6EafbgHy5qzzauqWiMEeWSjnkczydMMggof
	wbpUyhDO+4WXZRknLXuV4XuZZO8vWsRQcLLuG7A==
X-Received: by 2002:a05:690c:3505:b0:8b4:d8f1:cc92 with SMTP id
 00721157ae682-8b5204bb88bmr140281087b3.60.1796182175115; Tue, 01 Dec 2026
 19:29:35 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:29:34 -0600
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-16-zhangzhanpeng.jasper@bytedance.com> <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 21:29:34 -0600
X-Gm-Features: Aa3M54pYsggjxD4MnuK4XStoCyy70WYD52t0R12pUj2u0KmvwpQsbkCzTw6h-bQ
Message-ID: <CACnXVnc=j1CNvEcsq_1nrMyV+L-mfvg-AEh7=UHrS+wKRXnNVQ@mail.gmail.com>
Subject: Re: [PATCH v13 03/11] riscv: sse: mask events during shutdown and kexec
To: Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	pjw@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, 
	will@kernel.org, tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, 
	shuah@kernel.org, yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	himanshu.chauhan@oss.qualcomm.com, alex@ghiti.fr, anup.patel@oss.qualcomm.com, 
	conor@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 11/19/26 9:44 PM, Clement Leger wrote:

>
> Can you please factor that out in a single function ? both functions are
> doing the exact same thing.
>
Thanks. In v14, machine_halt() and machine_power_off() both call
riscv_shutdown(), which masks SSE before powering off.

Thanks,
Zhanpeng
