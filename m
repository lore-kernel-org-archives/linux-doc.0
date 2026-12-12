Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087985;
	b=fccoM3hMHgi8sC/2ys3r6kCcb1AeZuqxRHoyFwlnqDGNMVYLJimOu1DjnxX2Rh1apUSw
	 2d1ByWfaP/dXAwSO+WHsI8gRXhZYL+Bqk4BcO3olTFDLTdM9EOaiH/l6j+g5jFB7QQFBT
	 FwK8YFqlX18R5RMUkpgWalxs8KV30VuMzfrw7a9/BD1EJuGR2M5wYIXLWTuOWCI2L72zZ
	 9U1MHa+RaHAz+ZXlRPOadLlVm+3DiOOJP2uSDLNN3seyMlwgK8gtcorHMZv9D6B76DHnU
	 ajLc4qrabV7O5Rva95s4xzvH7h2erUy36pz3CUlYKx4csIeY7WGkkQCxAQ5Bupy85ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
	b=DFsULumCBsjX8169xdUkWEezjyrqAQFazvq6kkBDWYpmNbiA/OYUHv5V32g9QEsLVQH/
	 qmfgCWRBb/abH3ehRgeQXHxSmnqN0Vum5l9guF9dwBKTKdms8Mew+dAbm8Sx22U/poZa2
	 e1MOWnM7ZvKIxeXZ0i1Dfbkp3TwFbz10CN/v+wRRJICtGCBXkPXvkCl4LlQ/95dp1wt01
	 LCTh3fgSwyCdpIct9CJzR2aAdWsfO1W+d5ozU2DFJt0lAg7/8q1SJ1ZkQFIt0QNzVOiS+
	 LiXPza/2tnD8BDY9feXyXvSX+WZ+eVelSMbOGDtHd2pYOca8MVEUIAQmEdW5cUZy/jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1782606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1782606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db89857abso2107542d50.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087984; cv=none;
        d=google.com; s=arc-20260327;
        b=hiduFTREWm/SQOK2em9wjXhioDNZ+GpxPMyT78tuNnric7Q7/0wFd6zdwhbS7yZ97K
         6AD6j+Wl4HfaTrc04zAczZccI13RwPAPUfTV90X4TbxoJBuPZX1EuVDLwdkZIoEKSikA
         wqawrsuz6x8r9fkpzfOWyOlifGKwRg4cNd17Oz4jiiPVWgfBsKNf4ckIxxcD0Y8J16VU
         mwxtP6CPNLS0eEWNAxcTYc+SfXlmgsO0yVzyrsu8g8IfccFk89HJIJFfeSQ8Zz8uhIHI
         9CgmyfPoVAD0xhllodICbF+kHQW92SQsL6IeQ0hoyINKjjgwYZOtbKczfjCTDi4cZUUK
         jKog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        fh=tHIEEw/4qHxeVvA0yNWvEmtVwJa8xFItfYEc91P81Ws=;
        b=f6QoibOEplVh1Nh9YmSbtQTdTJ5yq1cBInJ6SGlb6KLM/ic4a7kcQ69Rrj6h2Hob0j
         8mLFLLdBNyq5ELMtDQeiswlvxbZ13jQzngQCDblLcL//ajSo9vhx80ow3dBvVxzLXEAu
         Mwc+o0ozwCrUKw9e+IRo7x03MyzHyuFTddRpbHEk4AOIh5rk+/dOnZwHHuxoeEbN9p9A
         fGliksZnMKVjVi9tglceNuGTkz5oCOxM0ZyokDhgCtidKwY1QA2EXTQH3/b+kdoQEjq9
         pxdW2+JKmW4zhS7Ky2HfaRQvtzrebdMCiGlW26oa3bC+jKNe6DLWbQseqXB5uaMEs53A
         +x0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087984; x=1797692784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=Ds7mRzF1rvBQXiJt9IkV0s8BHvZVIKoGgbqSFoFTHJ+347wuK0wqt1xp+bDXjeBLfN
         D64qP7cjXWCKLJqBJi6dIJ4c5OW6GkKrX5rTZBd8XetCsyUwOTiBIZBkbzCp6t49W+CJ
         eOhLOYESxmFOW7XMqpPI0y3DPawJdkFgFoSJ6UtPT+QU8XeWAtiw5J6TrK3Loew7POLn
         ctbRpaeTdskwQN6tMVC52gtjaqSHZhqZlWDAXw8GYGW1VsE57HsYCQU+W3pMC312J3Hy
         oGU7Ac/GoMtbKf6Ipwd1H896vEl1lUM/dkfaoHM5DFbH9Pfcx6krgHXo77o7HG7jThKU
         FgBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087984; x=1797692784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=tAyH+vydl8ZRN1B/S+Uig/TnbWA7BdzAdVeL81HkrWrXy+GzxFo5OQwHs4s3lBsJHh
         6L/xHMEmanXdFqtYW8s29wWI1KN9lL1mDcld6CC1/PrORrRMyL8W2rUM0rW3Z2HYJBwJ
         47CcUwwA4yX0Ju0wkamXgIYRNR6zRfv9LqNilOfbzwqr9/fvmdwjmJOTby2dmFkpP00Z
         j6mCf/GBlTWpXX/Ditx1Lxadmj7f415VywaW1KybqEI6oaw8HEeTf4B4RFTrSQc5T10P
         M3hYepAzB8wOaQ1KSih/xr4ngCCdtUv2v2ohJUwKU1YJTkYx8pWet/jAfvdmC3sYMzjw
         xjvQ==
X-Forwarded-Encrypted: i=1; AL+hErFeNpJMbAi0AVI+rsOLcbebEWyIJXlP8BQPXGtXDk2sRzWGFFS4crXcHMUPFsXM3tUApBV9cM3mjGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQkuiD2I0NxvBKLgpTwZwX2DY6ELrg/2qM0LKwXv3lPc5ICa5o
	+NaKj053ivoOHMI2lfT+j7xjKFmxviXzmQWKQtObTMG+b06SfJNnqEBFZr62fSz67SAtnlRkwn9
	wzTHncnpjnVjaFljVIJaVlnOGy7biYr4=
X-Gm-Gg: AZFdTZckumWk4zC/F60sDCL0TNbjFnukxYNpVJvqU6IE+gjxnmBTEKfZO9QMDxFi9yI
	rI0EnUoNbXLvAlUBTnlSn6QmvuAhJcxz3J4S5z4jGJH52dQ3Gjz/yK8aJEXx6fz4WVTKnjnOIcT
	riMJNqFEXrUEtn1AJp8RaRsCtQpDV7ri2wuG2o8s8Xu0ruvEiVdpjrN1Y4hARiz84gNaZzEBRzf
	e2vjzwBgSw67n1ltv3jK8wj4xGe4xHb4vYPXwPZttsgUuCwpFuaAMTbtB/VhAgl6uUV/y/P344c
	pN6VTQjRb0eQextcGCuW4I/4oLhmGQz3CD+VcBJrISoWa9rUY2qJNknx837ebPKO04qGlx3HZTk
	xLObzblBpivQmlVrAufh0Wx7fPl9VPs9iChIFAyoiWqr4s7Ag+MXE1M+e94CwtL2pfAY9
X-Received: by 2002:a05:690e:140e:b0:67e:ce69:ad7b with SMTP id
 956f58d0204a3-680644a553cmr461193d50.77.1797087983629; Sat, 12 Dec 2026
 07:06:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
In-Reply-To: <179685379814.65207.2456386783788588697.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:06:10 +0100
X-Gm-Features: Aa3M54qH8NoJNrXEtRaE9wuovBZKc3avK5-3Dqf6rGw3vIj-bFabgGLqsEcF9iE
Message-ID: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:
> Please keep the entire comment block C++ so it looks consistent.

Will do, in both drivers.

> > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > + return -EINVAL;
>
> Should be -ENODATA (see set_machine_constraints()).

I suggest dropping the calibration check altogether in v3. I reviewed
how tps65185, fp9931 and sy7636a handle VCOM enable: none of them
checks, they enable VCOM with the value the chip holds. The MAX17135
datasheet also describes the factory value as an ordinary preset. The
driver would only warn at probe when DVR holds a default value.

VCOM can then be enabled at a value that the core moved into a
devicetree range, which sashiko flagged on v1. That is the same
behaviour as the other three drivers.

Is that acceptable?

If you prefer to keep the check, I will return -ENODATA.

> This suggests that there should be a dependency on GPIOLIB (with an ||
> COMPILE_TEST for coverage).

Will add.

> The regulator API rule is to leave the hardware untouched unless given
> explicit permission to change it by machine constraints, why are we
> deviating here?

I missed that the core already disables unused regulators. I'll fix
that: v3 drops the write and requests the EN and CEN GPIOs with
GPIOD_ASIS.

> I see that we do not have a register cache or otherwise restore most of
> the state (eg, enable).  This will go badly if the device lost power
> over suspend, we'll have software state out of sync with hardware state.

My proposal for v3:

- Add a register cache.
- Suspend sets the SHUTDOWN bit, as now. Resume reads it back. The chip
  resets the bit to 0 at power-up, so a 0 means the chip lost power.
- After a power loss, resume syncs the cache and enables the rails and
  VCOM again through the normal enable path, with the fault check and
  the wait for POK.
- Without a power loss, resume only clears the SHUTDOWN bit.

Does that cover what you have in mind?

Warm regards,

Michiel
