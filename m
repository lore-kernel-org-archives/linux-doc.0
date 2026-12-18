Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621423;
	b=FvKNS7CGHI0uC9R42vLkNzMj3D/EvN5GelfZahdabMX86OD3NJNYsOPzF8W4+b31bKgO
	 gv2OGXunxVsBAhUib/Gy+xGnxI76I+cnAeBiVo4I2ytKp2MPK5ORRbASFAYs7xrFs8ZuC
	 xG49qyHGlCudR0B9u3JjspvxDmpxf5jvx8er25af2wg3pU7E1+WBc0BQWHn/jPZg2uHkp
	 LiSd9msV9PXysATZK1aBJoou1pAps7h/AbCSzaJZ1br0REyMDiejwRYfoWDdfpoGCmCPI
	 NOuQdEwenIa4AmqeZhop+Nt8XhZ6nZvLBAOJWwrAVVEVGOmt+g7Eg6ZS6D1El9or6wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
	b=Mu3aCvZ/GPeGpklVBTZ6TAb7Q6VSnTpDEOQI393RbrmQX1jvKmq0Pi3CXe2v2bIq/RF+
	 9YouHo3mpaEVDIB/3jCadQqohsM2orFGR3rkkvbnt41G53UVdbAlVIt59xgTV4fHAog+1
	 KowmHG3uS4tqdDEE5X0mVJXfq8/8H1NFSuBTWuM0KIiMa012mxpuOYRyUrPvNSB6FpC/Z
	 cVTxtK1WIO20QbzKorANYeBRb+Sq2qW0BmAJnCZI5QbTmOsodzsj7IUtW9MCNpVu5NbnE
	 Q3desFX2bnLKyf6l/Tjp6Rsd3v2isCSPcrR9WL185MrFL4Zrgh0SBnhj1Ki2kkx7SIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yg37MBm1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFC0606A339
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFC0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yg37MBm1
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so306203485a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621422; cv=none;
        d=google.com; s=arc-20260327;
        b=SANB1zh6pC7cO9EIA/2oqKU0Ry0vdCtnD2Jfb8PG/CKkoPSJ4f8Iy9X1Bvm/nXCvsw
         kR8xe17NLMZym1qaAcqvbEbSopZ0MfaKDj6b2d2Kivvuy7i7z/95X9TyTOx/wN9hEGtu
         MYs2Rz85TiCntNwUnbBBMK7uHt6gjWkuv8NQcvi3lIHF+YqiP5YGymqzpmeY8+0HLUiz
         x/I2+wRwrOI1azLRVgzIQYk4zRi/WyhVKuPMPNLbeQvd51HgT2k8IozyryAYT9UFtC2M
         XkGi8oJBbXVjD1/VbJqi02epK6us6Ao+RztBYt998H6+hIdOMRizp3sq6karN5J9uBVE
         hZmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        fh=pfo+xXL1/3X3soOoz7ARRCQ/7qbs7N1xnyWfkAXTwXA=;
        b=f2LZNX8yGhJDGDMkOYIxjzcG52kheN9qJHQlyVZ/Q9Ng6G0dtSuTviQ4tqzdJQzLsR
         mNmWv1WuSuacexAIKdk4Gqr5OOfmmzOlZkG9Jyhfn+hsOzI664ZM4on3XJCvdaDOvnqe
         N4tTLk9zVXYCYWqj1K8k5kEyQW4xCbUb9BK3DJ77zmW6cGxQi8sQt+iHTMLJgc+zneZ7
         IorUCc9gFx4rvE6R3jR4rzrHNwYqu4wlLYslmsh4mtJdWj7fTDXRsxkl7e2FQ5LNGiFK
         R6cSrRYm2LlNXUv2t5/2PBDVI2s8rzCe7sHjCUoQeKRgjqCXoGDwifUtRd6ZTwG2qxC5
         VHTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621422; x=1798226222; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=Yg37MBm1knhCEAn4bdgTGkyZnY0WZtb0gG6yu1BzYtGNcSuyOolWtqYxGjqpmanglp
         UXPbuoDbLp22lu72XNTByTJ0FCKHDa6QHnqInTaYPj81WVw36gWU58i4M9l3c65Ldd+X
         3DpdEasSFQwOCjbPNDxdfhC+V3DJ42EHhMeH8eA+baxPtTEwcOSf5Ea9kyNSZyF583gz
         OnUuWW6n+a7pJRi6x0zbSd8ecvEkP3RdX6N7oz38tDfYPBRiuhKcZkreIX+ZWGSQyXau
         eCZcDJG42zN1ZslqCrN18cFssJ4aSsIf17TTTHq9U3JnCICSZsaXbqX0qOyOnK9Hoc02
         JJ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621422; x=1798226222;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=2G/Pkxgxp8swXnaqUDLrjdpYjCHYjsdFRuK5jopH+QZmgWivUc4+pLqvwOgxTMwfA5
         0+SmnommiHc1IGTWYrxtudkzAEtuuzwsR1/4go5URdOXCbZ4iPvEnOJmAQaSvb9xF3DX
         qvluhY6Kt63s16aLw6GxgM6xQ0QnYzDi6gbQC0fa7tgbTAONaqVUQX8/tuBwicugJB8a
         0fWN+5ZhEhBOTY3TcKSrYhzr3sVAaUqvdSxa8zhPyuHjOEJYbILGXY7uExRXolZWt0Al
         9A74RcVQgTMeG8y9gGdQWGn+0Ld0KrSatKm5Gll6djP8m3bTkndGIiUHlGXTI3Uvf9gF
         YE8A==
X-Forwarded-Encrypted: i=1; AL+hErGlCXkZkk00RPEuUO7ICXizjynDLt1F4tj9iAjYz7Wr8NfiNzvLKgDWcP+7sN3R8lRxSDmSovYFLPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy5j2XjgabkKuTAB367yeP4ODpi/BPhb/lbtK4eiimg3ssl6Ti
	H93J9MphUa0iG0Fnp2iRUlN9byezAwc5H4CbF9lSFuCJ92wj0MJp2rAGvDP5BE1aikLO/MmDvPa
	6SOiVHEM3s/jng+2r8wWUJTV78/7nD5xuU2idwjog
X-Gm-Gg: AZFdTZfNhGZPGNHe2q09PwpTkTXMSUVVzF3nqqYilohdiWBsru4seNrxNoPLO9dNmji
	BL1s3ibAFpTwIp/luMmdeth5osC6lWEu/VwVX/0uEC3/YO+UBuiSUpOPfBef6GbpKWkj47RMMCJ
	MVmbOt7FfBbF1XWo/pMCJGlWBxeKJFXQtcGz2xWzY3oOpFjUYq0u9mnFr19EuJgtgFXAR2/j4PC
	PmgGh6TVJkOs79iZaRLSIQZHtbEAHBfZRXSk+QJ5CzJoepxaX6hWKi7Rmypngy11l6MUK4O7R5p
	HqHCWsLSm2/IiC80SOQ3Q70rABy0rwdkqGl0lFOAbs+YXA6PjUO2oO6xNII13tbVJNm3tYzKj0S
	2efOvRXJzbMCiis9DDqZjmvWov12194Ya7Lc5d3aDqwT/3myTexNyxd1ym5Brp6MJAPLIs2rugJ
	6p5y6bkxYHSg==
X-Received: by 2002:a05:620a:5414:20b0:949:7270:b95 with SMTP id
 af79cd13be357-94f122e6a56mr875994785a.32.1797621421201; Fri, 18 Dec 2026
 11:17:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:00 -0800
In-Reply-To: <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:00 -0800
X-Gm-Features: Aa3M54ok61vrUZG0-zPqZjv7vzkn1FqbfAKwTe1vK4tMr5U1kjrmdnaFNZr33dU
Message-ID: <CAC0gqY6TGavF34DOXcN=aEruRKak6juW-3w2w20rEBpeEUcWnA@mail.gmail.com>
Subject: Re: [PATCH v8 18/42] drm/vkms: Introduce configfs for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:07 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	ret = kstrtouint(page, 0, &val);

Because base 0 accepts leading-zero octal (for instance, `"010"` -> 8)
while Documentation/ABI/testing/configfs-vkms says decimal or 0x hex, it
is worth either mentioning base 0 in the ABI doc or handling decimal vs
`0x` explicitly. Also, configfs-vkms documents decimal read-back for
`supported_rotations` and could state the same for `default_rotation`.

Nit: the `*_show()` callbacks here (and in patches 20, 22, 27, 30, 34, 36,
40, 42) use `sprintf()`, while the v4 changelog mentions `sysfs_emit()`.

Thanks,
Mark
