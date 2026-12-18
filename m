Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621426;
	b=SEe7XG4U7x8mj4SlOBCMUHLsHOCv3wUaj2CBVF5vXNNQihnMLPo8ad8wViIHgof/O3iJ
	 T0eSVPlIIOfIcmuf+EjP5klTIB+hEHeS2kfwSrBps4oXO136+neyrvR375kd5xp/Hgkbj
	 yU09FoT9jVEnW9Xk6WuLEfP9gJa+23aEvkyVdni1l8qHO/1tN8liYovaNkOQ7VHNowFj0
	 GdWYES7aLYC9/bRaOnMejY24XtZP8bDMDowAOoERISP5yKgXQk7ZYGIdReF0Z9kMRLNb+
	 zN4NIMinqDc7+fFK37lVG5yeumxc6weMbu+7a2lVYgbciW7duKP4iOLO/k/QBgKuexQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
	b=L6VU0UK/xzIGcv7bv3oBvwU4u+Ca21bZQRQCNBcnnee2b2zEA4QzIkFcp3j4q2RXfmqp
	 yBmW7IaQu3X3A2RFQ6ee6yGVC4uzCA+4rD3VLQ/PuyF2lpIKi+BusjYxNoEaJjpwyfsVv
	 U5UA8uJnuPvOFT3ezQsu58U+rf3Gdbi4dfHjNEzIMraei7kWlwRR5cupR7nHfoG1TnsVs
	 S1QecOxW/jJhSGXvA6wzIdb+B/R6KLGGC1GRboDB95CKeRZHV96CIEmV6mS8hsqgmIXkO
	 Tq2WKrhZ11qcYjpn66U6rltaBaqoGeSMgUsCcTGBWfKSgwY6CotNFbuWR/QnQdKGyWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuCdquLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88949606A332
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88949606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuCdquLf
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5569551d19dso9303311cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621426; cv=none;
        d=google.com; s=arc-20260327;
        b=fnmHQMHlEs8qO2aqLoUgzjzWGcDqeQNqV49dEyX3ZVjE7+xOUuGvstMEL7+2R19Kyr
         7uJNHikqicuW3BsWTNofN2ssIsnKEMkSZn0cgQV+gmALzYAHWwZDUY8LWU+JhnQtiMN7
         aCpid35g0BngZx8Z0SpXsdiT7wqRoAylFCvkSeCkAko9r5l7T9wCrZDS4GRlCG3R3ps6
         FV1FuWUOpen21ptM0eUxJzx+cseziNrLe1PoCIiXMmr8Gycn/IoyWWKklCH245DbmjQC
         YGime63T65SyES0lGgL87C2yX/bVqI70nOKwPhsgCGVdBpt+su01psL5kYCujcdRBBUv
         IE6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        fh=+rACVF8CIQnERqFOTOL53LFLrxSD0R3uTt7QYVJjVCI=;
        b=iSx+P3S4FxeKmRTSMy7wTF7b3aYZaD1EfJiqNGB6JDnxCk73xciJdwcxU22Nr6Plpw
         n5avB987rSikn7JClM2T1gLHW56QrlYERCVvd/b3MpWUXr8kRoWk1nCu3u4+WN7HnPlx
         bBfrEqnVjPDxid6w6OaU4OFzzUu0ymf3fpyj7rUnZEY2q/q/vz7qQN5hcG2Dyn1KFjCS
         EBOApPKm+SyfmEkyL9oPYnv8QKm3tkaOdXqDlyDT2dcQaq06Zg7IG+KF5bAjxA+5fvLR
         W43HsltNUlgvM/gHoe+Ydh4nMdI6wpaSUcz2mkYKxa9naAleWU1ajtG/dafPQyGN/aPW
         LiiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621426; x=1798226226; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=LuCdquLfsWCKxVzzI7V3BWaSfwGHc1xko0exMaDw6Gww+p41LgR6PFp/2QjR52+3u+
         5Sx8/Vdn2YvA4WDYJrnPUteZIadxCiMvcriG8KUORwBNHBX2w0gSk/RdGh5iFLCdkzoB
         PjTbiQ6K6y3/w7YfC3XmRX88IqBUQr3G35gutIhlGbNrhBnHUDSl0yzweqtA0rbeblgZ
         nAHCanKGEwWb4z8eJ3s7KaEjXg3gO/NN73aoU/ou+PVoIVKbAQdR5+MKdBW3sISkofo7
         pBpT9as2A2Uqi5vIBhHveAeuf0zo/nuDj3Hp/lsDdaB1oXb37wHPRVVjzlI7UeEykFG4
         GaOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621426; x=1798226226;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=qObFvgMRfNqZ93s1v7S7rS4mhsskxvXVOK3fr99c4dnnioJj7hhcQIqQRdB71CSfwG
         7iVI72V8PRJ9vhopICNWaK5t4Dqkn+G6FvQeRhNM79DgloQE3jEexer2qYKnKyK9Qr2O
         wi/+a5vN1mCM8wkOzR1gssQtZTHC8AUYS1i/1DqfKPPhpEac02fIECkrG1cv51leTcxi
         K+VlBFx3CNsf7etMPK0wYIacuJQGf3uobW4R+Gx/1MklXzKnZkt5M4ETOFUYSwMyjgTW
         QGqSAowXibYTnMveSrcOC1qd3rQLD0BkYzCmG4OJThkCvv0+5Z7sHbSXyqCry0xmT4D4
         k+JA==
X-Forwarded-Encrypted: i=1; AL+hErHlw39tYmXCpD7N9GUWeWikAOeYmH0O6Cru4AQiHZ4OdfUzQfdBbDI7w2qk3o59r+ko9xX66AkMgvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGZv8MV3MACascrShqP4q0fNO/2OMwXZVZv9BkvO1bgSDhc3d
	ZPZyaB9wI2TA5K8iIR8pZuVQP+nrznyv/npQ0svGZosQJC/kPOPAh/FMdqHM6U3JDNohB5zj1+l
	cry+E3rRNL4NH+unG+YgwYu71pA8QT17uYu7mDoVo
X-Gm-Gg: AZFdTZdV1jLey3XTCTYw8VnRDn7beTdgJOHOk2XgWexvYMPwR9S+Wr/12U1pnMbTNBi
	bKmM7LA/Ta9b6Cd7CSrUYHeftaBhv/yECl7agt8tqIWn4qJROhbOdBpsZ/4Qt8XQzqNL7j1/W+l
	u7krCtYP21gwGgZj9I8jh61XC4HiGVR58AcNLIhDLsl0kDGJgE3nBrW3E9e0//EsTz8krUOGthR
	4lG5ITl5pCWm28jvLu/AIbSADKII9Nk8zX5hHkhhP6VaezUeGiPvFp8JtzEtYN5PoosqUn2hOG/
	ZaBHWHBx/K2hKnN+qgabL0sTXnPl1qHUDN3IZXu9VCzFENpUf9J63h1Q7KaTMDfMejxGelnfN6y
	U62lbAvtCUaiS8Fw5bsW+q+QWBf9p5s/rgi8sqdj3qC9v7mabP+GKgsH9Bv53ow7hmO5hnKvwPw
	K/D+KyqmWXYA==
X-Received: by 2002:a05:622a:e4c1:10b0:55f:117d:9988 with SMTP id
 d75a77b69052e-5606691dfedmr12729721cf.16.1797621424981; Fri, 18 Dec 2026
 11:17:04 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:04 -0800
In-Reply-To: <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:04 -0800
X-Gm-Features: Aa3M54pD6vcOicJbo3SJ7qOtF7piBEhtFBuWOJFOo4-q9diBOdyyStSZHqBk2JU
Message-ID: <CAC0gqY5vF5vCBtGDaNnaa-QWGtNhK-on+-X_mpVz91WPOfq6uQ@mail.gmail.com>
Subject: Re: [PATCH v8 19/42] drm/vkms: Introduce config for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:08 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, const char *callback(unsigned int))
> ...
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				      drm_get_color_encoding_name);

Passing `const char *(enum drm_color_encoding)` as
`const char *(*)(unsigned int)` fails Clang builds with
`-Werror=incompatible-function-pointer-types-strict` and relies on
`__nocfi` to bypass kCFI (`CONFIG_CFI_CLANG`), which Android GKI kernels
enable. Turning `show_bitfield` into a small macro (or 1-line typed
wrappers) removes both `__nocfi` and the indirect call cleanly.

Two other things in this patch:
- vkms_config_valid_plane_color_encoding() does not reject unknown upper
  bits or check `default_color_encoding < DRM_COLOR_ENCODING_MAX` before
  `BIT(...)` (potential shift UB, and vkms_config_show() passes an
  unchecked default to drm_get_color_encoding_name() when supported == 0).
- vkms_plane_init() still ignores the return value of
  drm_plane_create_color_properties().

Thanks,
Mark
