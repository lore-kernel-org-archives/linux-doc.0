Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621390;
	b=XIenfAewTfR5D1sJuFWsIlHnrEV86YY+zOYRpz21lh0bNhVpIEGtIyFyOvF7eWRy9VF0
	 V+D6PKDijsg4n3Wbmst32AcPPz1jxFDYUu+0ZL2QKGgsvmiHEOeEXJuzJME5qIMm/oI89
	 JZseOhQhyJyn6kJNKhh2JOoOhCAAE8qo3K5jViBLio7VRPAjajfMO+o1wt0sALHqsISx5
	 t7xnpFGBYY18JQsoUlUs2VgKOeWfuFSeLBLtHPmQ/uvl5GqLsUBZ+Q3CN4NUF5Y3Sn0iW
	 WsHh+oBRGhfxTQv35D5J6cRnoShope4XeVpUJeOxyxf2rkf61p91WESnAEJpWK8uGMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
	b=lv28NIgM0cS6GUL8pP3piXIM9NzkNxd3E+9gzkbqtzw3hPAQzDtBzOONliOdJuE7ne30
	 KJfCGorRsGrZeWHxcRei+/0osTAmkKv1EZltiwMHuFLxVRcjK188mVows+Hiin8oS/TuT
	 fuvZlF27jIIm21gG4fj0xNsVIOmCCHfoiJs/w8EODNDZSx3zv/R6sHFvkR9oYpzeq1PjI
	 27ADVenXJjAfOX6hyhkJFos3TTwqB/B4jhLW/b2SLllKbAPJizTKcdfwk6HVeHqMrz4if
	 mcGZWvFbhRWxw+mh3oG7BrNAL4s+0hbAqQXe5J1pG7D76wAY2ytU2fQa4OSI1iqBsUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLXFWtxe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3975D606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3975D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLXFWtxe
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so306126085a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621389; cv=none;
        d=google.com; s=arc-20260327;
        b=ZbGZUjCU94lD0/62XDLp6VvYujFEgJmqcme5bqLffayr7RHSRBgam/3+MAy+UpmmwB
         7xbaEpi1po8caTJssvjZrK6dgbPOwyxv11fecNMV546X7sBwDOMrf6AGeXlSSpPOtgMi
         JG7pGb+R+7tsovXyuDyeazrJ9QpY6Tndjzh0XCHwvjouPP4nFHg9EpD7ATsnBrV4WPBY
         hZwmSln2Qh/ZHPaHmdeZi3C/A5QwsLREntTP5nX9p/k6sXrfQYNSkt/GBggVQovYggQW
         btPSFSRfgfaEvTm0Zjcv1gWSMuD0T3nuOm+/8gUsRWBVZzV4mAdYesje+YLm1F9W4PWa
         scAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        fh=E8csn6NyJ0xNRoTDrhCz+KP15DuFJOdBWnDDItur2xA=;
        b=ZBAtyovTR9lzpiAodf0x/F6BLh5pUOjZFRZRL/E1R8hADcsYvG8/eLCCPPc3nDy+RC
         +inmzHYpXieffK8WQXc4fxVLnX5Kbp18WcAvJW0pQGRD/FhFbJcod/EFP24mwlzTWu/W
         xtgQvwe5inx8o/sSC7ZnBtVpbh9lO9bYmQkhEZT0dHWHqVlQc7bt8pOltd8zwWl1PJxc
         XFuUxxAUWMBCmajwQtFyD/VlR8H2OZXqaEyBa1Xrl/siq5yZk62xL3QwK6KboSbGp8XM
         sZ9fYTRgZthGEKrOVsTAk93xtACmfghSu6/rNiYYf20GIA/a0ifhZRIouKyU4xCaNKJn
         dL0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621389; x=1798226189; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=cLXFWtxeHLFHW6V0ruuKMWaSDMXD3WuSnL3ydqiTytZuIuOkcdVt2mIqRMsbGY61lb
         Wxd3E0DFvvcJpfdtctoM7Z8PYSCB9CBgIuCx8q8bjLQNVLFuRL2nIyNpNRUfu+xHOhXU
         pB5jnr9HNo2rl+lgaW+69MnoAoDQeh/87JSY//0TC3L9hLmAWH9HXnSp+9DAasqZMizs
         NujFczKwAGljPDo2lOwempa1qMbPYNYAj4k43Gfft3OjF8aD70hokJlIpANVV52pOFu8
         cXV1hUTVMFR3T+eXbxKIOTKPw1Twihemdm/2+HeE4ivxYCTI+InUK9BiC6FF/VL3iLXj
         Opbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621389; x=1798226189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=0Mi4xvTQDlgjlC50qIlLtj6LIag5k6BCC/tJ78SMPTHNtB5CaRkoNg7ayiwqx9oeVa
         hsA9HXjEqKBtU7or1q6yiEXAVgSAU+FT/yeKO4NUFERMcv6Jm7UC3kCjBTFBpJffn1bs
         Ui4yBwb1Aw3y+rhMROiGdUaVBiGwml8VROzpp5PyZTeKu0pQfFuHQZzqE4jen2GWslW2
         wntwiYlT8X1WG5ke2rX5UzkkNcvWJO30A4RGMz5v6BSRNsfYdXIrmiTIHMDBiciFp0yH
         lt+bwtT6ltg06iR25kcvSDUKdxJF5AYTfbhovPMJthxbwvK2Jvk0quVFImNGAGq9HzWF
         HYnQ==
X-Forwarded-Encrypted: i=1; AL+hErGGfFcgoi3VP1Zpd9u6ezK/YSFtjDmxFRPPbsSeXwBEjNhzS9ITu3Bn2w5g3iKCANbq+u/M5bRGHzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJIXCl6ae9uLyX/6533ACwE+1vZRKsKi8H1S2xwcXCDqpLLHDg
	K65Ve1SbFX6uKbkoEQCBYFbEfS4+FS32bKMJo6qQchJR6+J4Bz8csaeAev5Q8lyxHiIVzDYEsHg
	PgYURtdVwTSaxupugOfa/+NbVtQF1S3Ri1BQjwx7v
X-Gm-Gg: AZFdTZdC3WA5niIzwuX2WFrDfpbBO1hmIoXtBHSij3kiradJMFh2gEOwiTq3HuMxrq5
	GZJqsqijFRRvgD4yrTW/Yrhrjgc1bQMQUm7oXp/iwDJfT1WfcJQcdKgZveI3lgPx6u9n8CAwD0+
	S/at0XzQhhKDiDb7/U8aPdIJytqp8I6gfsrOe1u4HhXTLGYbmiraLJ//twO8YlRtwUbJ7G2CexN
	Zeut+9o3NUd+qK0/0d863AOgF6glpMxvGdcv6PrD6Wj9kD5uQrTu2LTv4FlTvnVIB39XnGonQg3
	93neFjcHLqiHSjlv/EJJgZ1o5w8k5Z/0X3YI2Wy+nFsYFrSZXvKqt28FChT8VFVYc1YdzxwdMDd
	z8oQczPSgRGTvwhHvAmTMO4Vil8i/NRpEn4jhMPJvGYQqSiEt525aHM8b7r3xTn00UuL58/JmFm
	OoQMJiNvK+CQ==
X-Received: by 2002:a05:620a:298f:b0:94a:d8ed:ad7f with SMTP id
 af79cd13be357-94f13849be7mr1059105485a.70.1797621388463; Fri, 18 Dec 2026
 11:16:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:26 -0800
X-Gm-Features: Aa3M54qEMfR3Fd4GYDMDrqEzaeWSlMlcEWK0WCgWWuDrYx5X1nwewxeHXJTSzKE
Message-ID: <CAC0gqY5px8GEuqogy_=QA++faCAvUU=51Eo9QrNMKKLiZY3fxg@mail.gmail.com>
Subject: Re: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:02 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static void vkms_lifecycle_test_double_destroy(struct kunit *test)
> +{
> ...
> +	vkms_destroy(config);
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

vkms_lifecycle_test_double_destroy() only calls vkms_destroy(config) once,
so it never tests calling vkms_destroy() twice.

> +	/* Last reference: connector and configuration are freed here. */
> +	vkms_config_connector_put(connector_cfg);

With the refcount cycle in patch 12, this test passes while leaking
config (nothing asserts that config was actually freed). Also, none of the
tests exercise concurrent threads (for instance, toggling `enabled` while
reading debugfs or running connector probes), which is where the locking
races live.

Nit: EXPORT_SYMBOL_IF_KUNIT(vkms_create/vkms_destroy) in vkms_drv.c are
placed above the function definitions of vkms_create() and vkms_destroy()
rather than below them.

Thanks,
Mark
