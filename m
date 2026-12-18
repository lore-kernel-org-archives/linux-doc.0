Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621435;
	b=1UL+OQFCV0KZpWLQ71/qEiXmfyvPiWAdLv0yE3vqFLe8KIbTHKtI/pnEj9fh53Bz1W4N
	 LrhFBCpEbZJaaU0e9GphujWFsqOvu+ieUXRwJ3aWYO8ysZPabIcOiUnJG9+e6gDpT65iH
	 CR7ZMiQZ2QUohs5LuRaFeEoj/+zMQmT/M9thIjcZD105HbWcrxeUo7nkTmygVIsXXHSBF
	 4FKh/kaSxTvX8mcOp4rbAZCNtZy/w4Kn4cNgfOA+R5fLqjfhQJoXKdhN9vauUgVxy3KEY
	 P9AFM61g2LXl53F+PFSoQ8kz75KnVIG5zb9Y0SfkpVQ7gEUpZDZTFDVVcGbdUK4Z39g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
	b=q72jPm3PpikgU2N8P0BYqllQmqKivgSlTqF3OaKisT7QylLGjXHHosPkPU9O2MP3wVae
	 QSs9V4F/eX8IgHfxuMgwuyAS2v2xr/NKV+ApQsckiHQlqJK1wrfx2rYenDwbogoVFZ/DU
	 NnsoSvne7zo+QPxLMuL6nz995Dw2klN8LCA3KyCz7luPdWg3PcMBIhJKaXN1NWoKrlp8X
	 y5PDbhEUVbL00D783t14thuJL1NIMu7/ujnmKttF+gCpsShnna+ni2czhr2W7kPifn2Yi
	 D7RT81Vuf6vWzgK1ak7ATKbQMyiMZd6G4TR1m+X9HzT4YUu5+4jxUzp3kXrqQSNgc3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rYLTrQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AAD606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AAD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rYLTrQ
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eafee7931so31856001cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621434; cv=none;
        d=google.com; s=arc-20260327;
        b=h9ag81JpwDALdoWvqUPMlmtNTEKRszn95pKQi3wxc3uixDZ4FOSuIo9+pOzndz9tyA
         XEKYyei/UNRW7G3Lb/suRGs8qyOlotuCF+BtHr3gzgiSB1LE1lolxM/g5ejE4+2/mpym
         peNfim+ZrHcB2IDcOrbWdz8t1WcfNU82cxtm9jdatehSnEFVcEEqkE23Nwaz4zojwzW3
         o05YCxdAtgeXlUMFnMvYP2kpv1iAkJ54i4WowKTXBWMs93Hw7dM4so6VaMFTqrgdhVqC
         4ZAl3P7keYOenOc2BoIYhWIFOrYeNTIEFW0MMSP9E3kd7gC0oysVi0upvr9+iwxWeb3y
         x72Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        fh=zvY0VbCUmYp0tHjXgJJ2Bk6ug2qTbMe9UsUvxoznxL8=;
        b=K+8LrnHhXyPwdio/DinDbXw3c6FBksKbnG5lSq7fMax/+vEPStZ7sz3ZBf0qxKDzpc
         2oocc/m4XcGBJv2XleqqmxwcbbQumGZF/87AnN5PEwhXs7b2wsYboesJP3OW14wORS5A
         ZR1Xsy0KAPviX0T1gVwYp6RmEVaswICEl5Q0FsDRVdNEgO0dQLsHJMKEys+kCGjxrHUe
         bwCrP6nPYzoH8sQ82qoxTXsCAgp9HiWxtnDQVs2pQNKCvnBwpXqlMVqf0GB2OrvDq1M6
         UAhqRKLeZ/UqZMoKCK6cxzYPP6TuL8QdJAW3peeNUozpyaX1Kijual+1nHC4/LJ7M6oI
         h4sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621434; x=1798226234; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=j1rYLTrQASR68tH8rR6dOaGnKq72ljF/z5VQwfKmKrohich8i+ADK+cf5I3ZDxKSqd
         RqWeXszfYl8khdYEVdAAg3uDiLpfb0vreJdydpbL+Ae4cTBgULWRRO1XOpw/lnlGQWwI
         bBUbckvPuuXhJSt4cf+9jJ4RXJ75Z8dJ+8rKm0455Jdd/YXX0oG54rHMSWDXYhSBAxnZ
         840QaU+FpfLQcb+MBt/XpYtP3kxTxW9x6N2Cvs6qNTVvtJGYRbMDVpT54pOqe3O4MrIc
         H9cqOs8k7SDA6/HxwohxKc2w1xmk2Y71kTIMkOc/ZmL/QYcY+duuKT8uSv1bZ6Mx/l1C
         7aLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621434; x=1798226234;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=nz0beqY93owLCoPuFrC0agUp61rejG7s1OJ3V9e3xCmnTkiyxRyOcTkyq0Hn+yStN8
         1Y5Zmd6irDPB4yi4zNqeLxLvpN81oKpEAOg7FUtaIiv9C+3ROO8vup+9Yj3s8QHTmboS
         HkpQ3dvgpzW2lIxV0s7sXHfL3xWNvYgOuYDMStppSHF/ZxrcfvPHyzKM0hMiw/atVSlX
         v0L/HRZxMyJq4q2FzxtYbYFbmqNi2B9LjTxUbsZMX9L0XmJ9INvc2GqHR9FUCMvo7Hzi
         +xLe2p/M8sxqfYDJDBIi7wuzW79tCrYCKO1YTlIprz/vfg+qvmdPM56bwgQ0eGfyDQ7g
         FAlQ==
X-Forwarded-Encrypted: i=1; AL+hErGSG7pxT/7MBTsIwWUEP/uUb1fQGrJe3oHoJrq2UErxjHpjW4BRPvOQkKJTl9I7AzDe/+XUG6VI9AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFElPRljJ3k4f0b9yKyoyphOWdjdBnebl19gpcHJsjVFMXGgBmY
	jYF2euhMZXoW9dVJFb4VqyzZL34oOdVfPxv7oejS8A6rY+2ijWp/ybuysB2gMTJBCO4KbODyEfJ
	mXS2+IELLi9clnS3cVNCpmscRqt0aL2EF4nbBUJKR
X-Gm-Gg: AZFdTZcklspBtIsyH4FCQC90ShV/pHnUM6GFNqFrs0P94g7zfbChjEnjfC0KODsqN1e
	7H4zVFJMgQUeMRzKwcG6misrn1cE/JMS7RFOkMWIITzmvSzfbIrxHoNJNyGGh9A/Jwq8HZe8hrJ
	AMVyZ3EKDuG0+e8yPHGIJ2xLw9tcx6GaNuX6NO5SdeIEhKHMMhuaAfS0u7XQtxSdO6/zUq8umW0
	j8kPdPRX3n/Vu4B9vO0DxpXxDQqen4FN6qc4JsqI8Tj9VekAzdNW5+qyWNN4nkHJZCWgQQiATJa
	xbG9JOtBFmOhJj8ZtKXYqmwyhsxerO1VNdsVzD6Hc4hIqxBRaMuligWuZUEMZRsLfsVomtv79L6
	CihQJMlQoq/Kq8e7TjJ264pOlpRTkhXTp8hzalVbMgnXtF2dZbPVpviQu0+8Uc8go0xH3hTZqaj
	2GXSCewi9CmxkEeucqpT2Ul22y5D5k6rE=
X-Received: by 2002:ac8:5e0d:0:b0:560:52f3:4896 with SMTP id
 d75a77b69052e-56052f362a9mr105899581cf.18.1797621432621; Fri, 18 Dec 2026
 11:17:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:11 -0800
X-Gm-Features: Aa3M54rJEtOxIORyELmpfY8SqH-C-cRbSkeI_4ZF9M14r4zukzxQcJYQW_bv62A
Message-ID: <CAC0gqY6bKx1cKgLnsAi70yi-uAaPZFvMook-wSoW=3G4na8qvQ@mail.gmail.com>
Subject: Re: [PATCH v8 21/42] drm/vkms: Introduce config for plane color range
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

On Fri, Dec 18, 2026 at 19:28:10 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +bool vkms_config_valid_plane_color_range(const struct vkms_config *config,
> +					 const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if (vkms_config_plane_get_supported_color_ranges(plane_cfg)) {
> +		if ((BIT(vkms_config_plane_get_default_color_range(plane_cfg)) &
> +		     vkms_config_plane_get_supported_color_ranges(plane_cfg)) !=
> +		    BIT(vkms_config_plane_get_default_color_range(plane_cfg))) {

Same validation and error-handling points as on patch 19: reject unknown
upper bits and check `default_color_range < DRM_COLOR_RANGE_MAX` before
`BIT(...)`, and check the return value of drm_plane_create_color_properties()
in vkms_plane_init().

Also, could we assert the default color range values in
vkms_config_test_default_config() alongside color encoding and rotation?

Nit: the four new getters/setters in vkms_config.h are missing kerneldoc
comments.

Thanks,
Mark
