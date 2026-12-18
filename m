Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621430;
	b=TD2xZXKjgzYS4XJNoK4Y5qeLdzoJByXlxVZuWYmslXhHmt8G5Te6Vn6DbZ7WYDpswzKc
	 9rBfR8Ina8ciDHrYvROpaGjAOxbuekoVXYGjTgZRfGecc3UUlV+R+dx+Ev7hzqIBWMbl1
	 BvGH0C6vv0VwvubU0jN1FlHeUM5Af96HXpQ30l+/z/DyiCi+GoHt2mXg0od6jyzKNB+Cy
	 Lz30bu1b4Ly0B8c1qUTuk1Sfw2c0ofiS1ewF3MKpho8NeCi+Mt8i4Zw4pycYDBoOd0b4T
	 XuesgDUKvaXTFHHOThGVyFPE+hbFjNrxV8ga9G6Q1kieOz4LAEYZN5BFb75sfXJQ3Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
	b=rHXdIWFphkCI1aYbWZP/I9eEj5icA1aFjaqJv+vBONkCGQdnFBWvn1vTn8PKfVkPw9v8
	 MwW+0ydXsmUT9kYlwauzg1owffFlZUiPWTAXRORo8PGZFDCZ3QBgftYEAjjnIm0xsZIZW
	 RTd/og4Rpoh9COAdDtqxqSH4GUFZH7msIN8ucKUg3rnSO1AdxSYG8wUEmbocH9MUQK16D
	 YBKm0gbwiF6LdxD5XbyvQe41dFDRp6L90//xbM2Kh4qVX8TqTPzVob1avHtMdN/a0J0gB
	 jY2tBN4QSJUZxVYpbkYNZetCVuocc1P/AJYfmQiRUXQyyyuS5htt//NbqZ5qN63dFrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c81FDceU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1957606A33E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1957606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c81FDceU
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so306218485a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621429; cv=none;
        d=google.com; s=arc-20260327;
        b=avy9uNNcoN0Gq2+LRp0NbXkk+d9o9bSzMdCdQYJLjp+wRH+uv3MTXScxEkfBDiVivf
         e3zInJ5ZoRcCX6yj2XE6I/dw7zP43IQmALuaDjv75uJWenTM0Hy4MJPfjBo+9ceX5ps2
         whz+l/bid6SD+n2vU7Prrocs1+TrfdBopIs5HIoGXFJ7CxZu7cAhGCaT4Dj8UYtzY3Zn
         Ip9W/7eBFB78/BZ1T7gXTVMkOSHUCSQfevStGoZLulgtz9cH0d7k/DMVhws3Fk52T7ZA
         +tk6lLwwxks/Kz0AqL63U/T48e9d+MqVNK0cRWuFTaJqwXVB/sE76g9Q5zc5zamSeqqn
         8KNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        fh=z9IpLdik8SJZqQm0vZzU6T+AUniptf+NT02j0oCsGhA=;
        b=pVfm8btx4IFmElcO6Dp4iB7YrwFOVflOuZGGPgK1w/dy8PxweVlLK9VZ8CUE/Eeioa
         UmvWL+Z0UOSde2i/0RhokIfvObacVFvvm9NZhZtMtjeIImRBqJg1w0GFheWlZKZsfcSz
         yoAg8RYbBFrE9Cq2XT6i5CaSaNF+yWFmMpmeIwxJZ0UpUSCrWgGftQPJyLp7XLUDPFXn
         PWOXXRv9DGNE51kwk/dpa4YB63HRzBl1VWXNPptULteVjuvw4vj1vh1gVaKJ87I02Mh5
         wNevadTOo3SwMZ3SfuXFXPuax526yr16qukU63Urj1q/aYMSUZKjoTu15wk3a4yRjuG+
         OLQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621429; x=1798226229; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=c81FDceUzxfNHFsnMbyrbWcuTMBR/KB9zLCgyb23b1sX5/1f8tRMv49oBhETZG8I7Z
         Z7OiBdKLudem/2mbWTTPUixSADLkU9AV3qs8NBODpV9bgZcnqd+payVh8YyXW7s8MnEw
         gcpqpTpUhm69U9FbYToUiUq9qtYnZ4j4x9/4ULjc6hvLmrjnxgqiQAonPBT0ZMFqVOHC
         Yav8wt/W/2ikf5Xah1YEG90yy2bow5c/0qLY4GsYYptZZqRql8Crhrc+nlwrh5268JCQ
         BOWXkfZsYhZU+X1aUpotmYd2CE+d3hkXSZgscbIOAuj9kkFkjo9CPQOjGKqty11o40Hw
         6GvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621429; x=1798226229;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=RbJ+Og0zKC4LoAymyWMzwAENGommHXhSdWUjEAFRbQz3M5eZa42HxSs/oJjCA6sjD2
         xShpBm6bS3qjvR+II6vOqvypsYf6T9R2vowYEqGVO+myltglZsgWpYouUhuZhZed5qf7
         NfIao4OvOdyU7eWzeJk61YIY/CMQzmU90XD46qLQlvWpBlLQ/7Uvk4AC5YxWZQRJKm77
         TVUvyiMYLbCfUL1Lgi+X3cipORFTTUA6W+VjNpbFyyuLk7mICHThKgQd7TxQ60BTYGQs
         3fhrMtt1BtIj/H3xLeLoFb+93k4WuO3vR15pwwWKSSRPdNKB/lPBI6yDO5K53tGVbZ3Q
         p1ew==
X-Forwarded-Encrypted: i=1; AL+hErEwKx0RJYYADeSkUjrB5FaLlI+HQ+t/k9GAe1cNVuoYtEP4xsvPYgNsxw05lseOyLpBrkoEff6Z6Tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbgbEQSEhjnFdnif/ZdSPnXaKtlM9waSGeUlnoyT+BaC6FC5kC
	V1hbHcunoxpVIteMXeI1xjQsh2hVIbapOayTehxqaqFJd+wVYx7QqgCc58gkdjhyhyDAgiEtQ1W
	QLmqznQeX+U1i3UM+0FfP6bTO/8mrufVdZ5G/IB7B
X-Gm-Gg: AZFdTZcS2dFj1BkTlzFqzAvnPbf6YLCY6SihOm56TruY22DRbDQ2tfGJji++g9oXGt0
	BfT01aY7FiweBAtSuRmCwEBWMtWxauDwyt68u8LScPQQY9jyzZj4o1jOPR8m+mjIz0EdV1HlLVQ
	P/j9mTMTeg3yqpedk6tE5yAf//roXmEhTkFOMozvhLGaf3eSnPMuXXHG/00ndTaYCaKo5iNA78k
	rja0fE8AUBYVBIxATVSUNDHunt/j+Vy3aQjj2M3EzOPgKD+FKj2PPj1YVyjKlg9lg7m2Afg8SFW
	03U328jBkTCENwgdhftEZDISsWAS2WhvhgdUxzCUiy1kdAWVHcBdZ/eGVoAqkTGVpOINwh8LyHJ
	phn5FgKbf9wvOwFd7pIewNXwwdvsiNmeszGlic0brAcsMGBust/ImUzCdo2LqHdTYJUm20q7mXq
	gfPuux1LEMIIkJOrMhY4nPQ6jdrL8NYQ8=
X-Received: by 2002:a05:620a:948b:b0:94f:9842:1cfc with SMTP id
 af79cd13be357-94f984228camr714133985a.8.1797621428281; Fri, 18 Dec 2026
 11:17:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:07 -0800
X-Gm-Features: Aa3M54pbCd5jHaakSVSvf52DKoImtkXijpruDbc-HG7TXRdXA4GIgOnQm_qkbQU
Message-ID: <CAC0gqY4B-m0qAxVLdWGtEJMbpPRd35EyJmD96tn37jj162xQpA@mail.gmail.com>
Subject: Re: [PATCH v8 20/42] drm/vkms: Introduce configfs for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:09 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- supported_color_encodings: Available encodings for a plane, as a bitmask:
> +  0x01 YCBCR_BT601, 0x02 YCBCR_BT709, 0x04 YCBCR_BT2020 (same values as those exposed
> +  by the COLOR_ENCODING property of a plane). If set, supported_color_range
> +  must be set too.

The COLOR_ENCODING DRM property exposes 0-based enum values (0, 1, 2),
whereas these ConfigFS files take bitmasks (0x1, 0x2, 0x4), so the
parenthetical in vkms.rst is misleading. It also references
`supported_color_range` before patches 21-22 introduce it.

> +	/* Convert bit position to the proper enum value */
> +	val = __ffs(val) + DRM_COLOR_YCBCR_BT601;

`__ffs(BIT(x))` is already `x`, so adding `DRM_COLOR_YCBCR_BT601` is
redundant and only happens to work because `DRM_COLOR_YCBCR_BT601 == 0`.

Also the same base-0 octal / `configfs-vkms` read-back format note as on
patch 18 applies here.

Thanks,
Mark
