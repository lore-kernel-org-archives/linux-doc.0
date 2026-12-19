Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797665086;
	b=xTTKAJpg6dbtNb65mIQB5vJ+EpxIZxIj139n/HfywjdlPmtXEmAYdvqHBfiI3V4zomaY
	 7eLtzHsFox9Dan9uRJRjEEfs5JwCUsUzIxmdqMz89m2PwO0YUAWVBXkYoyeKZw799JRIP
	 RZshtwTVRG9TZ6RLqBYjD6uO01A0DS7uF9ERRisycZhGzbv8HgLYMnqEbVhy4iupph1zX
	 38WmAzWNVBaoOD+LECuxTemfdS5ayh/tqfgOUjz1/dwfv4SMN0uqRAe48PwQSB+m/l43C
	 qG8VHehWRxPjHuzwCzL04RLYqBGi/uxSSi6OBR+UJdXUL8rjYHzgQ5c7/4l4RpqBWjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
	b=kshUnCuMY9QBCtLvmiHjMR63bLCbb+Xa7v9Kv+26Bp/dbDISfa2CS+E1LPAqypxJuvYQ
	 ZOOAtzUEC0yiIHvPmbHKmTtSFTRR5jlrgsASkyZ/o9z+KoHGVTEGU4oYKFWrvRyjZV++R
	 7DWorcMTDOFTNOdVa0qSf3THwgYDfGrjI3aain6ru9jTMWDpP0sn8VOmfxaTEmzA8kMIr
	 GZdMERKJNAPDlFYrbRzttrQSSaX5CjYr8+fRZGlijEamWg+ws/WKDLCM9CYiv/R03rGqz
	 wERWMqsYQ8YsNZk2LsIt9I9Vy1F/s61DWZr/9YN2IDyfATNUcwNdQI0wju3GoTEOFTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMFWlTTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67072606A333
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67072606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMFWlTTA
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56030093250so39565531cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797665085; cv=none;
        d=google.com; s=arc-20260327;
        b=nK7XEscDYhgAw/B0BSKOvQ78ljGikjcZiO6KW6ffjRXkYZaPP0jxW4bJuir+Xjl8S3
         DVSrGIz4/gJuGWCRfUQlwbszg5GSpY2CXYKJJlmJpm5Kvh83xB/uQebfEiUPRUJ3vjSu
         EfsjxXkh8LZiYDGuF3SOemVa7P9LXBy2QIsDc4bO9Hg2Yg1XueBI4dZRSPJQXe2B1dhp
         8FkmD0gu7cFYOazN8aZxiizA8PXpN6i5j7hqQMZKO3hKW6iv3N9zlb1pSLtXBuqv2GAe
         /GOudE9yHA1oM+D2J+63IePojErgYb+D2I5kWuXc4zq5EUfjK8QT/v/YsQDhdCoTCEXw
         xu6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        fh=fby887dkxtr7Q2dabh0ujropEMHgrRvNVQ4HsOvlKb0=;
        b=dNkQGXEyShFYO/AULh9Ug36ahX6/T6HCkL6KqToqX4/pagZet0hKdXVNBuasG+3n1F
         ZtkDpLw4MKI4zOI3YwdH8ibtikaTglJ554lWjxcPvWlgBJnkqJOdM5FxwXr/XI6fPtZD
         sDatizOtErkcEK1OsIdDPtrKsXTWRy0E24IzjyXfMszTZn727kEK3g7fhpAKEvrqm8d0
         n3IrBPE/IjWrKNBJkuExlgXkOvsb6ZekUDCV4tJIJCZjMZC2TGv6tyqToE++zc0cKTrP
         aJx6e3TTCSXhQpoke0ocDVZwxPgBxWPQaCmtL386jMSfJ5AQXJZ6pmPou0B1mO3KZ7my
         bRwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797665085; x=1798269885; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=gMFWlTTA97aGT4AzOH+iGbZLnC9KOMGVNIGCByub4m9PwkwIqPM0B+mu4woIBMVKfh
         eQMCWyTxAGq/MKpwSjIECBZV8tn1FCf+IH2sIjrpv8LFsNFlhNxoa2hpxT2tiYSFve8y
         7nFviO7+YFVoW23betDum2H1w5VY0vzLFKs7HFaUV2nth5i8mgXxklenlEqioyolpBY7
         gqKIjZQc+hW/sRwBMD6tzahilV6TI/1+N1TjVu9v9LlOcuKwpEHvAYEnl2W0K0yj7g8F
         whNJI5KKb/h+1bKSW3qF4NqOH5b2YdbVKhrpvie90tRPXB0vzm3NvdxD0Z/oAiDtqcK8
         2Wkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665085; x=1798269885;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=XTqOSspv5GKKvcJNgaVO2wwL8zKVKqWKjZn4fwqWAsmffBXitALCjPD42yHIixtOEr
         G/ejyURbQmlv8PpWOPcbhFyL/W1Em6ZJT+ya6EfFpyMeXRS9babnyiWsp0adt61KFER4
         IX/sn3o5WeurSxFmCSzjuHg+yrLhE9nvwLQZpZYj2laVbmGjyigR/sgVWQA4RyVEm8Z1
         FBt6Gy0fNe5x/I7fFErl5f0X9Yz5tc8r81IR73za4Hj8yEfNSiskMKeZux5B8ERXUhX3
         LLyWC5EKeNOcQSSKtbUFl94rm+3QDRu8hZepnQDRUAos7FfW/R6lHeLqFY02X7hcE+lm
         Hpmw==
X-Forwarded-Encrypted: i=1; AL+hErG1oi6FWCeVDfB/WfNZW9GmzlkgGBvMe9lePn3J+ERLndWjWNJ3Bu98wtNhTWjbnZ0BT1QQR2ZHgoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtPEOncdM1MizlB5oWmaWyu1NHMkDfSKL/wftv7+ssQ97XXddK
	kj9vI8EgzEAOIWfq4aUjnpEqFOunFYc/He77G71i6ei209IRv8uqzSxo/E+3e6OQ9g9qLsd6iHS
	e0tuUU9sxlCEMDFegS28t8RubY9/peEsPGVaHShnK
X-Gm-Gg: AZFdTZfJ9XAdRoiVQ5HbWw3hQ/1jJ5915c+CjkDGIj0pfVITahqEmBj8cPCKglscwIa
	zYgtR4Q2lcVOCR+GO/Dszn0Y7gH6EA5lAm+5Rc6TR9qKnyyb0e8EKyQVcRJTx1alu2zTVgyBoJm
	KmKt+F/uYD/uEyfdM0W3zC1qkza9gQLq5M6bDXXQfVj1F3UTcuRzX7wDaU/ZUWvAATbg+atRtK6
	xaFDNy2QFuzhjteKRftVl4gqFltink5U1P65fqBu9AydzDx29mwCkTBt++x077L8KX4oCkrMAsn
	o9E25H2reRSOtT4eJ66AdAyPViwqfy5fLgUD/AScDUpgPOrcyUFIPukVL+4C0DULUU677uD4jjo
	WcwAw+baYyhb8Cs+bQIxM67MtcqMn2NdGHgfqvZE6KI5uV+jHjDpKAlssymD7OlEO0l0dPFVWI7
	Us7fVESgJ1Nw==
X-Received: by 2002:a05:622a:1baa:b0:560:2430:f975 with SMTP id
 d75a77b69052e-5606c4a8b84mr9223071cf.69.1797665084795; Fri, 18 Dec 2026
 23:24:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 23:24:42 -0800
In-Reply-To: <ayYItNsuTvvbVrTa@Oarora>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com> <ayYItNsuTvvbVrTa@Oarora>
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
Date: Fri, 18 Dec 2026 23:24:42 -0800
X-Gm-Features: Aa3M54odxvKwC4uu55GzDfJV7IXEZDTL-ly_iXUsEoY471BWZ2qKSv_605p-of0
Message-ID: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Harry Wentland <harry.wentland@amd.com>, 
	Lucas De Marchi <demarchi@kernel.org>, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Oarora, Louis,

On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
<oaroraetimis@gmail.com> wrote:
> I'd like us to start by laying the foundation for VKMS: separate the
> ConfigFS lifetime from the drm_device lifetime. The device owns its
> runtime state, ConfigFS only builds the configuration, and ownership is
> handed over once at the enable boundary.

That is a fair point on avoiding two mutable copies of the same fields.
Having the drm_device be the single owner of runtime state once enabled is
cleaner.

Two questions on how you picture that working with VKMS's runtime paths:

1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
   ConfigFS ABI while the device is enabled, and live EDID swaps plus
   dynamic connector hot-add/remove are core use cases for us. If
   ownership moves to drm_device at enable, would ConfigFS forward those
   stores directly into the running drm_device (guarded by
   drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
   copy, or did you have a different interface in mind?
2. Teardown with an open fd: even with one-time handoff at enable,
   `echo 0 > enabled` or `rmdir` still has to tear down a live device
   while userspace may hold `/dev/dri/cardN` open. Holding a standard
   drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
   drm_dev_put() on disable/rmdir handles that overlap cleanly without
   any custom kref or RCU.

Does forwarding runtime attrs into a drm_dev_get()-referenced device
(instead of keeping two copies) match what you had in mind?

Thanks,
Mark
