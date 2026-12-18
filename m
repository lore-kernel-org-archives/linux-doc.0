Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621454;
	b=WFLdZnhf7x1D2FbCwx8fT8W8+D49cdPOqTKQ1ffCu+qlF13UGEdahQ8FPIitrgGT6lXU
	 OMcOJbFVN67CZLyUsrVP9Qm9QRG257yHKtRTAZTSl8rYbB/p/+Ds54y/eg/dHmzUNWUtM
	 sFTjm5hnIJwZQQyfgDQ1qH0MWSfjusJOfOnlqqqWia66WAxwcHd27hJjI40xphkaS1PxW
	 0QXMqFMTaEh6TUCtv0fQHrX+xcYHJzBKbt4w+8ylqk6Paf7DrXroFPTDW2p9LQ73xcnVz
	 kFMtyPMZJaRxrWjYmc7lAzbMjIIBQPPqw1Lvo/YKeXsuxxcZMUSHAf40stX/malH/VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
	b=dist5sMGH2zZp1k27aoEASGSB/NP3cN7Je/hlGT2yeqoHSSumsIFhqA6LMzQ8up01wmc
	 Iz+y/9I2LQw3UE3nVmC6IunmXY5KcnbkGF0UNKHi0m3tvhzSTb2ZrTqGKJvV6ClMEh/OY
	 AeOiQGW53J2aVQrM3FJgsEztjxV8+BCrxXSclZUeQGBLYk0x+ZfXs9pXYvN7HwwvuNjhe
	 6lQTBzSotC+nEdXw4N+1BviN5DXPQXWeoy9eFAvBEeonh3MQ6mNZ0jbRIlL06VDQeKXmT
	 U9rASfONDAu+ZN2S8FfVD4MDvLtXePEJVCsa82R01wtq8/PgtP5/9Rt52qf1xu7jRmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hQ3pV1jf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B29B606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B29B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hQ3pV1jf
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94d593e82e8so204539685a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621453; cv=none;
        d=google.com; s=arc-20260327;
        b=Ian3MMt1N+8Q3ngxWcSvm0u7o1/uP2yPQ/ZWGBeFcKyUFmEFWMgCcwSk8/d1HdRd1R
         KUUo6PGaF9f5CR0G3MiCHwTU3F+ihNir/xxow+vGA2hhPG2iswlyqRqfCfBydlesJUIN
         4SfzeMlRwJkIWmdech60gCLowtFhb2ZP+x4sP6CxdG3/Kt+tat/5NYsTFw6jVKAMJVsn
         vYNoJrvszGEnqiJCYpLlaSQsXVCptO3L7MauUp7s/spGVX6CTppXV4gRsdVTUGRSP0lg
         WhWNgm9W2YBTlnPqVNpAXiKtgCRBbL38tEpe0j/Idg4uBH2v0NBk1B5bLAuBNNpGL+EC
         XrnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        fh=w0eL920fTWH/0su0Ec0Qz6/9Uz4BfYzYOViKllUtBFU=;
        b=FvPVm4zJ/07UVxYzHfkSm6Rm4C2pu81UZ4FcfAeLHzCCQHG/osBlMkRR28YOubpOzp
         Iz9buOAk3AdLG9r+R1UeWp8shl/d7mnycKcKIOogcAqpD5FrovHaoq4NayHhEmqa85F0
         q2Ycm3PtaRgt8HoNOybow9y3+FMBo5m03zHJmNgA0NLEyZPq44xLE4crhgUqg1fm3Nic
         B/hA7R06jyHcoS7KsYaPqG0AhNysA9anphGc6j6a34YT/N+KikinwSb/pCtT/0v0YCM7
         efcYep0UMeZ6V0I3m/npld/1n8ZO92NOnVPHDdnWTi6MEHJWV22R0CV+nAtRLDS3Gtu+
         cyCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621453; x=1798226253; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=hQ3pV1jfepGiW86UHc/Sk1mVed7MoGqx3nBlt/2ub0P7yjVvHJ46CYUdoI1G2HV4cO
         HmbZdvHX8Zje0uLf3LF2StER1VQet9LL67HJexgcCyrgwDhUDAI3tEPRRFKMvPZuggUt
         Dn1g/L8AmJ0NGrTlrcRb/4SvJ2sw6HaNjEBoMnu1/uhFQbhWbGPocUk9c9WNXgFRFnQQ
         3WDFKQGE0FjgsjOJLpomdodTt/eoBe4C8XamTsEQ8U36x9bkw+fMDwkIaHI8TjtYpiUf
         h8YYPFD+9UO8zm0tWrjC/DOoO9bxXjuktToB7HcbpG7+dYsILiJUGWsmykwSHtw7hJAB
         WnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621453; x=1798226253;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=Gc2hmy12rJPvTFNv5K71DQFRpjXA2f56jJPqiHqApcmYR6VoqL1QK+vDjQCu7eobu5
         zLinBxhNVelsbvoL17ZTGX3nTSvaFh23pSHgPFTr6FwB9LNNkpU544sYdnWhqI6eP2dZ
         Aq5LOYXGEjnijUl+/c1G20PQ04KdiiRoaBBe269zgW2XqfHdQDnERPffP6wbRwZvpKP0
         wSMgjqJRtzekO0DGJEdDhc4c1t4eubNzBgu2ZCHJLLqcumSOmz7w6UWldV+hC5CGVn8u
         /eZD3g2uHgI5doClmMm39Ayy4J5OZUtUqD0QhrCg0ErvHvqwu71N2UoZuiJNZAJZS9DX
         gtCw==
X-Forwarded-Encrypted: i=1; AL+hErHsIkDzx3iZe4fLhkxT4onU55giHYXXAmLRoRM/mv0DPndybeaEBTSxrU0QHFMuSi1pvcdZ/G2ETr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtHr67ute2mBpahJElvhap342EVZ4dQTm+ZnFtThNopLEH67vS
	EdVpdRqTyzVoxiLCpC8fVHnJnjaHTJiKpB3SehIxP7pujwuS1ZO+3TUM792ynL/6za1WwWCZe9p
	IxklUvE1JmvgZ2xV3gtdUTXiN0dqgyrXGGuu41JQj
X-Gm-Gg: AZFdTZctSzxg5tW65N/qcUwAkGYM5AyqKBeE90n/ss8oljDDg2t+I49Z/3VrS+ChVYZ
	XyEoqFVlMsBuoeHHuZrQ+esb86WbT1IjB9Sz2VPJr3Xrezs4A8cRmyu3c5OZOhSZIB+lLIYAH8G
	17/NtVC0gGuE5HEpAnULOc6oDo53eF3hzCFiGlkBiW2SdQxAwNOsWzIQFfLUNBFUvBevNob/wSh
	XNDW9YjPXmj0Zmo1XJ/+fQZEM9bx7SBsr138azxjmpZ3IsiOiGSenEK1I+nBM5rY6V7jwysFxDO
	iLwEZ1SMJLktY+c0UMeVkwq9RhIzml96UGlY7OZZosxoTT4YLYv4BsMt6ix+LJ2HrKN5sbvnZCd
	aE4zx3dAccL3MkQSiLy33hrojAd4bSHyoxJFCQBJV2QldhtKcK28rx61E9p5baieMXQFUFnndGQ
	plQZZZ2d3O4Q==
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr1118501585a.19.1797621452210; Fri, 18 Dec 2026
 11:17:32 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:31 -0800
In-Reply-To: <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:30 -0800
X-Gm-Features: Aa3M54qdEVPrxmAU6HZNq5qVR1V0Oi1xTcj1Ut-i_MikcvJnINGySCxXmyC0i7E
Message-ID: <CAC0gqY4P1Khys1ycR_UoG255fz3Y_-W-ksM4wD-u3Rx8r+r6ZQ@mail.gmail.com>
Subject: Re: [PATCH v8 26/42] drm/vkms: Introduce config for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:15 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (vkms_config_plane_get_zpos_enabled(plane_cfg)) {
> +		if (vkms_config_plane_get_zpos_mutable(plane_cfg)) {
> +			drm_plane_create_zpos_property(&plane->base,

Three things on this patch:
1. `zpos_initial`, `zpos_min`, and `zpos_max` accept any unsigned int.
   However, drm_atomic_commit_zpos_cmp() in drivers/gpu/drm/drm_blend.c
   computes `return sa->zpos - sb->zpos;` as a signed int, so values above
   INT_MAX overflow and invert or break sort() order. Could we add a prep
   patch fixing drm_atomic_commit_zpos_cmp() to compare without
   subtraction, or cap zpos values to <= INT_MAX in
   vkms_config_valid_plane_zpos()?
2. vkms_plane_init() ignores the return values of
   drm_plane_create_zpos_property() and
   drm_plane_create_zpos_immutable_property() here (patch 27 adds the
   checks later; folding them into this patch keeps the error handling
   with the code that adds the calls).
3. Could we add KUnit cases to vkms_config_test_valid_plane_zpos() for
   mixed `zpos_enabled` across planes on the same device (must fail
   vkms_config_is_valid()) and `zpos_enabled=true, zpos_mutable=false,
   min > max` (must pass)?

Thanks,
Mark
