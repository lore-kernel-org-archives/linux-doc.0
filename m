Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151594;
	b=17u+qxO5ZLjEDgwpFVJvsfi+mAD9jkKm8Tm75pSy4sWUiTRvPQGQd5PzdD3NIioC/STT
	 WM+GF3oyhZtK6+RjfWAgYFFuaZCEWeDew9d+jG96GfqOIS9sQLDIfHSbQwlR6zHOCZuO+
	 cFqs6PHcr0OQgd81vL9PsCIb4HNjJDDkrvdJi0axzS2JeX6z+Xi2ULmHF9xsfYfqTzrNi
	 967wO7KGu6FZ+JeDQ9+fPOjo2WGkeOG1q+Ugle8PFdDD+D7fxdRNfh3xCwAfUKQ2ZG3+j
	 5/X9E/Sf9y/k4NGiIaPwTzuEx3poNNWGmIrcMa0jP+Atteh3l7HoSTpmtJ9adEwSGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151594;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1r0UJQ5u2C06O4c50dh18IR1f8rOhxaxKTndqsl2TsU=;
	b=0lCaNfbDtaa8Y+oKYnMPimf9P/wDe24Cgb6puCBMRS0EHm03jE/Itw9sBlcwSzalc4iP
	 2tNXvCU4j6AOvjJQ+GkgbycgpIxYEyYMWwobtlh8JWlpwlw6wHD15LfBZC9w0IOxQqyOo
	 igdLi3sJX+cootfFoqTKOwSdjPMzd9gzE32svEmEKDmhI0IYXDYxbJ7dAD29hEmyPQPVQ
	 OyCojoIxrnJVLUx/cHKeaKHSbe9KqHTVcLdeT0kKJbGSZjGGdavcan1VaKqs//d0ki0H7
	 2u/UTHzX/lFXwkxAvL17nSGBW4rCE6iXcotXEVzv1ajVpqciu7jKRyEzfiis1s/6fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa2BLAmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95E1606A322
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 18:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xa2BLAmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852411F00924
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 18:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151594;
	bh=1r0UJQ5u2C06O4c50dh18IR1f8rOhxaxKTndqsl2TsU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Xa2BLAmPyubE1LZtgUgNLMCE6Ls3WrOANtTBVzUGmDsDlXu1CUcOz/9rfIcwdJUFx
	 pRMNEhv45lpfZhEKxn+Lq3jfJAS005BANQFEZ9E0wg+zjQ5fcOEeD0i8LXGpq/Qd1h
	 YQaCCgo/1PLxESiebRKbrwybSQvYbJ7V/ElLNmFGnSmM4+DmARpU9yMy2qzEHidNLf
	 oCZHn3Ls7r6gWLvbn7ncnIoSRuU6RYX9MHBu9ex10Vy8q7D5yG3AeDqqARD7Dd3NS0
	 sFYSk+ERR7F/Z1unhwSf1oKCln64AiIn6dxK0jS5c+rtO+6IZRc+w3FhDE3tXgTq2w
	 3cKvMjezacIiw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1705694e87.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 10:59:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHD5wYveG/+AETqUBA6tPrICvCSin/tEh5rVwQvqBLg5VyG275i2guuhFVYaKOKN56p2jd/HLrvHEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BUVCNOYHURQxiMW5QQIGVIWXNfo62ccKw5XxjQICxzeMeP8WM
	1dBjhBbJmBbjLhRP9/vxoY/5V2i9RPShAwJc7r4f0OFuDUKGBihnWlA6Vr17fRKmZ5wA18hDmV1
	KSbDmH79RKz7kWI3vQHPMTdo2WfhzgX0=
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11488650e87.11.1796151593233; Tue, 01 Dec 2026
 10:59:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:59:40 +0100
X-Gmail-Original-Message-ID: <CAD++jL=8bk0CxDUCuvSsKbnKJMuGiaCTYmixGcOY9e9rkH+W0w@mail.gmail.com>
X-Gm-Features: Aa3M54oYT3Q6Qpze_Nnk4I8nFmDBUtQYbLGnDyJys9B5GAQ6Y8Xh2FqjKzyNnA8
Message-ID: <CAD++jL=8bk0CxDUCuvSsKbnKJMuGiaCTYmixGcOY9e9rkH+W0w@mail.gmail.com>
Subject: Re: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
To: Eli Gavril <eli.gavril@gmail.com>
Cc: Dipen Patel <dipenp@nvidia.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Kent Gibson <warthog618@gmail.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	timestamp@lists.linux.dev, linux-gpio@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:24=E2=80=AFPM Eli Gavril <eli.gavril@gmail.com> w=
rote:

> HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
> only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
> be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
> out-of-tree nvpps driver [1], which reads the GTE through HTE but
> reports through its own character device rather than the GPIO API. This
> series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.
>
> Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
> patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
> user space requests HTE and REALTIME together, which is rejected today.
> If a separate flag is preferred over combining the two, I can change it.
>
> Tested on a Jetson Orin NX with a 1 Hz PPS for one hour, on 6.18 with
> this series and eba302268a01 ("timekeeping: Provide
> ktime_get_snapshot_id()"): no pulse was missed, and consecutive
> intervals differed by at most one 32 ns GTE tick in 91% of cases and by
> at most 96 ns overall. HTE alone, REALTIME alone and no clock flag
> behave as before, both there and with gpio-sim in QEMU.
>
> The series was developed with an LLM coding assistant (Claude Code,
> model Claude Opus 5.5), which drafted the code and messages; I reviewed
> and tested all of it.
>
> [1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_=
GA/drivers/nvpps
>
> Eli Gavril (3):
>   hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
>   hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
>   gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

This stuff looks good to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
