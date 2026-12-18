Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621325;
	b=VoeFkJNeViWZdjzEKufCsVZ+dxifnFMw1uWZ+Y/6InqpMpAFzF6lYH9G1NkfoRf7pv/x
	 i+EKNC/LO4fTEFciNk5NDydWOPHzWvkmjdSycZ5MfqL+qVydhvQ4dZup2u6RaWqF6PiX3
	 hcaGi1buDVSl46MDmkhQxyn0ct5rE6BagLEl+N8d4D48kSQKk7v6wFXy3hj6BLh2lLx+K
	 qLnY3uubOf9MZ4TZ1oKWLx+iF4k1z0tUvWchXvikbUiSAeXghQqTo+SzYqkCSH2CsYI/U
	 lIxiY+WB7be/zsjRQKhZN0cC65kBbI9o6SBVXIy9N9EH982kY8q/cJhHah6dfLP/sog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
	b=eDcozqnn+M2YdM0oXzb8+BvGBxxNWORGqB4noQs7npMLqt7Ng1xMzy8mUY3yWIVjOjpc
	 LcV889lMhkrZYXiPiMzkdPsMREL1qDuJ5S+j3S+qbDNbca9FhhckmEcNGhBHSM4bYizoI
	 RpgObrZbgcETRLWEqEy1IkZCOO5CSvqisRVzRSh6tqFJZjCoaAw4gjd5l9Iay/cHfDFJF
	 Dj2bja0dYVisZEnYdrDgaUC0/ocgr3hfH7gafNED7JJguGcOvCCx4+h/4KUSQ7t7hF05u
	 zUwmfI+zaZbZemcwe/ZUqzwTowqbWKMLdOkNvSkJSq53BIxF5bLBmd8GFLtttsvtcBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQv4BYB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02CB606A683
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQv4BYB4
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7badcc59so219024685a.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621324; cv=none;
        d=google.com; s=arc-20260327;
        b=F3HlJF/s3AWhOaPZxszq4tjKr5W6sdf1SrcPMwD+6DM2zQMB8lg5T0rT/fV3kjGUit
         qcK9aLXbxhk74dlk2+OqxuGEHcwBl4Gz6miQe9fwtraI9cQg2SEU7SyUqreFrd3ZR6gV
         oSjBuc8BXPt4Yf6M7/BSC70cJjD1riBFvybbqi38ffaz0qKfuMj7uH54mE81vpZwrDrg
         XJRVljMIJ9v1rVH2y0kKfUhRTQ35I1bnr423JuoVuzCwZeRL22iLMs3VnRrf+x/DHOMQ
         caeEatybk0bRlHK0xnj31qDhHt4VYURfwETmhA/UwuQ4AOx2HdldwHPzgdJuF603ByW3
         GyCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        fh=znrzSYkRJxhl3nybQ27xt4oP4kvYmrielWjAGQdj50Y=;
        b=DfAhcu86XXGizH4x6OcR3VUNo2rjUdHlH426qG8ZBbTp8sXFVPAMqFtCmc05fecNSN
         zWgpThCKpuhFfiTWZ+7P7OonX7kpsljHtXw8tyOOZ0YbX1C4pdyFFNmO8ZGcpaHFGucy
         2tEvmJupcdNewRbpg4j8PWZs6DRtbv1yTc4jrW1/5elu4RFFJTfcxGrU0qIWwPRi5o6C
         gqu97tveL1zcKaaJs++eLM+3LE6gTTdWgk6wKGTh+oFx402OY+R76oehf/AsEX18NZ/o
         KmyOVOS5C7n8mXU9voiIA9mK9t0ilyzaY0t/GW0xbzqHmL6eH69PTEm1xUcEJOgBgeJq
         yZqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621324; x=1798226124; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=FQv4BYB4o54LQio/u5qwRdOGpmNhlhyPI3+HSmZUqYtIkalCeH3ixvZtnm37gnVs2K
         ShLp390xl5BKbnr8O3nyQFR2PCW3qyc5SuLp84M9bt6/e7cFrhw4OPyRCObAU7GRJ2QL
         k2g6exYTEqewIWlVXdT9FTLj3UDMpOmyj4ePfpH5SuPPbMOmRF73BOYwINwGYUPgwsYD
         iF4b46oT+1m5hS7pkaP+p00ev17Dt93M/LTEiUiw5URk/McHPUMF1KMCegxXoAW4yjEh
         a1n4qCUQe4UAKP6hxZjtetTfK9fu97k1ZryBdFRched4VguIux2CWYUDkWB31IwaKXmK
         PITw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621324; x=1798226124;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=Bpuk87IUs2TE3eFPxEhYQKE0dBDQbcou9GhRYOq+9AtA2tDTLeNHcfz2+lYpvQrbrC
         OxE00/jMMb938cbjh6x1LOYsHuOEPAM70++EclgN8W4RlLJlEDjS4pMTnhtV8M8NTuUD
         JQv6+MFTocoBdLZAgt+a0GFekDQnaW1fxugwkbFqsP2bWyFI5NX/IMSVxyH/Zh4lj+gE
         zPSlKBLAQQn5SbE4Qri0zLfHQ5yeCVGfIFBpZMSodmrSvWtebFAnvDZtgyw2zvhcX/fv
         /uzKfz4ddhqE6jbAXlh/CLqjjzLwqC5wY5QvTh3hwOlIy/lcIZOzEiEo6fFJVmqeuO2G
         8D+g==
X-Forwarded-Encrypted: i=1; AL+hErHsVgDp3bIsIVpR7DOX1zkc6wMEpYdCgOoXBg3OS46bPe9oS9En22aJO1yYMfMhFEQ9bu0HLiHFg7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIjHq1bM+iZ6Caq3PnyAfoiEUeVE+rgcEb6UaLFXIEmLfHGCUR
	hCgoYRPUsddaP0lljUh3iMQjvzPEY6NLpKo/ttrPTUvVpP9LtXDGqIP2wE85nImANc2TCEZ+Qjz
	cfIaXg3QD/rM7vQo0htEsTXK6tYPI4rVrX5SX6Knu
X-Gm-Gg: AZFdTZd2+a2fWCNkWSjgLQj44atnMBwAo6N2xPIF8LeRMSXSzWBTsewAAyNwwyUDK6F
	kZiNPB3DyVb9mzRit7pQJH0urnaoOEcpZge7nqO4Ak8hRjRVT86FuV4XU1ApHq4r4g8OraGr0r0
	V4TPLd4pwkuFuWsoWAIOtmI6INqm3wNnrX1dWjIbW0O184O5Zw5nJ+yunItlCXDQKeUsLV5Hlp4
	sRuQ1CBJ7/EBHSIDzxtT63pE65VKwDeHgc2uqPWo/X3mH/VT3fooiiOg4on7biWL+Eax7F9NLR0
	EM/DEAaT0YF8XDlPxeUTNPZH9XHyU18ZvycxXCuQpktAXIAlgjuQy79x2q0US7ptz3gKFz9ZZw3
	fFvAoXPI2H9OSEfx5p4NPkQbvlvQd/423lS9iSi4Vstrzc+Rcv/kHbMhs8FJxbe2bhnSRMIuuee
	fVM6EHngqTeEo6FIJSn6d1V+/wQ3N3AIS8
X-Received: by 2002:a05:620a:a8d5:20b0:94a:a844:6481 with SMTP id
 af79cd13be357-94f11d04effmr932818785a.26.1797621323023; Fri, 18 Dec 2026
 11:15:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:22 -0800
X-Gm-Features: Aa3M54oftJkTs53t1PSSRqK1dvXJ4k_wH4NuzqY_7-Z_vGzzyglNtnw_1W5RMDY
Message-ID: <CAC0gqY4UNqJGVV72pfDRLvBBMG0KmGGhpQter0KeB_aXdLWM9A@mail.gmail.com>
Subject: Re: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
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

On Fri, Dec 18, 2026 at 19:27:52 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector == vkms_connector)
> -			status = vkms_config_connector_get_status(connector_cfg);
> +		if (connector_cfg->connector == vkms_connector) {
> +			scoped_guard(mutex, &vkmsdev->config->lock)
> +				status = vkms_config_connector_get_status(connector_cfg);
> +		}
>  	}

vkms_config_for_each_connector() is now list_for_each_entry_rcu(), so
walking it here without rcu_read_lock() or config->lock held will trigger
RCU list lockdep warnings across patches 03-27 until patch 28 removes this
loop. Also note that taking a mutex inside an RCU read-side section is not
allowed if we wrapped the loop in rcu_read_lock().

>  	vkms_destroy(default_config);
>  	vkms_config_destroy(default_config);
> +	rcu_barrier();
>  }

vkms_exit() still returns early on `if (!default_config) return;` above
this, so with create_default_dev=0 any queued call_rcu() callbacks from
ConfigFS (added in patches 15 and 35) can run after module unload.

Beyond that, RCU on the list heads only protects list membership, not the
strings and dynamically reallocated arrays added inside each item in
patches 15 and 23. Switching to the snapshot-at-enable model lets us drop
all of the RCU list handling and rcu_barrier() completely.

Thanks,
Mark
