Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621537;
	b=KSH+lW0hP2hNwP7h1PDUGV04pThtOf9PipmX3pEehAgeBgcprXjvMBBbfGMCMcLdS+hX
	 945EviY5+btXBj5T3143LqBoLleiDE1dPFSd1aCNlIQwQW+6OS1SWC/nMV4GQeIY4wP1U
	 njkYJNzxicygO3ZYXGeNAJSzZclzNICIzbr4Dq30m93EaoSD4mZvMVEq6nfcekwEZ3hV5
	 2SoFiapTuUPGdNb3scg9YCK0UmRGBTr+gHiW6rt5uA1gDW+zeHGRFEuEgcIgrrGSiw+0H
	 rEhy1zOLyRakwL70nMlqaSvMokvfe3Z6rgBcIH+kSFY6oz6JIprHnwcmMf7KnP5dmyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
	b=y+SXQ2nfpy16oUPADVJXQWKvpJ3jVBEoi/pB8qEpDhi6WF5r3F4Sh+IPy2Pqny8zyWSq
	 ZY6dRvyiMgHN0IdXKtcnYLncS0vNV0n2UYBxEHQYCmWaPFd2f2+GbVNoO7sk58IAywUj7
	 zMx4wm+rjkSiryfpakfLzG5yxdBf3KDqmi1miZMeqHp2s/OKRfBgGHD+tuncxlgDl/mbI
	 El32u+oFgafvNuk2v8Q2pU+Pl+Z2fY2+x+MUMSAk+YgoqLp8ztAzQxX+zSINkTiOYRJGw
	 iVNhCgHN+F21tPiB37rTGpX70sQAigsLW61Or7ukPj9kNKfDG4tDfohDTz9KZLwJaNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMzAEmd4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70EC606A68D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70EC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMzAEmd4
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eafee7931so31886871cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621536; cv=none;
        d=google.com; s=arc-20260327;
        b=lV4S+dXXROZF+Ar/3+gticZBO/5L6o9OxFsNC3851NyOYYFZU5HEeeRM/w1vWbx/sz
         qmu2HT1N0fRLrwm7W/XlO6I1FNRo7LLwk4SCWx6sziPqs95qrIEHgw2AR+5UjT9KKF8h
         K7V8JGTvKRYugNEH60PFfMzhrU2LkTFUmdP+zTa7Z9ZkX+MluNKvyWyIIsgnmmlVDF6R
         36qAWZurh0YI2RmlDlkPyc+aOFBHADMPCf9DkZnFSwOZcSILyp40XA3NKrdEVPDd7CA6
         DCRZRL2EhZL7auFnSFLxNw1vshOYm4/pMntSJH6FlwEXvUjhB71GOaIadlhpcymHZu5k
         jARw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        fh=FQpyaZB3brwqGDKsyN+B5QjoeCfhxWbRHZTQRZUqlMM=;
        b=DU5YztUSkx1SHrvHU7Advr6AWpYUnCpMqeSCxWxBwbdlRFbuXM2aVFh+1VWd4uoR0i
         Wzq3Swg/tKJK1CJ4T6xQ69DTq95DT2mOFre6J+v789KQbXMCyKL9nPq7rJokwaBv7xj2
         hMV38OmFFZZwAMMePisTqdVy1ncI2+mqqxzY77dMmGoka7qJwDJTW3cn3fUDes4+V04a
         e2LkwXZYkJaHhvimT8far+qcyJHSyfnPl0z746KGdhjhorcOXaIKwcA82aY2YNyWCuq6
         1PyswoxJ7pie5AHkQDPQjAVRPAxZfL/xU8aK5V/srRkR8kBJoSMJ2AbZpnQNefKezg3C
         wLww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621536; x=1798226336; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=hMzAEmd4MG3GK2nVyYBrRzzHJD1zznXW799+GU51D/T0bIK/Ljq7q9Mu+53lDlo3+q
         mI3vvCcJn6nEAEOnsd8BXQrIfkBbjIpfQ93KyHQ2VYsgHj6lRajafac2wb07SaIQV9ff
         dzUOUZd2guioueDGe9lTcnsNfGOkDUxjTTeBuCq7do5PNe2d0q2/D+yarZWt0yPjhzFW
         yZqgKuzOjFb306bBqmdojDEw8rRLwmvNLaOmO3TJfXWXffAveVb7WEeiELrs4ly7ckoy
         DnwQ3tAqGeZb0C69pN+q+sBOC4CRQbBWdL5qKFXmPg6pPdX3k4LBXFz78qegsXpbHmzn
         6wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621536; x=1798226336;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=DtLYGe+35w2wmxj1iFbxc6kaPT3TnaeqImotf8NzqjfAQV+HeYT9wMkT4OdPBCdF7m
         MgR7i4yS3oWuPmPt01xv7lRLMYlg+MaShSqXqVnhlrfu7ketpEOhDGt8A8q+JCBywhNv
         XsJXBV8lixom6SjRfgICxCLyXWBCIldVP6I4+t2ltC1X7NreUm2aHGdpMXQ8WQcCcGD5
         hUxmi599VBmq8zhs8R8twcJ0Ta6DNcPFzHMReNPWxOKd+Z0wlYmbvPSlP0wYoulQzJcc
         bLAnVnHgFK0SrQfIExyrA56TccXJ55wl/LptPACIgQkRTf4QFWnuckRj9RAjq9uujuxk
         zkTw==
X-Forwarded-Encrypted: i=1; AL+hErFvhJ3Bpc1mG+x6hRRl0bZBndYD/GVbouKc9R8HCn33a+KbVsQUnEUICvJrQWdSqpyAvs5CFdqcDqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVpTbGNSgyXgMyQ+XOE0sFRnsHxVvHfg8a0x8AKGflJVpL5gMm
	TChPFE3qlwbWkhHTlrnFUKtxAEx0eWMsr/PGpBlsX88UTBvhnhEyZLQg3mBPPrIaX3ejGUoNDdl
	rq1r3glIZtfDvkodsRWTynF5W8Pnp6vVxzqHwzvZ4
X-Gm-Gg: AZFdTZffM+eCyYi3HO+JFL0KLo1NfRhBPDHJYPI0cPl7eA3TS6eHP9Mu7cCrvMlBxu2
	CJhJrpBXZlr59Hc0mY6EJ/9rwcGxrPZ5IUHvcoq50G+NTE4FEHetc2J9DzbTg31atpMnnMSoDd3
	paVFAC77bq1Rs42pGP4SWpOxEIj0iCPh1N3Q0SO6ZRlXLHxVOFRsmhjqHYKk9+DiNm/GKae9Zaa
	MkGfNPff1ojpdSe0H/1nLUvFDhPAq+q5wvdYJIqaW73HVkf9YJHxqmpScJDjmr5jVDRv+nvY9GB
	I0zWclbH7vBPlUWHzLWAy4ZJYtloLn+cTlvqmlGFya0vs/VIzZCly6uWQumj2vb72UuSLh1Zvy6
	+le/nr34hSXq4/R8rFZ4sehzmd+qAqva3z83Wwugd4SFfQLkvTcLaTT0CpRqLcZ6IP537dmtDtg
	PqMfE1FiEoEw==
X-Received: by 2002:ac8:5c8f:0:b0:55d:30e6:8d8e with SMTP id
 d75a77b69052e-56050b36620mr107540091cf.62.1797621535025; Fri, 18 Dec 2026
 11:18:55 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:54 -0800
In-Reply-To: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:54 -0800
X-Gm-Features: Aa3M54roQLS5nVMuChopT2bwuMwH4GlKqazdzA0Kf82TEV1sQEZNjNcCE5JPSGo
Message-ID: <CAC0gqY6a6kJHaLjE6b=78j6gpvzLJv-aED1YT3=C5k2-TYd2Yw@mail.gmail.com>
Subject: Re: [PATCH v8 41/42] drm/vkms: Add connector parent configuration in vkms_config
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

On Fri, Dec 18, 2026 at 19:28:30 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +					scoped_guard(mutex, &dev->mode_config.mutex)
> +						ret = drm_connector_attach_encoder(
> +							&connector_cfg->connector->base,
> +							possible_encoder->encoder);

1. Even before the device is registered, lockdep tracks lock-class order
   globally: taking `dev->mode_config.mutex` here inside `config->lock`
   registers `config->lock -> mode_config.mutex`, and `drm_client_setup()`
   immediately probes fbdev taking `mode_config.mutex -> config->lock`, so
   `modprobe vkms` will trip lockdep's circular locking detector. Dropping
   `mode_config.mutex` here during pre-registration `vkms_output_init()`
   (just as before) avoids that edge.

>  	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
>  				       connector);
> +	if (ret) {
> +		/* The release action was not registered: drop the kref here */
> +		connector->cfg = NULL;
> +		vkms_config_connector_put(connector_cfg);
>  		return ERR_PTR(ret);
> +	}

2. When `drmm_add_action_or_reset()` fails, it runs
   `vkms_connector_static_cfg_release()` right away. That callback takes
   `config->lock` (which `vkms_output_init()` already holds, causing a
   self-deadlock) and drops `connector->cfg`'s kref, so the `if (ret)`
   branch also puts `connector_cfg` a second time.
3. Also in `vkms_connector_static_cfg_release()`, unconditionally setting
   `connector->cfg->connector = NULL` can clobber a newer device's
   `connector_cfg->connector` if an old `/dev/dri/cardN` fd stayed open
   across a `1 -> 0 -> 1` toggle and closes later (silently breaking MST
   `PATH` for children of that static root). Checking `if
   (connector->cfg->connector == connector)` and clearing all
   `connector_cfg->connector` pointers in `__vkms_destroy()` fixes both
   (or under the snapshot model, `cfg->connector` goes away).
4. `vkms_output.c` checks raw `connector_cfg->enabled` for static
   connectors while `valid_connector_parents()` checks `(!dynamic ||
   enabled)`; if a static root had `enabled=0`, its MST children pass
   validation with an unset `PATH`.
5. `valid_connector_parents()` allows nesting deeper than 16 connectors,
   then `vkms_connector_build_path_property()` stops at `port_ids[16]`,
   logs `"possible loop"`, and leaves `PATH` empty; enforce the same depth
   cap in `valid_connector_parents()`.

Minor cleanups:
- Check `connector_cfg->config != parent->config` in
  `vkms_config_connector_attach_parent()`.
- In `vkms_config_connector_release()`, drop `parent` before dropping
  `connector_cfg->config`.
- Include `port_id` and `parent` in `vkms_config_show()`.
- Use `%u` instead of `%d` for `root_connector->base.base.id` (`u32`), and
  check the return value of `drm_connector_set_path_property()`.

Thanks,
Mark
