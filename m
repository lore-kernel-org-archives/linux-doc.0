Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621442;
	b=dRHeGmp44Qv4kvrE1dQpxLaQw5YTBKKJ3IGvi/83G23IiJXIzySm0wemroAS5j6UVYe7
	 MjZNJVLQ1PD+JAuATGD6nedsv+D3qmkWNIMShAY6MGc2qlSphWizU5wdw5N/ZmL/kvcil
	 LJDnaFBQlCBlaVl3hAgMTkMADmuskpvRK4nS1zddXvFSCXW1kMFm3w7Z3eXkirotuLA7J
	 xgqbJboXBNg/KCAcr01x5PVNpvJQYy1CsW/iGdJnTDxGuQzeC2TBvu+zBGSCVZ+RKOUO5
	 7j+o1jvkpWv7Kt8IokdnI5NDfWm6UNpD1QfDAqYAXefbLUQStWyZGs8TVsu1z0TvrFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
	b=D7OguVCMhVKt1uDvFg5RIeZcR4H+TMhhDLRowQ5etmZ0ntH9xCF/2aXtN2+BVc++hoG+
	 hyfpSXq/loVst4LrH8nng+NOBeR8CybJExEg0Jt56ltVk5Rhh8r0ZNzAd81bHOus7OSHS
	 o62TyUDtbTUzGH87G2+VJn/aZQ3xZ10u9eR0WJkx0IE/OX2VtiRA2JHBMSILEI4yBdCP1
	 dsSAXPyMcvk9ApDjT8X9gsvtnae+oRdp+WswFqns1D/gcuYUAlP3itusarF5gMSBRYEIV
	 fVV7rYdgQ/iwhveOtvrhfMniPZEjS81fvHOtii5Ib/9bo8YAYxkjfJv89WD+G5xNGXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtxhL3He;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FA6606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FA6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtxhL3He
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5361e313e63so23541311cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621441; cv=none;
        d=google.com; s=arc-20260327;
        b=AE9ACk9eDzwNzRV2hU1TNdIMatXS82pvkbr+BAivcwn/dsCCdC0BDmWAg9pnT8g39t
         lXOwAJy/wvpYNVdrTGTHrRynexvShFDKFPH+pD5VH4a/mDMJBJbKU8t02Ex5scnZMU9O
         cLQF4fZHPtHeepPN8R+/RpFDQbHhRFh9qr4QWIg/vQOM6JaQw2ajfYZei8l3PTj6QNVH
         6qnHvutEZN9pAA61bA428+7cNXbvUxh36bw+AMeqJj48O2qoUqgCU47oHy1EeDruQAGP
         h1fBWWti3ZDYhOVObzO3tBwxX0AXU/OIyJNeptC9NFmDZNi3fUnMLlcLiM5sBARd3hFf
         NlDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        fh=cQn6r2HrTG/J1KuFB+xorsuoEHdunq7VHoPllKpAMuU=;
        b=YLZXsh3jCfRPDGNHE2QrqOUMKbgw8wEruinMwznHyLIdoIVMtbRoe7HlZrlvwxP5Gz
         30I3xZIPPAscKuyBnuOZizakS+BXPCkgZyOlYpGRYYZAe0DVnG2JD7hvtMzU5E3apAKc
         cYXaXu/KmNTRmUNJykan60/si94wJU+SNRM5BfpUSUT8ZpwrVBIeJs7vEUo9hwZwe45m
         hKOeBkibq8uM/mEJH73FTPF8gusFQofuUrkEqwBdt6Vo7+cbB3wGNsHwm1Z6SNwI8Aj5
         VIAmEnOG8N6r/CWQBIOZNkPMFXqsZ8lbvjY7JxG+vxuL8zHw0M3Qwjj1zmqvgv756jId
         bbmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621441; x=1798226241; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=PtxhL3He/RoNWsBsmkkRrOqTje41NAh74EcnhQ5GoQ7UV7L8OXn2j/mPpkVSPmlrsz
         lNlY84b4Lqq2wGvBkzYEqrdiFvDZJwNyMPt2LEfeP55iEzv5WMt26GeL6ynEw05AOi2a
         IvHfSbwRiivI0MtsfMKd7lFIxmGabdzEA2vzeXSwoifuP8bXk45YhpcVQuGZVwcE4hyY
         nuL99PQzEyms7HiQCalbKLyhWX4wObgG0as6a9bE9/cIYp7/x7GelnCz65NUfyi2sjqN
         1hZIrmx0OAIztuUGFzNwdXQKKtmQ3Nq/bob7q1gURJfhiPeG/KTuaHAfN8/avXP6714Y
         EyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621441; x=1798226241;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=NyPqciB5gcUYy1o2s+3QaUWWM9R6iDeECXG021jEzrrBW28M2mW7hyqI2BvOrK2rD0
         gnnuTA1ZnNqok0fSFuMac4lOo+bl7wvrM2z5ihWrW416qdsNkKzvMZUTa0MDJJVN1qVc
         0axJ8X7k/bWV6gHzCuJjmtx1PqvILZ8U4xdPRZPl9iN0VDI/uVD2TxTOpadSiQG04spv
         fGO4NPXWPUTOjVnFXOfkYS6/Kkhm54c6XXNwMT9uh2YqsdLU+K+FM3DQ+3ZFkU+vgZrW
         8HpHEnU0IiHSqwVf0LjBxUlUGCLZ6FTaR6GiFm/+/uJB2laOYA6iGDdTlCjy1rRMg5gk
         XX0A==
X-Forwarded-Encrypted: i=1; AL+hErHp4DYSnD/agIHDGo4qsLbHIW6K08bNoM4amlgxOs7kCTHfCHzxFjHEzqCg2wcraAwfxGp+5q3rq6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKSSRqSfSn7S9rFrI+O0D7dtZKHTuYR8TI/LS4JxOZ8gm7jJA
	14v2n7de8mZim4Ud092cZpQG5LSssHcACTYP8wDKocS5+nRDNqQEzIey3Bgh5W7MF3yVf+c17wS
	/P57AxUaHGqGE31SiqP4mjOOcyaKdVPqm4zgiDiWh
X-Gm-Gg: AZFdTZe9KQb964qunW/D01+mmwGhHGfOGxFlYQ0hTYFb7rSvtYbQDYz3srNOegZ44XZ
	NcTmusf4ygDmgCd2iQA4x/KKqC79PJ3+4EI8xuhXT9EibMszP4jD6Vb8PxSbOuBCrCtXyuyTpiT
	Q+r0VdTdH4PprBs4WO7X4VWXFbUdRHURPiqktFG9Bt7jSHkd04Uhb6fEJNjvL4cfwsxVsX6JUWe
	A3zr8MbZmh2H+/pZxJ9GD9dZDcSNlzPSXprv4xDUa+DJtTy6rLwwQpN/czjxXzseehsmnMuH5pS
	ZsYUt2Zx2XYDwt1rE7OUal9erTfZMoagOeXO/8b8TKj0+x86j12JW3FPhtM2USkJTf6pZyFFjWO
	b09unFITaKO47THlVwCwl6Qc4c02RYXWZPK+2DTakEzPYTSYM7zQhU9jYN9yAxEG5OW3M0JS3hy
	GxvxwL0Hebrw==
X-Received: by 2002:ac8:5f13:0:b0:55e:c53e:6b5f with SMTP id
 d75a77b69052e-5605d00bca7mr56817901cf.27.1797621439874; Fri, 18 Dec 2026
 11:17:19 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:19 -0800
X-Gm-Features: Aa3M54oM9WVlF0Q2-69B76p_n-dQK-3kSkfnxhVEdy_LzbJCvablx1UWuCAPKJc
Message-ID: <CAC0gqY5w26d4-O52TYbWWagEW+hC0WaQSJ9k=ssbjTM4f8yPNg@mail.gmail.com>
Subject: Re: [PATCH v8 23/42] drm/vkms: Introduce config for plane format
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

On Fri, Dec 18, 2026 at 19:28:12 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
> +				     vkms_config_plane_get_supported_formats_count(plane_cfg));
> ...
> +	u32 *new_ptr = krealloc_array(plane_cfg->supported_formats,
> +				      plane_cfg->supported_formats_count + 1,
> +				      sizeof(*plane_cfg->supported_formats), GFP_KERNEL);
> ...
> +void vkms_config_plane_remove_all_formats(struct vkms_config_plane *plane_cfg)
> +{
> +	plane_cfg->supported_formats_count = 0;
> +	kfree(plane_cfg->supported_formats);
> +	plane_cfg->supported_formats = NULL;
> +}

vkms_config_show() reads `supported_formats` and `supported_formats_count`
under RCU without taking config->lock, while add_format(),
add_all_formats(), and remove_all_formats() reallocate or kfree() the
array immediately under config->lock. A concurrent debugfs read can hit a
use-after-free or observe a mismatched pointer/count pair. (The snapshot
model removes this race altogether; if keeping RCU, this would need an
RCU-published immutable wrapper freed via kfree_rcu().)

Other items in this patch:
- vkms_formats[] in upstream linux-next no longer has DRM_FORMAT_RGB332 or
  DRM_FORMAT_BGR233, so the vkms_plane.c hunk fails to apply on rebase.
- In vkms_config_plane_remove_format(), adding `break;` after moving the
  last element into slot `i` avoids scanning the rest of the array.
- Please add KUnit coverage for add_format, remove_format,
  add_all_formats, remove_all_formats, duplicates, invalid fourccs, and
  empty-list validation.

Nits:
- Add `const` to vkms_config_plane_get_supported_formats_count().
- Change "too much formats" to "too many formats".
- Drop the stray "by VKMS" line in vkms_config_plane_add_all_formats()'s
  kerneldoc.

Thanks,
Mark
