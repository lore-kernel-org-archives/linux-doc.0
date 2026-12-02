Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796173710;
	b=10mIkIMSTgRvecchM4b5q19K3QKs9TMLIlYR8TOsFZz1kMrlimIwXsx8qCiyq23Re5SH
	 TZcm4WZnr8WgsJGv5oUUz0SLpEDKMP9jgTvOlk21n1rvfL15PVlD/jKRU7pZYYTfpYcS8
	 AsM2bIpOfQMS2ZXoxUjmCm2iV0X0LejcV3X3jyNIolHrZVh3+8k3r6swZ8cVHDsFfW9xm
	 ruYvSZaeI7n9T2O3Q7+kBJv9sRFzEjfq7O68NEEM+yCymY6MI9SEZr22JVnHtvnvpOcgz
	 fsy1CEmS9sexCDcAn/gp48MV6ws1oaXIoZ3YplAWIcYFkzEBrICeo5SbDW7vVDM3Ulg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
	b=qlMkEt0xLATHryy4b02cswMCo09U3HA0tW7g3l9bDjL40QEfoKeb+CUEPA5nXkpqHoLz
	 UAvmL2ds4TisQgpk2UosXa0YJN9C+32UeRtCFOgQbjQD+FrWfxm7EpNlHS5XI+ZO2PON6
	 y9Otij6RnioVupBBjxLV/skYUh2yLy8j+2K0L+aXyd/Ar6kDvENidtjCz7CwUpT+4wzey
	 JX6NbzBmTaQb7RwGAqAgtlzwG/M7HNuA0H0aCs+y5dBoq/lPwVYzxegSCPhkigOxE9nLw
	 4U7qSa1qSC0yIj88RJci+nlrYCw4ylxGjpeKwFb5xyn9acnm14dRPFP36ZwGZbDu/dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72473606A323
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 01:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72473606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so7997812e87.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 17:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796173709; cv=none;
        d=google.com; s=arc-20260327;
        b=hPV0Ie6bZREEjZ1firzkE7Qn1wIUylRNv2tX4uh5N5F1tnjSu+FDURG4pE36IxLKHY
         UV9VhjmZzzrg0roygwimrF/b/rmKeUiAQsCq12nSXQgGxwUYJUJ7UbpdaSH6dWEk4jja
         AOYL/sFwpH3e/14kMTPWYu5ovFH5FLMCtX96c3AtsIsIJE9CtCaaaeiS9k4W1PHKep5G
         rLp+CuknEpShcoH7e1Sfc+Y6QVeT/nnzAjDksaVfTLv7FHepILP48Umcpgv77Vqdy/Y+
         4ZlLWO8kA7jdx4cjJrcHWP8M2miBcN1qYNtUPbnMTxgHFnc8qxJHZiTy3nz4mgxNcfx0
         mpMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        fh=K9hohu0ofpUS9myOySShF0D3G7qXWjxMrdlgy4/fwWE=;
        b=eTLX0A8D1MB/IfH38U5pag7X2+ApPwSBmON6JUVV5Egt4TLg5e1twFCr8feAWBzUII
         t3an42xL3E9okEJk+P3NBLehlz/6UJFIteBLnx0wfN+qReDFL9E9PnJe0PIQbiS8lF/t
         n/K32iYGGSgmDl+lW+GlEYeQE6+kLUN74E0JZyC0pyEncT/XYlMWeRiW/Nk2a6FvBhlR
         1jXifiGXKj9RznNW+iYbFamPoS6JAzRjEt3T4LJcfuS4VUEHx98oNnkkGaAj1ntW7Jtz
         yhjqxnt8gq4eJNdCI1OugHUonf3563zyYt9U8Usl05l2bmwHNG8UsHBL8x+q3BaK/VEw
         xH7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796173709; x=1796778509; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=X0oXKeVhaKkH5Zay55apYMRsSTWMByqIRx8YOsldYKrhgKDj9mGnBqpkFgBtPbkrHp
         no5WIXjzOiWzf4PGWxU7s7XYuI3O/Bst0MDh3pMJUSjsxnQyzkY/QXnYmGjlUXOVdklJ
         LJ99FLM1wg64QxJ929kP/rXPAul0gZbA8gm2x6g34wTmsoPLQoLXa/vTebNH2oXlHkMJ
         SKiyUnMzJRZCU8ESBT8oaiwJs/NV3LFZPvdKjc2TNj0s8gsJLGkVU1Hf1W6mT+TkbHUr
         mRi6rZmc8m3uuV8OV4R6ndFojgMiIo7/oaInukBl+Qawg7ey/jXHqF9Y3trs3fF5U1RL
         z52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173709; x=1796778509;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=20P/6JFACsATWru48L1x3yqMwzoPTu9DWWSnsHUquqZel1H5BVf6n7Hl3iu8jfEp0j
         PEdp8K50s0aZNoByCIJT3Spt808LDw+BxQFssqrVJa5QB7hC7nt0CoCw4nblLHAtqp3F
         zfb5QihDW8MOlhgm9JIaY5KOVlY7RCZietnQpOQ3cfI8FaLNDsKtQdWn3ExrKMP3Bx4D
         B0nzYxkrsMxEbXjkh2PjH/6V4l0FkGawU25+c/UFDSzBerUmDi09HNiaJmO0PH9kbEPO
         N5BsIDTA7q1nJvGJOBCtGe5gqff1ykuygL6FIjnOTZB09HKDytwFcuwPWWYc0zdxLws+
         q3JQ==
X-Forwarded-Encrypted: i=1; AL+hErFvW6TmJ19U08CGfA70zpMwEzITVr6d20FFZHp6ZS6kHZ7e1IER4odxX3F5ED/nzTP3t8rv7VeAQJs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u132VQoJxW1eWrKwtPv+4kmpQDOwsQdNKG8A0FanKoJ8eQgbj
	qr0e9toksQ5kxcWiIvooVL9yB8kp8GMl/ZOr3KBCWSLprTmG0e0U12wXXnw/+2DCJzmIbcYf/26
	3F3bSGT4VautkdtcEYz31zGarxxaZjFK+Xk9krnCr
X-Gm-Gg: AZFdTZdQpv55VQYCqidG270rcGs1MSE2pBw+CLXVlu4oBFSohLIHz/zgmJNnZLLFN/u
	52pbQbWitr8pB9+Ui8MxW8YHpfuvrru3cPr4fEyPW0cM1vUHCdpwwb4EOrwNHnJhc9LTQjbwNx8
	O0GZAz/8KUtiBO9qmXp3AYz7mxZaRyLlU5EfMj/Q0YOj412r0bqg/0zly09EoPsYii15bmugdKx
	KM5LOLrN5bWM0zvSwDC292qMU/9E2wZDU1vNRjoK5BwlsasgD/mBxsN2RulPpzNOqw+KlW7j2nT
	b5vbT2/T5BPs16M2B+X7hK5vAkc+gxdx4cjMox9UZVIYQnvpprglWK48od5wVUBVfi7Yuybchn4
	XqdJmtJLy45SaT+lPxpsfhwDoNuEX/T/5WJH04fdvpPfgF45PQBV0+grW2tnyXIPlg8qAqxB1Zu
	sW7NSK+eAUJ/+9
X-Received: by 2002:a05:6512:3b08:b0:5c1:b29a:1ba3 with SMTP id
 2adb3069b0e04-5c1bc7d5ce5mr15401686e87.29.1796173708287; Tue, 01 Dec 2026
 17:08:28 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
 <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
In-Reply-To: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
From: Siarhei Vishniakou <svv@google.com>
Date: Tue, 1 Dec 2026 17:08:12 -0800
X-Gm-Features: Aa3M54oNc8hwt7LJ0w_jH9DKfPo31acsSgvtdweM9ZbZ_P_NUL6-XY0IfPp97RU
Message-ID: <CAKF84v2wFtMh_rDDkXWnoMhRGm4pqXwM98yaTndo9mHgNwph2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Jason Gerecke <killertofu@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Probably nit-picking but It might make sense to explicitly state that
> the physical ranges [0, 360) and [-180, 180) only apply for hardware
> without a restricted angular range to better dovetail with the next
> statement.
>

Thanks Jason! I agree that the wording is currently vague (and
borderline contradictory).
I will revise the docs to make it clear how a device that doesn't
support the full 360-degree range is supposed to declare this in the
driver.

For now, I'm thinking something along the following lines:
If you support the full range:
    - Resolution is optional
    - Set min/max to match the full revolution, and calculate
resolution appropriately (or set to 0).
    - Rotating past max wraps back to min.
If you only support a portion of the range:
    - Resolution is required
    - Set min / max to the supported range and also specify the resolution.

I will send out a v3 with the corrected docs after Peter has provided
feedback to reduce the churn.
