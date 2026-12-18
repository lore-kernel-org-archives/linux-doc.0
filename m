Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621318;
	b=PUJxTOiG3bIcHeROTA04t5FfqyTr1Tn5FdIWYdoDBZ7UbypxGIRjGlx8JdHTGQX14gIe
	 JZkEvoUJhiwM43+EO7rljwgXC3YUIxpK2udNsZBFoEXJ8Z2X/fst3G5J5bZiEOeqXJHoO
	 5j8r2HJgfCM5+jHc2EsowF4ogQf8IPPzct7fQa+jNoRejCcZBzrTsZF9JivofIXvUdSN6
	 n+h92MOJRSK5OmHVjA994TcVumZSBWDP/dSwYeOm/MwhdZMHVtdYWQ0NJK1gLlvAxihCn
	 zINGVal3gfRsYluOOu0OYOrGzM0iubyd5fpb8yuDQi/BgqRwSO394fW4D3sXx9sPQWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
	b=Hq+1PbBbVM5GnjKcqiEVPK3JB+rQji3cdeGVqJIMt7rBUl5h0kIdhJw2bMiHLR9kMZIa
	 Iq8TT7L+FdNI9N+ggiKDvVvnCfL4a3ryqvD620rD6XBVStkFPa5MEXOUJ78DVmnsGrtgd
	 Dj9Swu2GhXGx9BvlZFBfPpiCSQnBjVblKyhOLdgsmefUNSNrPWUaXxW49/56HQ65XSZmm
	 +84p38hO3LoXjYTP3jInp1fY31Fy7IVp4PQK6ff372zHvYz5JuHWaNwhvfJr8UvDjfP8Z
	 sJH+hqFRNLvRJcxJjiMEq6w2Ww3Fy5eNw6MITGQ7T1zunZbUGVlXj1ujNS3GG3Zl7AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AFK7YUTy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C3E606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AFK7YUTy
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56036ab118dso12677201cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621317; cv=none;
        d=google.com; s=arc-20260327;
        b=c40c4/NWIkID/ZFSEeGfdpTdEaKwfVa3yYYHXL43h/QhiSXJs3yiBu63ta/7+F82BM
         lH602cv06QFrm1aioNfOKsGA7eUOTy85chCqtmX3XaZSmD7omO9JdocqKqt5L9kK/GDC
         21twP+WX27FaiPm9XsPDgfTQhlENTxtFmj0EoimRvRONUHtP/GkXfWIzdaalWgUhwt63
         9F8tlUQWNwyJf+QpvQL3jL2mYiwjLdHs3OQ947fZfR/Pk4WYNu5lOA1NvQTBMogPCXe0
         m6mEhaIfGh2ADZOxbSXi0rrlelLw18/tLmV/2lbwsxr2owAAhUaqmeACnqna55GfLMJ/
         KMwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        fh=kQx4DQV5IOvM/Y2Vvirg+dD8wOIgIs1CfQEIGP+71iU=;
        b=QPx4Uei42KFjTb9L+7GTq/Sr6t9CG9JivFBfHNnhNkft7NPxBYvggcK5Da513FozNJ
         TXWmlFE1Z+TRhzU873U9O3fnhPrFxqgopUu21coIYxV0iHOtWb6uOWP341W5FXRJGkLD
         Vzxr34RG205ljRz9t8Lj0aTkZlO/3o0vFJydbOQr20FO/N7Qi2kibV0fxSvW6i+kU+UZ
         mzCxebcb51s0EP8K/Le9A6WueUwC+R+si7bhzjagYi/IjtMA5tgz5iAuH3KsCOVMKgss
         ZuHXkWkZXWoz1NNblXh/aKQt/N+RvEIoJ3+rhveKjQez207J9qb1gEzQZDf83AqFdMI3
         vNrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621317; x=1798226117; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=AFK7YUTyxx3afv+RKgIuwmxqWJ2DwkxdDXfb/ubXMBW5q9U9nu9OIBIyiElUJgt0TX
         xhpueBPXPhsY8D+UyDiSI81OHvxKJYdEz54ZqWAPLwTj9eHmAWQkRJPXkJ7hjEC8/aYZ
         dZhhGgGkDVDXOBFvqaroUGCygkeQwW6U0t6SLN1QFRrNdBYCy6aPs2aF9unRUJnPqmVx
         4bHhby8q0Chpl9//Gd/8AmFOZwgZnqaiE8cERdPmPNqdgYS9ilBfMiNDl2pE5gzblqfZ
         scVXiwZ1H8V9YcjUAmQVcTfFU45XuJdD5fjuCMjp2LLHx5EN/FZJgZeBq6zlwwaL8/Ad
         13Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621317; x=1798226117;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=VvsvdNZvLAofSkoIUDdSEUEeVW7p1D4rJBvSTpKaEOOMc+4um6yJ+hCK4DkzJ9tO00
         sR4ArShjlavwTqPUAkGnRuYzbROAHXuOpBcPW6lGQTb8lZU0JCC9GkHky4wbggzDnmA7
         JNLDErV/rcEztdEG0pq+k3eoGpIo4lJOVOpWGdxUdYQUoB3d15ziKW3XjccWsCF2AMGm
         pevA25xi7PO/cVeGr3QxbUpaRHOXIstn7HS4mj3Rerfgo2D9ECZv73yOk9rnHn4J6wCL
         lJxkIkUFMmOlO9ExOaVTq3KwGcf4+A0mcCimVFVWrhNyf4gB7eC/MibKboWGXCpk6oKQ
         HtvQ==
X-Forwarded-Encrypted: i=1; AL+hErFY3usQugmTqspZxcml/qoJbFjSejib90mSqjKFX/7HRkVXtYPL8U1WTowpcd40gvnqJX3wW16NOP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY7sVjihi5PYadRzaFCsZ8kH3P2avJY3caaayUGwORSXVFsxND
	hiAmPM411G5mVnFrHHRaTcStwiYOb+PRhVNy5Pco4z1WT20nzUEiwmvMFVP2BMnBD0NhXuosH4z
	fOljtpPAGMIRPQmwskQZpF8lqtCGhb6H992Qa+lem
X-Gm-Gg: AZFdTZflc2tCLXyFsqv/1ZUM6StW8tQcFIas/iCcBdv8eIkgARTTQkZN6qnLjsaIA5D
	NONbbPB0zR8S3LtLZbQnrzFkkJtFJjfTHHk8r/Gnx+MwmtV4EeX6dV8x/DJJSmXeUAc6Mk8T3SJ
	67Adm5siEDx18sK4X2Tkc1H/gHcY33BNABzSpG5s34VH+MWQkLzfOeke+j6g2DEXJpsPQlx1Vqo
	pGb85DlZxYgFN62HIof1HX5B7pEuVwUjcpJNYnHmNoxakdMCYXkWIKArkpHPfQ9OEqtUlof4+E0
	eemT17cQBUiVa5PBWrCNegjgZ4k6Jodt6IK4ZOcfIeycD4rc5A+usQ1u8xjUKdpag6MvSSpt6pm
	MI/Cwz9ClnYbw96BkCxsa9G7s2Zs1Yg+k6JGWEb2b1LbM09PZ9YXbkOHnov2OyPP3Q6Se9Vmy08
	6ZxUfC2Q2/z0Lmuygy9//Srwe5YnYNF84=
X-Received: by 2002:a05:622a:451:b0:560:247e:af5e with SMTP id
 d75a77b69052e-560669312f1mr17773781cf.24.1797621314595; Fri, 18 Dec 2026
 11:15:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:13 -0800
In-Reply-To: <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:13 -0800
X-Gm-Features: Aa3M54p8TVhNk4OPaOPOtqrShiLYsCZ4eNuhYlVq1Oq8Rl0mI1frc5Ytc1VEOmM
Message-ID: <CAC0gqY48oBk0mMCA0wqaROZQUztPTAD7q4Vo4xKo4DpH0AWVLg@mail.gmail.com>
Subject: Re: [PATCH v8 01/42] drm/vkms: Move lock to vkms_config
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

On Fri, Dec 18, 2026 at 19:27:50 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  * @crtcs: List of CRTCs configured for the device
>  * @encoders: List of encoders configured for the device
>  * @connectors: List of connectors configured for the device
> + * @lock: Protects the whole configuration (lists and item fields) against
> + *        concurrent access from the configfs, debugfs and DRM paths

The mechanical move of the mutex looks right on its own, though if we
switch to the snapshot-at-enable model discussed on the cover letter, this
patch can be dropped and the lock can stay in vkms_configfs_device.

Nit: the kerneldoc here says @lock protects debugfs paths too, whereas
patch 03 switches debugfs to RCU without taking @lock.

Thanks,
Mark
