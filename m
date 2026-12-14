Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212299;
	b=qw2Ri8m8NhHuhsxIZ+JnmpKPBTfiUVGOnEkG4nu48ETr2LN3XpQDPJWNwBTKhnBxz/jc
	 vNScoPTi+I5xS9XoC6ac3KIvzMnL01tZrMLKL9A3l0jNJHbGw6rcTgC4NBqkmyQRHQYaC
	 mYe8IL78mu+EqDfGf5SXvOWuJAM9ZObP1Ky8cX54QUUzT6QN9HuoYCGkj/RWwcFaSwwis
	 zCsAhxM3ksxoUtiP6O9X09YeiZIY7rA7o/S5uYuxVZqPWtajmXVdgLD9+scf7ircMeBZV
	 J8HtwHa67OD01Qz2ywgLu/tAhnTu8D09yGcVvTxguVq3oAIhE112gbLqgRulQMcFE5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
	b=nuPgZOOizJREGEFC9K+GjrDPpxhv9V90Z4gkSJRz6rSDhuB2iki6W3ddzxDWHswZAdEz
	 dJgNwdRqXkPWCOUIhwq3hxt0FMD6EHTE4pbqft7tSe0xtJUBI1qDdWTLBAVnDQrzwPQb7
	 oRN5gZXerlf4QkizWFKYIa7MlUWHpCuZjpCjIHFmSpqvSYaXKHQ9oE6HeAF56Uk0gXqgj
	 TqrVzL9QdW1IQIwnuix0znSj7B1Sr2GCZn+1v/yYbZpnuGcXDsJseeIJ81Zwh++XqQklh
	 y+AorSycRHHLKaYkNcgeKEdkPyvOcf8j+jPAFYFwPtJSllwfOH78or9HhTt3UMhY/UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF79606A329
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF79606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so236781cf.0
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 17:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797212298; cv=none;
        d=google.com; s=arc-20260327;
        b=fl3cpIQ67eFA0GrosFdyUyYGqc6S19+0lrr69ZmCXbF4uFuKo4bMU0w877IS1L1VHX
         vi8uTebeAwyggEVlqZJKmMqi0FqNCxNhT7ZhL0lkKsFzEqSvVGj5ULKUpXinR3vGNPNI
         JxWqgT5KHTI9cqGqUQ+LUcC9FOEPfmnmwQOWwSZTMAZ9faxTsAWvsBCezqL/Cubzlj8t
         7uEFT7cCvfmB6NvAEq+hBKdPNKoIbVCpktJ9DqmaPFaAQUqxjUDRjImVAjQfbFOLqBcf
         mLXkpMA04jl2YmbfM9PunecBdT/s33VOzr2jb7ftfzL/KslD7LjIrruXGswZ4Acyev55
         2Zhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        fh=Aw/8wLZbhDsubKBeEAxjslQcnhrLuzA9AAxVD4n63TE=;
        b=l5k4bevbAt8fdH9EvU+P9AeAzWoZonHsLbuj7AvqXB31ISV4yRdI7Z9JP29ZocjVKg
         r9fWV3wIROZuGvMInDBeIzi0YFeNOqS3rSC/bu/gid0nSbDWpomlCrj1vO0J7d56Eqzm
         ZVbF+neA4cvUuHV65acarV5VM4w1zwbLRCi/nFroxtwiaeTeG83MG9uE62Tewt8pIznb
         w/iYVKJhS3wIilP2xPuuUxgUVy5J3HR/X52FeCY7Let6hhSjee35qoGVg3m7edZ5+sAp
         ZPTtmatIISagWNJljTe0NvDYQUC5JSSCMJ6kvLO/stRkPlqQnziiiM4bThMt6mYuZDKw
         7alQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797212298; x=1797817098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=cUEW+j8zgvPiURkTKCIuzDqdmrTq3J9qRm89kVZkRcgxxX4/4OlXIItidDhZ7yLIeW
         DxQn0atbc1t0yRtXtMvr9FOZ4+QiNnM5Z0YsHUo0djUNfJhZyYEndhB3AJJvMMmAMLAO
         mZ1vUxVt1TXULMEzY05siYxeT5LsbXZHnclW1x9Qgbqv8XmoLubakERmIjvUs8kvgDbB
         FSnqStr5yJTsxt/qRXjiorTeiFS3ZnterclqClFuGWjHue6FOcNlmTGbeZdQqLKVUG3z
         uk1nYZgdTuVvwi2FkV0ewYrwKpGznt5ynLkei6Zt8w7bnOYa1dvhDPpOyspgiAiLrdFL
         Qftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212298; x=1797817098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=2WBbL2r6NTjVEPQ3HJvV96IptRF3+KxUlV+3L6i+fCHURQzN3rxLPHjW47tTJ7wpGV
         kJfekVJEFO42Ugx5fIEJwoC9DiNFc3JgUBZXAtxduf6tyoP6YkL5TkNaWER5Hzz9QEpA
         JvWPcOJVx4RefmaxA7MgvFp1IfcGKyucWML3ZESj9A3zEgBNTnM9vXKerneXmDmi/YDe
         8p3hPIwgSkKs8Egl/dWf0h4YFpxAfNOjDc8NPMe4PznSYeE9aLiolAnP41OXATC88zg0
         uTPEQAM5NcfrMxv0TR5J3Gt+pq+BYrphwXlSnH7TosJ9n7JVkOjdk/HCr/bNmSNGKeTH
         FZhA==
X-Forwarded-Encrypted: i=1; AL+hErGJ4vxHqefX4A8h2kAH7hsOTGejyxf500M/Y78QotKQ6qvyImra2d7QZYuj+vt2mroHGu05KOmWcVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z87hk6eE0mMg1dXlQeJLlCY6yyNlRArcU6K/1Pzr5mzw/tAwdsf
	Ng2ii/0a3bawx55V27UmLM+UFfl8t+ceP/tN3/Kiiky38FUvKJWIM7kI0rTFStmw0dj6tqiCr87
	x+9fDXg9bYpUMewGVf7l0PENGFjnpqQYpd++C1VUJ
X-Gm-Gg: AZFdTZfDrIqg9LfUrVbfMObDtoNH8I+YrHzGa+Z4CLDUI/ErKyVzxoC67epmTfkgntf
	g88zdP5lcWGRi6Z1b/KVfLZUHc7C8OvLZ/cXwvUdZSTSZ0c/cEa0gk09AP7TS/qjBN4R9P0aGYo
	g7BCvFldxa30TZFJlBOIjMJytbGIoODSb8ngULIGyxaj9gXz8od9j3qUL6XZ5AnF/EKRgwtUFGf
	h4fiqSAG5cIa7q91eVoTDhUh72byUMkIBHRstY8iUFUUBuxsOGmpouB08NE9BsKHVn9jzpdeGzt
	lxWileJh/S1kFxg8g6EDe/4Gun7jscWnIKyMK8CePL+se5PngDeN8XJrgRAnL3slWsq7sIXTM+/
	tb52A/79jGBBsud+tiDj+Lgpj7BLZUMZ2Bbg3eXY95lgRCNLCKf8guqBAYKkQuPZu0s5MFAyhQO
	rjJtE=
X-Received: by 2002:a05:622a:1b24:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-55ea6d32195mr13386251cf.24.1797212297340; Sun, 13 Dec 2026
 17:38:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com>
In-Reply-To: <20261109080126.417161-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 13 Dec 2026 17:38:06 -0800
X-Gm-Features: Aa3M54p_3x2lLWLch5P5DUE4ObeCzw6LOUMj0Iq51DSTQfguks3dA9Jbq2q7gG0
Message-ID: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> Motivation & Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Currently, Linux lacks a standard perf-API compatible driver for the
> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
> integration with standard Linux perf tooling (`perf stat`, `perf list`,
> etc.).

Hi,

Friendly ping on this v19 series after five weeks:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@go=
ogle.com/

Current status:
- Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
- All three patches passed Sashiko review with no issues.
- Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
  BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
  and another contributor independently reproduced the v18 multiplexing
  timer starvation on BCM2712 D0 and verified the v19 fix restores the
  100 ms polling cadence:
  https://github.com/raspberrypi/linux/pull/7671

One note: looking at the list archives, Patch 2/3 (145 KB) did not make
it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
message limit), though it is archived on linux-perf-users/devicetree:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@go=
ogle.com/

Thanks,
Ian
