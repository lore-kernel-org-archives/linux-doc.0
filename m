Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621370;
	b=aSgbz6Cg3Dv4kJAAzImD+SWunzidMTy4d+eMZ8oLLdxtF4IRLQrTxPlJoUCVQxxbzyzx
	 b6Ou/GVNtktcGXZO1zUU30KBwoviXawnjd6OkJfkIiefq8FEH+aL/Cwul4LMdTtxOOYEt
	 HsxPCKa3u6WbrPpvj4JUrajMx4F3T5QuzcFuWVgTZoMZ7+Ds7g+/rnwn8w8B2vbHCoosB
	 Duh5Dkkeeh6Qyp+HH0aeNvmqmolSTQ6J3yhQgdH8zcS3tNjLWmfi042hrbB/XlDV3ukmo
	 Jd2b6405SunuPjU04WBaWwPNrtbtpn0JhubdzAEZ3O486SNnF++XpQ99V4yb5Vv6qKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
	b=xzYaVpoBHuEgQBZRzvfi1tXD7bMYanJfAtrGiPvbY9LeZlkFaCCraxJG4xhwjpMNhH1I
	 kt/i5dTk2YGq6Y9T3xVMUgn9zltsm7vYG0n17F8jBrCAM+WnY64OnGRmIjQqMfRsH1/h5
	 yXFvnNNkgGbXoarFju7Z9RTz7gaf5Dymry5bVY2SgITrhG1tSBjttFQD8P+6Sx+hr0vi1
	 FI2D8yJbgvOr96EEU2GJVSCuslv/ZM0zhjPKOrEIB6meGb3JuT/Wfj2DjixfXOG06dNb0
	 7S39tsz4qkIU+HzA+UKtAuD4WsW0nt/a2W1yAP6gF3t5qnlWB25D02ssseP6YC+mR4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fHPRluas;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DA7606A33A
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0DA7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fHPRluas
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603d476bc8so25832031cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621368; cv=none;
        d=google.com; s=arc-20260327;
        b=kIBvNnkHvGrTPWKwAQC4cjBkmJFUYI97IQKQfS5Z+ZP7xjEju5Q1JiolhZp3PsC5/Y
         QTr6lN6ktmaYgTfKW6jcMhG0s3yy011zn9vg6HNPGWOwd3trwUNuoo18W6rQ/PzG1g9/
         q4Jru+s/HyBgJ7cfdnvK+zjQAWDhpRyna+OXPHqJohXAcIDSXn61DD9iETKIXqG3d2FG
         3dcooK0X9ESQaplxjJ5CvnnS3R2GL3yP/lUnkH1N5qp8g1e6RAjHedQy2fio3MHSI8nD
         Yd3KkQYLj3YZSVQyaQtw4/vYS7D+EfsA6lBYYqb0vu6Wp8kFXzyfn9yukDLy1LLE4yIp
         Xi8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        fh=X4qpDMXe+yFi4olhCLdrQK/TfESFk6k7Qn5bUpZX4pU=;
        b=pKSAgaBwGnMXJybzDm7GVv1Z0eIm/GyUKu55eLYYzG0Kv5E4/hpIbyydz5zY8m4v6y
         zVNBcRc5tmXBnzTizdr0582E2azG5a29yzEFVL2awjCDHqFQCds93jBleIybcfHWElyp
         Wt+HSJlcsxjpNAR7wGq3Curki+8S5KOrw1k4nwx9YDgFVLnvLlx3j09PoGbBEwUXrKCp
         3kf4kl1FwvlvUkHgGz+cUIEMnxK6jqOFaL+u9qbua7NpnZwfe6NwNQ+VQPb/NVhTlKE+
         bwy2vUzxlEx9Vur5nP/FvKrT8gu6U1CXIsD0Q+135T3khe91WHKwG/iIGRDIBZP3QfQn
         dmQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621368; x=1798226168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=fHPRluasqXDCRFLqCnCR1nh3IWaZkGHAz3lIhPwYtKcl89d3GzVQWQCcZEMjxkwRCB
         zY3KqKR2vQrGhCP8dehVwBpd5dqDu9SLv8g6HqacAtd6FP0GUY8p9RhAdTL1Kw22eZj9
         H8VCz0S94BIgxmhQfUkYGNBungcYAetZYfWa/sWWepWrjcU1HMCboe94dXR6mUcJhVQF
         58ZUz9STbXvHVCL4fFO9S/Zd8wFURL82x90DLQPQlJj23a5h9A0K8SJqdKDXrGt42O/P
         LIS5B0OGk7viCnBuODC7YTFkPL9o81AdK+bveoTkzRwOfxurIp60GrLg0gc0Rkcg+GzJ
         g+zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621368; x=1798226168;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=xqgKspV6YWXPMvUjux+eQxl8PETqG2Q6dt4lzOsj7EG6CJKFZX/v8DlQXUdH0CKHBp
         gJs18fYL0z35JGSWYYinWFxSPCmI1wzQ1zogU22mpPPW8FN/a9aKArQO6Zn4rSrsN3h3
         SmULyV4W8ut3y3KjOOg8ddDXM1ZCSzeNm6FeZ7cT/GvhCaVvXcWyZ4FTN+VruINR9aAp
         WzVVx2ucf9jF8FgFpnTfmLMUWhiBzA+5SikYAkapfD1mzZzmGarCNsEGAl10vMZrgvq0
         WEFtUP4n4O3M9NBsnb9JBWMxSNaOnv4hHlpWeu/Fc6FWMV4QLnuXxvayvabQsqRmR/HA
         +UKA==
X-Forwarded-Encrypted: i=1; AL+hErEwZ/0l0to4KO8uJdZGRrDKRGCZmu6yZF9mCjaD97NemDXg9GCyV4CZOyTNguTHr5cOLGrZIMV4tIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAQT2YKey6gfpaIbCJSVOjZ3+Tz16OA4sR2vpD/NTNZ/bSQxKo
	/WxcXHPp9JgvkUkZTIgLplRfFNX60NiJS9JXEuKcUI0cNF1usIPD9zjyX5Dzpw9STCD0s5kS4te
	fvUEsXlRFqwlDrLYqa5hU5qg9y7rSxCU/igTPjU4m
X-Gm-Gg: AZFdTZd4NoYSvZAEeMZ/Eep9XrPMAsaCtQvm6ZPtqT816Lo+HhoKHu0dYn9WVpcQDZw
	VcU5IaFVzV0+5aWqvjCYdoRJ3nbrOEhOhzBkbboswb9b5m/Nz+YzeTodyIABQNgIbAwsiALCqus
	EEg55BWOKFPxVqp2FjSv1yuac/5vWeSkfenVRtb98XMpye4TZZLAy9FIGNJcldpbtpS+NfyHUxb
	S/woUrRdLClyg38L1YfNwF2XXKuODqF8DbU3i7tmIGAvdKoOzPKwIsH506i8FBId37YtJ/mPgcd
	RXlUuPV14Hd3uwJUPhRy7YPs7s6GTi2PiEH3PmA3ax++PrfyO6j1sRTE+P9u5hX8XkeTG4ez8O0
	v2rA4o4Sg9YrEymRurb9zjtODabElHM1uijWdYqjgYKpo3xqoCPFa4sV9nGAHWqKA7/BMEmkdZY
	cERo2cpwIKyw==
X-Received: by 2002:a05:622a:2b43:b0:560:50a5:eaaf with SMTP id
 d75a77b69052e-5605d08a563mr57492871cf.66.1797621367711; Fri, 18 Dec 2026
 11:16:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:06 -0800
X-Gm-Features: Aa3M54pD5ngL0I_ot2nzj1WRoYRv1-DYbL8TKXgNa9MmgfPuBEeBP2YIw9BYKow
Message-ID: <CAC0gqY7m5hYruz7PW=z_rcQKCxy+k8A2OUiXimvZP-c35OPWDQ@mail.gmail.com>
Subject: Re: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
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

On Fri, Dec 18, 2026 at 19:27:57 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Export drm_get_colorspace_name so it could be used by VKMS

The declaration is already in include/drm/drm_connector.h, so adding
EXPORT_SYMBOL here is all that is needed.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
