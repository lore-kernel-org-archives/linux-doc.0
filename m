Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621322;
	b=YCuRZMuhcgKspqUrBdPqY/Yil/ynZH6mBHWwUaf3Ne/un+hv6yBWTVK0GASRnU9Zu/lE
	 VarOUSn2KdmP9YaYWW5HwjIPl6mWeHdlhVLPwoFfjsoh8h72CUP0a7McwXR41FR3DJYNx
	 eovN0wIPHfA9V+q1akmHOeujl4cepS3TQ2uAvzIRx0vPOEMRO/KmlBIRsoaRM+nV/MzTK
	 Rm4qdpXvf4xx0o+3QisiqVHsBjtKjx/zzrrLfp90sxZbtxrb8/uciHufPMy1KuH3rhGN5
	 AZtgbA+aCNZEPX4WLgbnL6y1O7Ia1Oke47DACKUIIuNVRNFQq56Yk2MFkOz/eJRVWAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
	b=BiPGPAHhn6HM/C9aEk7Ku+vjq1UpPcZFk4v02j6goqDTzHY3TKFpn19nHCZ5LuNt09mZ
	 +jymKueFAiyzGfLL3nYkzKMMp1WFKA/+oCOtc214BuJluWJAs2L8cFzc/OPKs5nZ1/hvE
	 bYov8Tx4IofhOPMvjjDFJJpyE8Sd9HpqQsPMzPf0E1ZUeLEM5Xo3GtS2lttY8TswMuII4
	 SAhpI0dkOMl6QpO6Pt7MYdseb+z+AvoRbCjLruoyI17mawlR+U2VDyXzN+fXIjUXu51hd
	 /As1+VB1Xn82u5W2hANGFIVOTDwhp7SUCoMfEqYWPceBw+UB+xRwj9r8UOmA+vqZZUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ks07hWZT;
	arc=fail smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79CB606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ks07hWZT
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e717f7c9fso24769971cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621321; cv=none;
        d=google.com; s=arc-20260327;
        b=aJQYl2GBgjFhamnXmWTuTFiZJyRdT6+KMmwr540aj3mEqg91vlgnXFy+ytNqQ7DDtv
         r3eP3eSJg+AAdKpvLlTnBz9nwZJDSxuH9G6EN+c/dPjLpBt9i7kj06Z3T1e2YhfoRT6w
         Pps5CwywUHOJQ/tQAcOjSGOLO6oncAKNOKArYzw/ihNc4R9z4oF2Hih/5n6lSbCd92jJ
         OgE6L3RTRjVyNbRW6dXy/+Nq0v+/YGv6cuogPOGMajYS1nUeuke5ZFw2yrXIyOLFr9dM
         Rj/4JAkCm6rNm9Fx8glj93/0tOK3j2mVSLCXIndbNcRoPoKHL3dfByz3XPRd42sFV2Ly
         N4jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        fh=1oojRbIfzkXMC6fEVKyEyx/njafwPPcDraPnwTyLtpw=;
        b=iOQuiyvG1N5rjcdJkfan1faif8bPcVLFpKDFJ5Cm+A345u3UfheTHagbWIZ5edZeGB
         wCQtbu2gdJbDkUcj6ixUYf8gxFEJKFoSXNX4x2bVeY2Wmvvdx3gk2FJLOoI2ZHLM5Y3L
         8vpgMfHE8QYwDrDT28/wFe3MH9rOCfxH39frfRWyV/pXLFy6vSsBmjWOAgQrVMPc0a0V
         Lm0quDKDyepNPYUt2RkMKocfP8RZo1CKHuRw+bNSIs1jGkhLUZkyN3csFhs4Zsl43mvY
         6ACL7bBsb+eUS9tZcrqkzibaNuA+YzlDfguUvE28838jRYEU4rhVop13miNR+g/ye9ic
         RzVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621321; x=1798226121; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=Ks07hWZTDiFGEJh8BBfMDNgtyvRhOg0v7vbzAoFT+2XWkzLZ6X0OJKJbm6yuN/XPd4
         ucDKwCdOx8E/cBFIzl6KlSMT3OUAZ831U27qiA/HegXRV9gqlAvW5Oy+sidkHd13RFfH
         PGP1BbwVZJotrXa5uKNWbdZRd3ACaLreYs5l5JvfXpkYTv0rhXdvuiwakVKh6LeOEucz
         RLACoX6P6Fwg7GMQP+quz4h8RJUXT6cnYU3JosuogEBnhJ/7LnUJSA/FRhyZJEMiniMR
         qAvtYvPZo4faaG3IRoSXVXpE1yKDaU+Z0cwidqgImeKMjpJiDlC5EyKVWx8ittG48cgC
         2ZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621321; x=1798226121;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=1E84xOOoeZJmnmyaQC7WHDhRF9XltY8eVvwTHJIsREO+uAtUCJ/wDF9cqyHHg5/EvN
         XVliZGYW0MtKHMfgt7DwOL3xxlCntC3vAqdE4l8eGhqn43qid0QXarhbuKVuHa6JTQEW
         T5hUK8oC4KbO73Z6UeQVlxDmOTTZLFo6x0/kvoMqmFvrHZmOQDJPEpsiZvv7T5LPFd0q
         gPnsRr7P3Qj1tAWvoab4ecX39t2BV4T+y4zba5t5rj37aM91ShKXLGaQS66cF/dQ2gje
         mO5cj7MhuW+v3qjuQP78ix3Jnn9tRfnq5bvvWthJjRdRsfU6DqPLkAVIjJLNjnhc5LhM
         MnEw==
X-Forwarded-Encrypted: i=1; AL+hErFEwJO4PAVRZESuTxzTwVO6Zd0GrTQGBP6DnbIV10RRk5xeglvctR4QeV6yM1PMv75COSbp9vsEI+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnbcWu8zb/CnIeXlVKu/tv3AJxIgeY51yei8V9ipiUGaDZM2Xi
	9a9BRdznFcPc7Y2kzBDaHNMetN1FCpolaSQi9SlESQHwLLV6iVdrnsuDahqpnRMR1l2Rnn4rDIg
	gIWcswIERQvoJiWHS9w+X82bvpcwm6YNXe9QGiaNE
X-Gm-Gg: AZFdTZeSelF/b/X5b2RwAjpgY5BQJWeewWZGULsgV/ZNjC0idWmuRiRh3to53b0GZMc
	EqJ1evUKZpwuwFCB4WjH49b5WbGPdUncfJmCuxhJznCGsS19fH0dNDzgDyuju7MpZ54FsI01y6p
	77QZL3F6so2VM6Bh+qqg+4MkD/HkjuQ5lI+cyrrdqy55czI90w6CvC7cgw3G1GjxCKOoI8koED8
	u+KCUZtMMZFBliA66RmBwk/PKGW+XG+XAaqWokd40IOdRd5xJlKqjv+5jFspKfeMDXvxY4VcRFt
	t5m1pn+Bkfabfe7hm7rKhUgLK7w9+eOLz7CaLL16q/LwqKobVCMa80EhO4lv+WGz4Wmc+Bi1YBD
	rMoiVZ41Vwv6F/bk8tElWqgy5oCQfyLvo8cczG845u7qoHtNXi434vCX+6s/zCU4l/JkhK2TFal
	NpgwF/B7WOirSw5015LBCSbxInAHKt6+w=
X-Received: by 2002:ac8:5dd4:0:b0:560:4203:6aba with SMTP id
 d75a77b69052e-56050addb3amr110851271cf.51.1797621318054; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:17 -0800
X-Gm-Features: Aa3M54r0HMyuWZLGf_FHlWyBABgJvpnhEIrQCrvB3rBuLZMNEIwLg_FcBmKYlIg
Message-ID: <CAC0gqY6epT3MCQLB4TupoBJ5biPqbPnxgAmNFTiGQDHQjpJo1w@mail.gmail.com>
Subject: Re: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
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

On Fri, Dec 18, 2026 at 19:27:51 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect configurations lists under RCU")

This Fixes tag points to patch 03 (a later unmerged commit in this series)
and sits after Signed-off-by. Please drop it or merge any needed fix into
patch 03 directly.

> +			dev->enabled = enabled;
> +		}
> +
> +		if (enabled) {
> +			ret = vkms_create_locked(dev->config);

Because device_enabled_store() sets dev->enabled = true and drops
config->lock before calling vkms_create_locked(), any attribute store that
still only takes config->lock (like connector_status_store() between here
and patch 40) can observe dev->enabled == true while config->dev is still
NULL and pass NULL to vkms_trigger_connector_hotplug().

As noted on the cover letter, moving to a snapshot-at-enable design avoids
needing dev_lock and the early dev->enabled flip altogether.

Thanks,
Mark
