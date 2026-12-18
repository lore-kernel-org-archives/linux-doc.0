Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621501;
	b=bEiL6oip0jFiOgfJ4gVeLhxoJFUqNjs8p+bKwPVxrrdYBGXO8To01eUgE07u6CC2tavL
	 AlGQs775iQRohxX+Jql4l3pe8c7bbfTHGYWOHXA3xCTgeRpFsPeg5xrLyNy8h+An1GgaJ
	 lMDt2vlpI7KOBt9bLDGicj068hygPF8lvkSk4mHuXpo/Ji+z5dNYGNCcEgtkQ46Y9GG1r
	 czBp0oqicOS9qeyZPkYEB/tbcP7Q+UjZ7eDVdWyqiPQl/27lNccS+/2SEpFhJFaKNWoVX
	 12/I5KM7RlIS1dleVPVlOkI9ALBCRnvHfOnaBqgQuk1ZGAtp8BJmBECD6QF+IUPTa/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
	b=vDH517nlaANuRA4N6VttlwFDLJ/iLFonan7+tV9iCHdIe/CW3lk7yFk5ZUEGcmq2bY8d
	 ubykC8PUI1SoBhgijTQvbf9q0LQE1Me4C9YhZfm8qAXMmeIeMYtNhqMdka0juU+hyBL+j
	 82Dlc9iu8VysXEXiRwTeWNrGc3tb/DJNKmS/yZ6pMHR4KR+MCN+nQelTWiDdf/l2S2hyt
	 MqOsWkW2txTipUwLClgJ9RvVe4UOBGSI2WCQSoxiHFFnjVhFTBSNGW0hDGd5fUYEtMVYl
	 hAe9Ky9c8n+IazEm0/vtxdSr9iNDnV1qaHxfc2y54vflND7KY4WKQll4uqcWz1wBslA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7RNqOKA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81C2606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7RNqOKA
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56030093250so33486681cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621500; cv=none;
        d=google.com; s=arc-20260327;
        b=pqJ2BXt44uFTL1S3ksvq3ZgAjEye5POHi5mYU1P1GvsDekxEJYamnJBtWdr93GGYjk
         M1cb5Z/aeI3lFTnMFa4g3OI5qM0Knt3T0JyVJ1gr+LwxHNpzgLoK8qSBEhUaq9I6lOcN
         x8jwdF2r9SVmGjXVa5QagPRAqqfW8thE4vIMllVHTAqTRdAk5ntI+XkT2ENfS1th3GWN
         xcNxOgTqY0GAeugg3yatjyrCC0/cjsjcPbmx68aMgxdYub6zr7ytmJNk1MPUPfJ8IXjl
         wOuOlM4PNWV0U8zeOdDDzuK5PvV39QMo6GUhy8fUtKwJ534cYVJGj5GawDlsFElUYH/i
         yXJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        fh=yvnZ40BhhZC2kS2eh7Ns1M+CR0D7O8UAA2LpM9vXd9g=;
        b=jYqUrmimV+QsQ6xRme+VAHf6HEM3clL88ani6U9p/1YJTtGCzQad5OQXFMbkXEusUV
         F+TF9muCugTW1Pag1LWM7bKZpF8aiGExf7I1XPfUNqFO/VqrVKjV8IJTj99Ti7yUdcAT
         8LNhYAFMo6RXMQToMEngioQTzQ1edO5c0yg1y5ny7chOQwTzxCuAskkFxi6C3wlyv71X
         hprldgYwvZzFnuuxxOrIIaNgG7e/7Obqn7rLlG1J9tlo/Rr6pV4uFMIARUr8u6DDGKRu
         XhvTzsFp18UPa88yk+ObunQY8ELFkRjAF9AL6m1Y3q9CBFiDumvzoF8gAJQdsoldtb3e
         0QCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621500; x=1798226300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=J7RNqOKA+G2/g7vtiatmpUvjlqM+zgUPTQvnUHG/5ukXgwKiSAFgKz9D70dvqoObks
         KFi/QZGoOxiAZXfAWbV4Ru3mBN2Smrc9Bc9tjjkDek8UOdHyaUO3FgRECbEMb8o8GEfe
         OWMMNVfgFLTPohWWShPeOjAHe9yuQgGu2nAcuLqX4Qxu2Zhr118kmmS6l5lombTB1nFE
         iFg2CZ4LiH5bmaiKpkTK98e9fYBoR2+Rx+TItv1L1SssvDMKWbcEgBh98m7M87P0Md76
         5AkRY5P7pPjFMNCrX/BYTUdAJDUhEFyHXovPWh+nBRJRexAUzZGe42RgcWu5hfBaaWiP
         dDdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621500; x=1798226300;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=2BBfE50Ic9QRnF4175fm2t7RUu3p6UroPMgHpO5yTMW5MNMrFL+gxwENJor8nvE865
         pzD6UEsmNAm8u+hHvIt/OaRJ3MbqT7SR2wlipzflQ1CIGPpu4/mOcOsNLKDRZzyMIxju
         4e2E4nf7rJVuogGiNvcwxH6dMhWaX0Gbc+R95UQd20dFVI7E2RcuqpITtvs3ZZpfxz+d
         8fsTWZisbrTJLVbv4CJ2x5MAq67CQbxrDtkkQC3jTtd+uu+Ef2ADvmcmoj/Rh7Nk1fwn
         fPlE5EAZUv3f+37NmTGrzWVGrAZMld6ZbPmRYbQ03Dppvh5C4hnzN1D6cvJ03AW/IL1L
         75zQ==
X-Forwarded-Encrypted: i=1; AL+hErHDo28si/BWLtD0XekBGaVpWwf6/K5oL/1wYkdkyKQPByuNoD5/molmh3gZovskhIuj7zzQwZdsPlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn2khgv7f1PxNZTd5FLQ/FnYVpdwqE7K4Dz4Lh4r7rguwPkWXB
	D1q1maq1lD9T800zDjbkIVnR2a7GGM+W3Sg7pUSAI00IV9/yNwsds+yRF9mpk7O8zu4GxcYssRW
	EY2lKgrhrs8fb0ug6lOHmnuutU/ppzLl3wQzr8LB6
X-Gm-Gg: AZFdTZeowoi56prX+iYzXNmbpHdViWiS8EbIlapRroF2TYlQBJCLFYIqVT8fp+u67xb
	XXBQ4fktxYuQQ6Rxby8aubhjU2W7RIr8DFhJJb4srA3Cu5qscPEfztIPY+x8QRGkaCCIHi1ICIR
	7a+SE6sAyGWJ0cQe15h6GXUqD3idJqPh+zIGmiVHXE1EC3/LmqQ9eP8GuTHE4HUN/NVuorR0oRC
	Qvv7hAd7in3KXYo9rdPWeLFgx6YT77ifLY2g85CZqJN1YPNg2PEBIS/pBc4Xl+MRUYnI2u7EdNW
	2slbWFVYRQpMnvjDszbRdOMo7xDvEa0TI1DaMz6sPqsbGe5BOlnz0wZpf2FPm6ycLRk+7isDME3
	0qkzfsrkBROT8WwfV7GImbfQyAHTU+dVLx+WxiTCi3kLZGMD77dPHh0IhsTRk3oD6bMJghotKMd
	mJZq/PI8D5Ow==
X-Received: by 2002:a05:622a:a20f:b0:55c:cfe6:80c0 with SMTP id
 d75a77b69052e-56050a1eaf5mr93237841cf.26.1797621498868; Fri, 18 Dec 2026
 11:18:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:17 -0800
X-Gm-Features: Aa3M54qJzBrVJQNBz4YQZUM5P710oOvDHX9PGEq1nk1UtI1j3vjjlfTGFpbuA70
Message-ID: <CAC0gqY7myLW2WBTLfyjW98J-ptQcBk=t-SG83h=_d3e9_5Wshw@mail.gmail.com>
Subject: Re: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to vkms_connector_init_static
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

On Fri, Dec 18, 2026 at 19:28:20 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> With the introduction of dynamic connectors we will have two way of
> initializing a VKMS connector. Rename the current function to clarify
> the case.

Clean rename, looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
