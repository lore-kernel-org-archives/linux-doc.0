Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621541;
	b=ZvPKSsoHni4HFCpInpCWrfwONHYFXIurnhtqYCGAssl+QEX7rh9Svcd6J0U6jn0WMCS0
	 pvBuQlgY15zFoS2mtqVchNBGyWQfxxd5Nkg6lnoZNqyA4l4ncfFKJ5Uk7H4MYrcep+zYe
	 oIKGFpUrOI4LOtkEbWzw6Lip64adwNDr9rDWXaAJRk5o27NPNWTlNuqTdYm0HepKdV78D
	 rxYTfC4+S09q1UG1g0viyCXbu2z+r6DeRwn2q1iV4djs3McJoy1T2Smm3ZbKwiWMGn9WN
	 FKHFWphmamLaWJBZsXTcWDCx3fiVns0GQlPD2KFaQSbnMpAzd65zu8IlHZYSNJ1PCCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
	b=d7XcdN5nte6B6IaApbiqVUaVFDPdNDXQO56sxQDLIDCZvPWceZhJJwtFnEwuq/SNZmcJ
	 Y5raFcMqR+ThBKO1AYVfPJMU+PBqBCtgeIqkZ4w9O9rC4wkch4TdrGyvWn3gXfFAeAHCc
	 05DkkcHaP7SovGtnki9LBZAk6aiY3/FBschOEUGhJ0T1fpqLBkLrnuGx42r6GdW66vNmB
	 +QFRkplfZLCOpTHWzi6nSOuHsm8tV5sBsPQdr5+01KILvUgivIGZY+mbTJNJ6O0lOJup0
	 4fp7BsKwA2Y0e+OsfC1tcH6LqY13Ux4/EY/ephuojunhzpojvCQVTG5dntjre1satng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJN5pC9a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6682606A687
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6682606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJN5pC9a
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644b28706so26281361cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621540; cv=none;
        d=google.com; s=arc-20260327;
        b=NIABOkEvc1dATNDuf0+Lty6KX57DetKlhYvAKcf1XzoHiS/gZxAgA9SIkcENXZBVYs
         aa2j+IVjrqAdB05ln+DJM2s1yXHMixMCkYAq1p2XMZQLJ4TEBFm8pqLCUwxi4NAC5qFa
         NCH0yq2S2MVP+CyTZAM7r7Wc1lpi4cWTzgtRKPQC1VIArbhx4N0unT/OVgw0Cpg+meRk
         Bi1D7SyI0P8OP5zVZwqnjDC9EMeQ9axvNLKKtZ0Ea4g5n4E6j/mx77riV6NbvBC7HoCt
         WRSsqA5mT35pOuPXWb79tSyGTdevepIGE+5em2dsWplL5FXebkbgjC+LwxjpVYOSZvTt
         m3vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        fh=EQBIIke4D7UtScK5rswcxsepSC1Ti1UHNH5LowIuzWc=;
        b=oPVMGrZmbcjctfe8cZFebixySNziqnLuJzwV57OcL+54NaoOAuj1x/6Eyht1ki4Zyd
         jszYiHh+gN/cn0dm2oly4PD3moyD4zhuF0v+vyP6ul+VoFZBec4pT+Pw2xMnk54CXQ2Q
         VUR0sJDWOpmFXZKQRREGBkzuXLu55Hw/pfGRNonapVrespT8z1rmAJPQ1sKrl74UxJi+
         XVl1L6tHh8YZ5oLHiqqOLrlWZmbWj4WaxJaClNgVUPi8njjx5Cx/3gtGdJ5gxbuV5U8X
         1rhIlxIgg40mFsfrkcbQViUUeokZojQV1ia4RAJ1qJTVnuRamZf/Id1Z0M8MeLWvvk0+
         zwqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621540; x=1798226340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=JJN5pC9aMtjRMXGM+OY6IxC01KnLeaFg4Tbdp7D40JbLjEbu6+p9TRnTDijUf0MiBM
         skmxAv//ZeS/GJtNnnYGb6kkiw/byM0071xFh3TukP0ckbbmOPl052DSqR03asxVlfXc
         XPZmWyNl+TMc79yD+Hep2bvQ/xGOez1HxuNvHAgTe0npLzIGHDzJrINm8o6wiM2tTMnh
         o+f0W6qA3mkvB/sq3Mazo/5bYnzDbbZQODUIbWIrwg1RQId5JCXJf3VuVgTAN6Kghx0Q
         iTVFUnLFz575T6BnVrFrv+DqvlCstL2sJufRdmxY35SZQLFrlSVsHJ3t2HTUtfD6TfhB
         zF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621540; x=1798226340;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=KTEhxTBrc7GPZUxYjy9dcFbvtCq3da7iZ0OP+LNc4OEzTueBE9QbZ8M1jna7JHN6WF
         BuSIaugWT8LER6QvN4ctFbOvYB1NyhBA50Z0Psnm+6aERlLOgqQv0kwonlwUb5ZMWWnt
         XgLvGlYnlyw6GmCJy5mf1cbeo+15oq1T4f79/YcB8gGiUhEWqjWXAvyh9+mZc4XeDcXd
         zbaSEHs9dtBEo2K2ZbxdTB4mFRnsxeREgEibR70YRXflO/0WcBDJuAD3GFFNu3QYWPW2
         hZy+umtY75mZe+N6N+YRDtJYfgVcdGfvaFrFyhm2brZMkbHtri/CVCVm3bsbV9gbh9Jq
         fMLg==
X-Forwarded-Encrypted: i=1; AL+hErEBwBn7BKS61XAPA0uUHM8Q7I8NYgHoJPGBkC8kFsMFA3sl8MYulhGx9kNf48pDIy0WrX0/hTXPTck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFRmZg2ykfVS0nMxFbZH+qMEgCjm4f3zyMZ9ohRafu3gUs2JsO
	BCKt3p+mrsYSIkUNo/+vudGm4kDfAEQ57scEPk9CvZKHdqyqsSK5vMaUPLo2IL1JnxNGgzK99v2
	TsKVQkh+2DO709cj5Z6l4pMbtrmjVRPLV4M7Ln2Vh
X-Gm-Gg: AZFdTZf1DVk6DXVEOcZOpqzS6bD03uoICxlfyLjUnEVKAqGn0uK7WXDn9TxNA9oqde9
	+BI8+42pBb8O4mDSl2SqIwsOjK6BXVyrSOlJ6zp8UtV1NU6hiKQl2ci7+qsEJGW8GlPV6/q9ych
	A3JQubCx0/m2N4vU+DaySb14lwDL9zxgUdnR8RakadgWwIcz0vXphDy2h+xShHaMg2KU8t9+4s5
	avuZwt2twJTecPmqi2hHiHvvJ88KT5pJD6YYCsGz73C315u4MUkJ1WYQvrJ+lk1STIGzAUhoLDr
	985COVxlSOJPbB8vqpMajKE4XaFtpKx+Xjvc5cIFa7kt3Bg6LvbH8ODv6WO1ybefvwUe30yE21l
	GC2EUPcjXoQHOp4+T6ko1BJcnqyJwzJ8+sfLCsjEVMsUg5iK6tPm3iH5mgHGtXXVmy110vOxcrS
	rjQO/eAkLTyQ==
X-Received: by 2002:a05:622a:5448:b0:560:513b:454e with SMTP id
 d75a77b69052e-560513b48a6mr103046031cf.5.1797621538865; Fri, 18 Dec 2026
 11:18:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:58 -0800
X-Gm-Features: Aa3M54peKigPpTfkHMEe7tb8qsbQKG7uey2T6uZ3R6jgfsGtR3E-8oxkStwRekU
Message-ID: <CAC0gqY7Ds86a6KEbz8zK0k7Bjtn=U_X_RitA-D8cpoOZfznYcQ@mail.gmail.com>
Subject: Re: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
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

On Fri, Dec 18, 2026 at 19:28:31 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce configfs for dynamic connector creation")

As on patches 02, 12, and 40, please drop this intra-series Fixes tag
after Signed-off-by.

> +	Creating a link that forms a parent cycle (A becoming the
> +	parent of B while B is already the parent of A) is accepted,
> +	but such a cycle is rejected when the device is enabled,
> +	during configuration validation (-EINVAL).

This contradicts `connector_parent_connector_allow_link()` below, which
calls `vkms_config_connector_parent_cycle()` and rejects self-links and
parent cycles immediately with `-EINVAL` (the comment in patch 41's
`vkms_config_destroy_connector()` says the same). Please update the ABI
doc (and patch 41's comment) to reflect the link-time `-EINVAL` check.

One more edge case: `allow_link` and `port_id_store` return `-EBUSY` while
a connector is enabled, whereas ConfigFS `drop_link()` returns `void` and
detaches `parent` on live connectors. After that, the live DRM `PATH`
property still points at the old root ID while `valid_connector_parents()`
allows disabling or removing the parent. Documenting that `drop_link()`
limitation in `configfs-vkms` (or updating/clearing `PATH` on detach) would
keep userspace expectations clear.

Thanks,
Mark
