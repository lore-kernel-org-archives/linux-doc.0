Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621533;
	b=2PfQtTDYaOdaH7ebv3gbe0aA67Mvf32PdYe3fVludKPZ0IIqzLTtKxEirGUs0JLcWXks
	 KUdWXmj8XsE6ItZFV44cxWirf76V/C9/z8+Zr6ucdjwrjnbw1kIPP6XfG7qQwQvfyGSor
	 6FNjcHrrcOOPu0HF/eYTYY2icLlc1p2RZ0McFIGrY4yeC4MwQcDnSuKwAwP1cPYcOw8Jz
	 +vrkfHuOm0bLYCUK18uiN4ivmJcn74NfENKdA3S+rGeEMISOWi07Q3J61k3fQ9CVvz2aW
	 FEc0zissJDKKDfMIfBYs/pIsr9jbMKXOUBeQtavaZ7MyxbUY45/neoWn3YetYSjAd4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
	b=kPhViMwYnnMVtTvmsxKxNL4MheT0hKQ4aniTYk4N2inC9s/sdRIN/TIAZz5m15C+WKSt
	 +QBs8juEXoY6P9tynj5t0xGDYs4fUJVxU/egmo3W3vNu10W5KDXfZW/cKnqtTSnQ1Ynvg
	 yi4gqHrw4fD6WhhhJc6S6KDBTlLN+uWJ1cSgD+hHrlXaPVOmePZvnuDgVbG2TDOmlEah/
	 fkrF63RNDTiLFLf67QDZMFlZGDt8QcMMZDLr05New02O1zikY+ZscSUsLsAtsg9khO2Jk
	 kYatiklFfzd4r7YwXne7eosru0vmjoWHMxTPa3yZg8OlMhrDPjB2SH31G0FMseP0pzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=On+k1ZB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816BA606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=On+k1ZB+
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5604077255bso25649171cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621532; cv=none;
        d=google.com; s=arc-20260327;
        b=QM3hrVukeHP9eo5WioO2y4307WBJx2SAlyc/12gb9ikUaJJaf6hBqcNHWPzLJrp/Ub
         sobozM7WaSPAS77hmUw3uT7NBGj2OSsga46srCuu69wivOvNtBlw9M8eKCbHjF/yhvb1
         Q/urx868JhKSfQIgzJgkBfxUIUi1IAAsXid0Sf04buz3dpWlM7QyvRl0zXNc6VU9hGzg
         pJ/es4D0c2K6p5fEGRLpQGRyp7+hnTEZLJo6Xiwg0y2Ei6mJmRAKK9eYAx6tqtA3Mulm
         45l3TJu59RHkEdaPMhnX0Y4dYRvyU8pLgkOoqN/9l3+sNTUtl6+L1ThSsMpF7E3l6DHs
         mEEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        fh=5fRs3ow58dtQAP0+/DVn+cQfI7E8uhR7wX0bBC/F5uQ=;
        b=l6WVd3KJ9nU5y9XmNogyos8QnKmh/BlPtJH4lcN7BrusZVuJqUiAXGNptC+GCqw1xs
         gZisZZeQjoGksZjAkkz7HB6JL3unYgoSH6S/Tq/doYt8Z51+dcJuqkyhvWbWare3rFX8
         0Gha9ATZNJ7hVfTMYSRH7hePKF78GYaLp6nUArMVD1lsXhubQHScPVOmnS3AAvqVwE/6
         zA18/d1oD2vpCYpMMpcwvleLyRHUs6ISNM9Ndh9BR3JjBlEJRxJ2adv+uTevl32P4Jux
         smIgn4BOCeVJjbbE+42NmM7KeRyn9q+LYdAmcDQGVfyWeCU9HFcKsQFCKF8sVFlqGNp5
         qX3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621532; x=1798226332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=On+k1ZB+9FTcDLpGSJw35frL+mauBnLm4nesUEpyvlxdThhFVFEQvjrnuVVA0NmMPW
         ZdkpVUScD3QcOx9X+ceLg3lEls7670emRDhnzo+9JrRpIhbI/nsXi8H7Ohwyw+vRdB/k
         BYnVn3U6ZlfafY5NE4mOsxGcte2EltWremUeHRF9U3zloxfP0SNM2yTKmizug0zqMdUr
         H2C75G/ZnhWWUjJxCa8qn2bsSuQ18PWJgoxIHgxQ2JQoNrwsQkB+pNUP3Lo3BhisV3DD
         bGDpUiuChL3aXsRY/fMZDGvzKy84MAiW8rspYMYPXRHKUFTBCtUgjMk2NZVxCEW2n++9
         i7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621532; x=1798226332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=tWiX338aIGVTB1Ct+LmyFoQppy5hzakxZlAJDHl4Vn6vSSoF4opWFOxCgGzn1TugUw
         vGrRPvPIg8hcBxFvtERKITisWxXZZQNwNExah234Wz6Li9lNdA6i5/VTyNjG/QTWcIN7
         Tm1X9dMK58zkLhQodnX55R3XwOWPlV8jCbse4robw3t3Jx0Cc9PzagPwPE8QFUkhjUw2
         GZEuAWnE3buXvUEAo0vh85eWrqUEQs1Z55papX5UQvQg9+UHNVVi9N0a+8ufFo8923cM
         qwEVndVtoD2UqoqqRefHVrzS8nTcrFVlLfPKOh+iLnbj9undBlIf82gOIiyeVrkn4P3n
         y8bQ==
X-Forwarded-Encrypted: i=1; AL+hErFNFfpG4tVBhsxS6GaW6uvaOqjY65oEvKP07mxG3IsGvdDFm3BQxOeZmyPC++V9kA/M1lXz00YeMxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHObEaphY3jsPcyZrYgzIQEt2qoIk2v3RJPQV9TVCSWB03cRpW4
	Agoe6E3VtcJ26TXAyg7/06RUgjuQdxRZDrOUzZKlOy2zAU2wYeudZvP7ZTntP5ouSrgQsx95SDe
	Tj65NDcH4nBGsW9a9fIXx4VBalOdjctYaolhntJfP
X-Gm-Gg: AZFdTZcOc3/kDMgouyDmEkx51CVb0aWZZu0pmAiCeS3QQf1OFP1GThj/ei7ODNalAv8
	gRF1XjO0aSwbW8/iGTAWxx382q6fOuS8TQblVCYxEohPixkoQPAHfJh3g4A+gLkEJRo4RyfX1Ca
	8lWq+H3E0piu+gcOHZjEAviDEo7R89tkP/It7oC2w7kgk7MEJJ2VdhBoWKRnBzXMbehCZchP4e5
	O7ugB8U+yULd7koO0w+9cAoh5AwgoK+cwgDgIY7FVTeIErddgcoq6++bDaaAtgm55BzXd4gXP+E
	Te+THEmqi2okgyNZ/kjOXaOlXhB9/cONrYD0gYZv7pLm8egiV8JWfy1UA1vRnwIHjvfrfIYoQmE
	yH953/Ouk7/TIpkQuG7GDZFOv7PpI7sD0bXzLzZB1MRYbcuh+7L4+edoKX4rbx8J2mIzwvoQX1F
	2OJyuxZA0BAg==
X-Received: by 2002:ac8:5a48:0:b0:536:97a0:cce1 with SMTP id
 d75a77b69052e-56050af36e8mr111805941cf.52.1797621531356; Fri, 18 Dec 2026
 11:18:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:50 -0800
X-Gm-Features: Aa3M54o0wK1tW2gcJbyEyJ11DeCeGZoSj5e6EKjuJHtGB58KcT4-PJ8x5cKtUEw
Message-ID: <CAC0gqY4bhzJK=bbbX8wAUGGDMsXW62kPxV=hy-LUmE6=aXSDNA@mail.gmail.com>
Subject: Re: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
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

On Fri, Dec 18, 2026 at 19:28:29 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As on patches 02 and 12, please drop this intra-series Fixes tag placed
after Signed-off-by.

> +			if (!connector->dev->enabled) {
> +				vkms_config_connector_set_enabled(connector_cfg, enabled);
> +				return count;
> +			}

While `!connector->dev->enabled`, this lets userspace set `enabled=0` on
a static connector (`dynamic == 0`), which conflicts with
`connector_is_enabled()` (`!dynamic || enabled`) and leaves
`vkms_output_init()` skipping the static connector or creating a
0-connector device. Rejecting `0` when `!connector_cfg->dynamic` (and
resetting `enabled=true` when `dynamic` changes `1 -> 0`) keeps the two
in sync.

A few other edge cases in `vkms_configfs.c`:
- `connector_edid_enabled_store()` was missed when adding
  `connector_is_enabled()` to `trigger_hotplug`, so writing `edid_enabled`
  on a disabled dynamic connector still fires a hotplug uevent.
- In `connector_enabled_store()`, the disable error branch (`if (to_remove)
  { if (!vkmsdev) return -ENODEV; }`) returns without rolling back
  `vkms_config_connector_set_enabled(connector_cfg, was_enabled)`.
- In `connector_status_store()`, status is modified before checking `if
  (!vkmsdev) return -ENODEV;`, changing state and then returning an error.
- Per patch 38, `connector_possible_encoders_allow_link()` should return
  `-EBUSY` whenever `connector->dev->enabled &&
  connector_is_enabled(connector_cfg)`, including for dynamic connectors
  (it also currently checks raw `connector_cfg->enabled` instead of
  `connector_is_enabled()`, letting encoders be linked to static
  connectors while enabled).

Thanks,
Mark
