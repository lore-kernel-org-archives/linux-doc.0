Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049817;
	b=f6zIzGp2N8Ea12lEkQpgukUN9vYH4rhuWxheIqlbWCheHwAuVepXg/wofo4peXyDRRrL
	 ylgw3+Xg0Vg90II5aGCSa6XYESjKgtCroxDr+TCR+xplHosZ3E9wjA1imj6ZNcuah6YBT
	 RVgT3gzzptVw6aVt8H8QerUOY48Azxk50e8hUEHL8lYKGG5KXjDN/silj/03Gti8ZABiw
	 hAFSRCcZEyeOGqyxTbof2bJiQJAPGbQUhEHotTiPkODPzmyZjPRHdgVJRkT3p1tNfDEsZ
	 qD+EMGCTUyj3mP8xN7hGEnEq59CKH1kYQBBZQ+z2VJcXppXlIzKDYaBsjwlROLzJowQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
	b=Kptc35mKbG+80lzBh2QapgP3unz5AhgZl9aqGDwSo/33FcIv4zCIPOh8HpEwUYQaqhqD
	 Ky5Z39orEf6cqfxzwa3675yAGg3sKZ+YjxkyUSAhp2lFyLReSmmilWWXQDWjIPrSbhVhj
	 HOC0j639dTTMqHlKyz205FdrySSt8254Kl3IrWW//HB0ASV3iE+RejPnG5yacXL/JE9q1
	 eVfM7MqGJ8iGngYez7U6hc2Vc4RYsJ8tKaifxWpqRuP26wBdS0tUANXg2bYclLTy9bcjQ
	 hDKXuJ39BqtpRKviHQ2It8QGGkZdX/j4DrdZXQzXaMyF6eeZtKPMIsw1LjviEfkBYOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDDK9zs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2339606A32A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2339606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDDK9zs1
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so93573e87.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049815; cv=none;
        d=google.com; s=arc-20260327;
        b=gzOzVtHHMaVThy7NqyHWk30GszUrVzO1ByFIzqVkVB7/g564/6T7mZtJViYssIPOWg
         4jMeN1DV25cGCGEO9Uw28HPSK8to68gnH0r+Y47cdRW6wn/l1UKGJLe+Zyy7l/+3oEWE
         0z5wlJ3s38KE9Qpfnv+ZF5B7w/dgllyJecyKaEQQ9FSfizzd+6eZKZgH3uKxacKvzCyu
         rnMuWlnYBXMvJuH0+wWNnbEUCPQYhSPC1vYmVrAacT758tB0Bcw1sG9uMeMqoDFApBJq
         R7rjIC91rWqE0LOUMQsz+TcHa8aL4KkpOOZ4eDAQiHaHXtkB467trg/7S0uAEckT8nYV
         a13g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        fh=ffR/jIoX7yM9Nlu/981geFaR7y5fcC4Y2aYuhQBPEWU=;
        b=aaN6FNZktW+dyYrSu/07BMorV/ZmqOuWHMV5QKKgd7rFKTQb+RShpTASTb/q4irz8W
         7rdPNDaVxOhVkJByw7Lhh0MiFUx6Gzuowss3l2izn7Ah2YdyzK9/mAVXoj5zMv/YGkIo
         MNjz8aC+0e14dj7r21BsrHbOee4UEhS2oNcm8Ha6m1LW7PbeR0w1nzJW0/zLxIBI5mqQ
         PLhrtEFv4e0Xt2IVMqCedev5mUS/u0FY0Sp0XzTLErHOi2gM1F8EOHvAlNhGQpOjuade
         hgkMmVMj2eRU919sMcwBh/b2SnJddjRA/hEaKNz+ILosIohb7sDqyIB9TQqfu965mWqQ
         uDeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049815; x=1796654615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        b=KDDK9zs1euvSUOBBC2CbjDpQvvdbI443ZySU/bA750/L5AoB4jxv/F0LbehElfmZPD
         omzUqBGAOVmvlTFCbxq7DB+GjcEJTalcVp+syijsbuewPGoxL7F+I1+IanaN7tbGMsOR
         BmFH5tASJggoMHo92IY4IAtQE+ebnnP2bevXl8s0qWiHlUVsBAsQ/NBL3BdXS0SLd8oi
         5mTDj27xj7UfbE33TFrBfciWw0ug+TG9UUW/jPIL/HvUHqjwFvGBYPlwmm/RqKANUqJp
         lMsHNxNoLiqoR/6RbH/svQtThZF3Xj218A4+omkdC6/1Zyse0e/JZZI8sHTteEhII30f
         VTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049815; x=1796654615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm0I4CX7lJFqFWm9YPiT9lP5VqBw6NJQUuKJBC/ebeo=;
        b=pJI76LOwGXcS+FZY+WgEe69FRwBR3gx3QyQRgYKYd1Xz/blsprqUz4zR2bUYmnyIHF
         OKfLr6ft5QWjRXnOWVuktKr5cVHO9WI3I/Q/7Vyaz/z78enj4c56p5DDXu8fc+T+WrOv
         Jt/yDAqsxzyOGsbJYncu7hZTDtvLUcoDqOjNA01u6imfjHpeIngiNDUgoKiygCYmPwvN
         Icw1/YbRHgSv88L+HgNsZxKdEUbdudPmsun9FdtAARhCfqghhJaxCc4+Y8m+MZaM4Hkx
         QoQluocgeULt49E9mLoAJtrkl9qVEfocaRY1yEOeAyLI1c/bQy4cuxELFk1irKq4GKWv
         vixA==
X-Forwarded-Encrypted: i=1; AL+hErHhx5+GQJ22ofiaxhnYE/tVOB/1nzb7kivFuiW5iM+QqpLt18kPqPhFjtDygNn6YhR2ywbE1Ko7kSs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z1yaTIxLr6OaGv9gpTs7DUNHbEYy2w679Eyqou58OryVO1qJp
	zVBus2/hNPej8lsYnqL/HQ4b8vFl3RVShV7c95TSrq3XQCZmislsrChrYPKUZFcHalIAY7n457Z
	VijeQG2diZKbk/hfLDB40d3o6UTcXT3A=
X-Gm-Gg: AZFdTZe37rXIQoI+cVBXtiE1IxyNbOLUL8gwGurwB0GHlmVE3V+HUMZ1zkBVKCQ0HOD
	rTjJYMinnu5Pz7nK986p3CT5eJhcXC7DF/ZrwGNmn6dpdiGA6/kliq5Z15I5Tr+b+B7zsPlPLoQ
	F7BhduEnsGDYVRn5gqHSWklsEwxjQ/8luR6XgeSgmBP1DYWYFcaq6YVj2PBu+RLenDZGLj+HypX
	12LJKniw2lYH3RoH1tbdlgAxxG9yYjMF0bZQVbA8pQeNgl/egkhB6A8p3G5B+1kZaAMpFEZMhyt
	1a0jAcSrWekLxeSdckmHi5//ipBwSSn3w7UhXyaeXDt9o1maMtz4YAltk9EFFgvVxNqGG1wHUkT
	tQxUwJgmvlgMBo6iuFzQO0QsmeQlXEZfuO8ifVTTovkfj0akea1Mxz2zFgdZC7myitcnA34M6I/
	I1QHXGozq2apc+mZ01BZUc/YJOqgK0vnblUNCl9026bdovHzpxcyX5lk61hsngVxnvVl+wHZYxa
	sNEOASUCtrVrEfyzWrfEy00QjcAGu30LuAw/4wuAQ25/zZ/6bgIoiP2JlRldeprcpuingdB
X-Received: by 2002:a05:6512:23a4:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c1bc685e41mr10827599e87.1.1796049814931; Mon, 30 Nov 2026
 06:43:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115214025.2122718-1-tomo@flapping.org>
In-Reply-To: <20261115214025.2122718-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 15:43:23 +0100
X-Gm-Features: Aa3M54riYhsi7DN0EF0hNecDMTV2xnyw7pPMqxC9QIlLTVLxUe9-yjY15bTnZ-Y
Message-ID: <CANiq72nGJ6RMkTyVCWA9Uwa7q=9sN4cky0ukHn8w4hDayTJpvA@mail.gmail.com>
Subject: Re: [PATCH v1] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, lossin@kernel.org, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 10:41=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types.

If someone wants to disagree about this policy, please do so soon... :)

> +       https://doc.rust-lang.org/core/fmt/trait.Display.html#internation=
alization

I am not sure if we should link to the section or not (i.e. I think
the link is fine, but the name of the anchor is a bit odd, and it
could possibly change).

> +output is for debugging, so any format that is useful for developers can=
 be
> +used. Usually ``#[derive(Debug)]`` is enough.

It may be kind of implied already, but when we discussed it some days
ago, we discussed that it would be a good idea to remark that
`Debug`'s output is not intended to remain stable (at least in
general), i.e. other code should not rely on it not changing
(exceptions may apply, e.g. perhaps a subsystem will keep it stable
and they internally use that fact, but not in general). In particular,
the standard library doesn't promise it.

And perhaps we could also add at the end that use cases that do need
stability, it is best to provide (and consume) an actual method for
that, e.g. the `as_nanos()` that I think you mentioned, Tomo.

Thanks!

Cheers,
Miguel
