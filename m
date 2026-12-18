Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621497;
	b=qqq/MnLAb2le4AvgV6lOr0RtMI4z0yBNKNO7+9MD4ftQ3xtYMvn6oTO6IgGaJRG6+eer
	 fn7yDBw8STNMrdyjvWPU6ILsqCKFTgW4ZZoQOyR7u0ykB+g/dveR/2PnFKMqdngpMyeD2
	 tKY+RqUCar8AIPj0NT466yJXOmNU8QEYEcaTkF1VB/UmGV0W9jhR8dEl9jJ0OAEjGKYxh
	 AB5q8sQ4jM0F+sZC9YGADhjxoYPItygXE1pKJzbm5QZ93SXPPV8Zf+s780opA7m4ZoEwU
	 sd5xAw2PmR25p9o73VA+3grWiu2XDpl6+vOY95OmiaGhoi3j1c4FTVWtQReoSxWUrWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
	b=c81N0XiziABJbfw2ihq9K3eUJo/FtEtFIKrZEIdVvAZq7RxJqJYS1DCiDAenX+Jn3hhQ
	 ffn8yoiRzyDEIRfyJdyPAscHweZ+TXXz7tgdjOs5Bq+Rwm2rGEcN/sfnBmqvi8DbS27d5
	 2PPFEdOqI4FT9yFTG1MRyBBEcZEwCP6U9nYETsw7/SnN55UCfhJL45BMLQ+Iw0oflcbsI
	 d5ZN/swhsoolIgpRwjrcz9AbDtzuUw/smWCS2tQCzDJ4e1+XX0QZb9NfCW+5QlS50IVYZ
	 UWxdnTRjtOnQnNNqi3STd/9lp2786wMWBaFx3HyZNvfkKVm+JdF+iQptfnXyBvPOftw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idvlQ6UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDB606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABDB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=idvlQ6UB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5365f9a04c5so27054901cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621496; cv=none;
        d=google.com; s=arc-20260327;
        b=P+BKw2Xqu+rgpIoM+IcRZ9Ov1mzX3nwNAx4Y6AkSWdogYqiiBmvfpOV9q/RJBJo8Q5
         MGT/w+DHKqxFBgjeJxrroUTEICHM4nC+K6RiRSZTL1FYNUUcfprXuat2k/FVuySOk7EK
         sXHut+N2dk7liR5SbZyUqdDGhmemdMziCozp93Z8I7ShqGH0P1DPEg4bD8k3zE7AfK18
         htOONsCX7mx7tHEl8+VNgdojtpoHdwnZtY3EosuHSUJDgwg+9akTgHZSCfgyp59vTg6S
         034hgA3d4pSBC3mmOEYqRcJJaDItOKsgUguZf1PdcAdxxnrsLCLsMJJQkB8zETLb3E0a
         ZRvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        fh=i1d7/lKOdYn/L0MANk1UwUdfSPssqHeYhsJ/0TJTDLQ=;
        b=V59jtBez8WTb2OwYR//vT3W2fLNvRMNYpNNfPUaC5zLMOc7qi1PBPMFa6v/sz3QP+x
         O3bnIwQSHu6ijJ/UGf2GmxjoRMfhbn8m2BSIIF5bU7Q7jC++llbbjOUMAiOaMt/Tc8i9
         KRMzpOpw4OgOqHSATR4YKj9UrA88o63cTY82N6hd8RoRYd7y6zSRJcjyzCNUxY+jUpOy
         C+zfNKT+rFjc5Wfwn2x0CI9ln+0KjMs5hrm1Xcl1jy2Yn/4Q+agHCiYo82wK0KLEjWjm
         uOQMjGrAVqGIUTLfH9JNHg9J9K/WohcpNLzFgkNcbGTyY7+rm/bZ6JTRXqd0HDo1sYGw
         jNIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621496; x=1798226296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=idvlQ6UB7mrtMlxgoyzYQZ6XqX+1VrJ0hI69MGJ0IzixzYOoge6ybaEv18IyyCVS4I
         2/u9rEkLVQmHt/jAQjIDf5MNrpAqoqMTi3Lmf8haIUkLkpSzwgQenshRWAyH7P88c52m
         kB/tTHec//8t3VOAvejmnAZyvM87prlgjx1+ahUqpSu1s52lDLDY2Od+R+WOuvX69ASG
         YR6xNCKZNX/DUARAQngLcP5qPCVr+ItQlZSIPXlVGFOij64R5QfzWiUrUaxiKDzSf9nj
         3ekHqUn0qJ/y0xpuCSKz6qy3K0nw+Izu8b9EN83Fl70HeaIQsTjDcGM7RUgd5Vks9fy7
         Wjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621496; x=1798226296;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=l3NlPe0kG8jgxgJeA6ZiGLMBV387m/d5P/S8rGFwwRgzVktYqipt1s5q/J0C0yNbNb
         HiONhVTy7AEpks85aFxzUGUxhvz7BK7eDccNoBnlfCX7+chSTRsws4x2GZrr09cOVWTq
         EnNMGiXdSWdK43QcgQtksjAZj4boXm6H+ZuCeGYPO3qxnqMaZmuneXQepPqrINX2qBcZ
         9/XgbnniJM1IXV7J+uDvOBOc6KaFYfKYQQm91nZcAQbCKZPs9BXIQVClkAD52jlCS90i
         8EOfvV6BrpE06sKRKmeJiIeBodnEttzJr2BJHwXdrhq8d8l42vAcZoVMw9pMfDPmRWOM
         +XqA==
X-Forwarded-Encrypted: i=1; AL+hErEcNEPWGw5D1Y7bOlLd3TMZFO862GCgWB0UpsfdyXr3F7f4Mt6EA4xPwljn0RlYcCJligAoWs8N6iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFnFSiwJPfGiRditQ9ukxoWZgSqMJubh3C/rOjvHbUxg+8wd++
	RYNiLTEglRbSXrflGHHfl6iFHBoFo2IQceUqsBIwXes06x+7r8wUuad91v21E+ssXWVzVHzIY9J
	dc90q/69hp3+G4PWT1rwRr2TRMSTOi5taAryJ7G4T
X-Gm-Gg: AZFdTZd+MskhZOqGih3LZHE3m8eqY/0vvgXjPskb6THenNmUKpQp072+gIaEdOfGF/z
	9CjkczmKkEfEkHLQGm1Du9ESxEEmSDBaYStR7hpOI4BrXisDDmgaS1i+EgZgFH6Ywuegsxr7fvU
	KZmiMO9hVSHPTgnRXcT1fl2je14aQ3Imp+iaDWOYP4HAm4DTdcsXVPQcJOCpWeKs7J50LZZ5PNW
	q1C62+EDQCDCRfHRMoMg0H3JcnQXrF5dV0XZCKB6AXkfR4h3YeI3V68NiRd9DEn/obbIUziFtYO
	iSOk2y4p18n+qvA6k1ua195J4fFr0IzcjSk/31Yjrg2y1s8zup7CKUe1IHyHDQBPuKuIuRtjCZd
	ygBGUvXj0CFGKVQcFdE3ioEaZnhkoAfNEMoejoiHjShUOyivDUSFrElKkan6OFNH9OSlP1gXCtv
	iIaNCZT8dwNQ==
X-Received: by 2002:ac8:5745:0:b0:55c:9b4f:f362 with SMTP id
 d75a77b69052e-56050afbfc2mr112122311cf.34.1797621494909; Fri, 18 Dec 2026
 11:18:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:14 -0800
In-Reply-To: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:14 -0800
X-Gm-Features: Aa3M54oD_MEF_KypbZcDuRHmnews3ebuJc6cIQ62IbaRLQL_U-AKsxtxETshKUw
Message-ID: <CAC0gqY7L7gdig6O6kkDFXjRk1aV6Do4TwJd+Kvm4=YArxmHSJQ@mail.gmail.com>
Subject: Re: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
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

On Fri, Dec 18, 2026 at 19:28:19 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	int val, ret;
> +
> +	connector = connector_item_to_vkms_configfs_connector(item);
> +
> +	ret = kstrtouint(page, 10, &val);

`val` should be `unsigned int` here to match `kstrtouint()` and avoid
`-Wpointer-sign` warnings. Also, reusing the shared type-validation
helper suggested on patch 29 avoids duplicating the connector type switch
list here.

Thanks,
Mark
