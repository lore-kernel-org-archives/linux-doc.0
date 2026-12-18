Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621450;
	b=3puZZI24S11OWYQO/pjSHuOs1a8iJPiJMAFAVMyLhsLZf0sEgPNwZVqAUu1ps4jyKpOC
	 RQPWr2RC7fTaYxI0AhbS8EpJEDogq8HnA0pAOvScSIrj2kZ8OfUeu9Ui9LBKm4JDS5BAX
	 u5gDqdFeDh+ViAmmFjHc/rSMeJYSjxBxJbpIYDGwQSfA+IxeLog62kPSvp4cDmjXS/8IJ
	 o8bsYBVGSmr1ZgDvhCkISZS26wxhOHMiWVD297gec+pOjnIIU1ngV2p5nYnk2dBpSmuQ3
	 /c6Fa9QJkfKn2KkuRrKDMR02OBRHVMi63CZCSdjqbUB+TmXlP0S8lTYoZmCOwaEQy1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
	b=R+CADo7W2EJ4u1bwPBvwrVPg2zM+wzUFCrg7ofKlZaxSFT43mm7zclqalke2kimsOxCt
	 5nX6pWHcPwRROawhvVObxQSQLReDdJKXSI2vuVyVowY0YNhsHTrVWIMfXw+eODiiD3IJN
	 PfSqdWteBoX35A6ggja6ExFquyiFKTgl32xKy8wj5TnswedJ17DAD93OJk/Zr4nNsOfhN
	 fxLydPGJv+pAAg0RmfPOtQVk/ssoUkHJ6adE9tEyHd3L3UjQ0XTtzq5Yvz5OVSlomWJHj
	 PbMSo+8IXLBYkVKPdVtn0jRiebbYj2LlSRKQ5TOyo0rfPD9OiEWcM2CjYhmM2MC7krg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6Rb7YFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D185D606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D185D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6Rb7YFI
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5365f9a04c5so27042431cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621449; cv=none;
        d=google.com; s=arc-20260327;
        b=k3P/UtHT94YkE3Y0Cw7jDdN+36oByjxw4AbE09SfanPU+I6vaHmPr34ukNdtvBh0IE
         JBnZsf0mb0g/gVJz8zEggrZ2l78LfbQG4uVum9g8vNdISkEsVdsvZXVtfAWflfVLXSee
         xauCMV6RfZ1jJd88abv7rfPSSMd3oZb+ZczwoDQ903NS3MEBHH5x7YBVuUGOLQBJwmQU
         ThY2U3isXAtLlWdWcyqkDgIOv9/evtIAG0kfXy+5GIiw5RGWRM/dTLBqu6/sFV7YXUVk
         h5moE1434/8L8XYInNCSHbTtqdu5xBqg45RnB1nHWKHPFDiXZMMvlM9P45KV8ZiGQvEV
         OUWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        fh=wiuH5XsuNCEmPtsPk8FoGEJP0OnxesQm3+SM/rhukmE=;
        b=LTgs5yY88t0ViV4PaDJeo3yIev5AuCsXKaKs1KEGI4JLS4/cG5M6tUsSToFmRuo571
         tBgQ9MuTv3st778SKoc64jtdxM5TE/DLwUTyGAx5z+sSyewbLVemx3hPwN+Xyl8829Y2
         14np/vnsec+hLsQ4r5bQMrFd1pQp1uMMxZ6owHNAKTUQm5/vzz8cJqWsIADDv2etDVEy
         QLjnjotRI/60LfVkSZYeBZmoCsFIuAvp/lazc4WkUJNTxvhTZZS1Laf0F2V0eiYowfZh
         d8g3dMlW3Fy4AS3DI5Xy0QT2NuY76qfsgTfcWtZV/4MNXTFb+doNHKJ0kENJn6AySdYn
         c2Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621449; x=1798226249; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=o6Rb7YFIBqorzWNMqI2utbnyfdaBWGjbxFi6kqoP7KFAJNHb0AfZ3uJyE/xl0mbBXr
         7exks/ifvjtR2+vycC1awu1CAAk6hBr2tfrs7dpiwhd8URnziXkl2ZwR/Gkv5VwGdsxX
         Wt8/3X8nr2gGouBOD9JEV65a9pQkapwOET1BldmenMRdpC2wmbQ0FiR/kU/5msAwI+RA
         Ya/rNWL9GqKvga0f07LdKfo4keoU19WQeKEsulBrsxV34KIkxvY9KVt+KtqwJFtZkdJW
         l0x+y+ChI8aL41silSP7z4wPyELPonjTR+k3IcZyz+AOAIgJnPQVBWs7gDjl8NXfjr8X
         Hisg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621449; x=1798226249;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=aIbGvEItrI+DRlBKCF41lmCFDkwIMPOm6jyM0dRe6ueVMgvw1dC/QoqpNG+1qsaYaV
         rakUFD7Cm7FemgfOKG1YzJPjzNwTS/rWC+62qqn7RpPDi+qbLcoamhDxKFRFLYFL7Jqm
         ukqpjW5lrei2XcOg5qZobziS4V+RYX9lY0QfxQJaYaxUFARyBlwFfvu+VtlcYo97hhsC
         OABT2lMfsDi+RHWElDzAsUdTxKyCC0kP7ST0y2FoRDmoD6XHrtN+/nVC4sk0IsYoiLBL
         gJ8fhXPGarnfNdo//Cc0iPUTEcTAWx2tR2TpalayvEP+NEkAZ3UvKiqdTm5AW5rfhZB4
         6ksw==
X-Forwarded-Encrypted: i=1; AL+hErHFfdSR8WrguMd0jvTeXTXlvAs/88ZejXbh0Y6WFpObzq33etUChqblhhLXKFsIcRjq+U1yHPGUEKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHISh4rQH31phrDZhMfZIvHL35wmjzm6gwUnTgUx18uozfxH1tG
	NA3pJ+UFo5bYwONb/bMNL2TAg0iwyvl60gu0YMA5qvyqcp12AxiAkCfXuByGVy7J2Q5xCKf4zw8
	uMuc+K3CS/L7W+Ykv6/zFjG3PdSTNPwxWhaZChf6M
X-Gm-Gg: AZFdTZdDteJsMirdxHbSh3vFt1CGt/OM04yqI85secgxZFBjmXvP4ftsRLKvMt/ziak
	82IV3nEzovE6+DiLF4LnfyDcJhuSsI/PV7EO54XEdVMjgRjUB/vLMJ1RBQ6k2M9dnmHENTiNqR6
	bhLEtf4EdRTyhBGPe4ah5FreA00NmEFaKmRmBx2RxGy5p2YLlqIwTeoeiieua1j39RB9iSCNDpk
	VlKZtQcTTDCJhjrCZCaOMews3ir5bzf8URnP6SoldC/YBhgVjRy0b07TSAF5Fe/pkdxmg/40JAC
	K+FhxCdLoGPNjxkL8u5l00wIqaTr6eZck/btu+COX8i6rkJKHGof+Usk2aFHh6G9jtpdZqbV7pj
	wgSzKORRMIDpoYOTJLw7ta+lhVCVw43Nn/9xUqMf2/GukL41DBONOXb91oB8S+TARkUvUKPRZaR
	K2Gud14oQHTA==
X-Received: by 2002:a05:622a:a8cc:20b0:560:4203:6abb with SMTP id
 d75a77b69052e-56050b3395cmr88670411cf.55.1797621448205; Fri, 18 Dec 2026
 11:17:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:27 -0800
In-Reply-To: <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:27 -0800
X-Gm-Features: Aa3M54qimsvfPftNhgZyhKrRQYmrw0NB1pgRmKubMRtEnYMM6wMKi25gMNiYD3o
Message-ID: <CAC0gqY48em9J5-5O=_crfCx8R5sHbZtosw52koWeMW+ERgZfAA@mail.gmail.com>
Subject: Re: [PATCH v8 25/42] drm/vkms: Properly render plane using their zpos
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

On Fri, Dec 18, 2026 at 19:28:14 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
> 		WARN_ON(!plane_state);

If that WARN_ON(!plane_state) ever fires, execution continues and the
second loop dereferences `plane_state->visible`.

> 		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);

Turning `WARN_ON(!plane_state)` into an early `-EINVAL` return and bounds
checking `plane_state->normalized_zpos < vkms_state->num_active_planes`
before indexing `active_planes[]` prevents any NULL dereference or
out-of-bounds write if an invariant is ever broken. Otherwise the
normalize_zpos wiring and NULL checks in vkms_composer.c look good.

Thanks,
Mark
