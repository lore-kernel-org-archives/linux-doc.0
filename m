Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621293;
	b=uNFY2E4DNoIqv2/FPlpSZJyao7qbFRWB6UR41AxsrCArqoBW/mYsAzHdMkR5j/JO0UCI
	 Z4YmhIlRIbyUNqEgYzCkt2FX4xc5ym9BdLpJ0EbyBwlpMN/lDOyPP1p+2NdnKnrgJQLMW
	 CfqL4petib9pAQhe7ShCz4s2o9bVHC3RS7IN0VPqpNniQKRpRF96llBY4sZpKvDca3vPn
	 jj2BJdzn3JhRRD5L6KGNBlFG2n5CvQhGts+1qZPAHRUtR15a3M85H/xOy+Xvs448PFfjm
	 4Y4DShBox+bj432sHWJelAh9xBf5UbXtR/9FByy6rd02/riCfVgy6px4bPRw7Ie/V1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
	b=h79sFkXFPRNPTd+tGskFNEzFjcoHfMKxsQ4AG6w8BaMrWS/5AbzX32aTwG/D7Fx3gFUX
	 G64JokyrP63zB+NBO0xv6xZsI890xjWI7CQD9pkPVNLaK872vJDMz928AMzkjLRQzAkQy
	 vXPqqNz94z57M+CxGhdKRye3stUri4xVyFLTz+gnTn+IDOO02E7uW/cUPT1Bwj1ttXLQs
	 aQF0G4tA09h6QGTQnuw/oY4FfAHCPbySFjyHGRvPO3aZnLaIH5bFHecLh6QVaD73Ga+mT
	 epq7e8NQKLFWi+boGujKhLZV6yD6Nf4JJEPdvyFQfcUxdnqyuujP/nnJITaIqQ3hLoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ovsvRPyF;
	arc=fail smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EDD606A685
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EDD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ovsvRPyF
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f22a8515eso185459085a.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621292; cv=none;
        d=google.com; s=arc-20260327;
        b=EavrUP4SadSHjmZlTPofFUmG5uy+sQEpFr0TJFh/KPdUsRPlgudIMicoZ4oXIDmWrw
         a3qBvvigYfZyRNfDrsEARfHvZXK4S/gMJyh+ufVGczUpgga57zL4/tC5QVqLt6zkm1yE
         r3h6xoSwLeMKPPweg1N2YNTxSu/ENZl5EbLGVXEiJ41PyvaoTxONydTdH6Rs2FM8ejls
         Ql6gV/rTlIat+1eRV2bX0T4Piyy8XzOzbSdoXLf3amjtvzbjbTmW5WxSkYefMnDQzRAY
         nmAHCwb0rp9X1B6RZHU7CJAQH5YES6jnLRfeX5EceRf+cLunjoytgYO8S7TftzBIHskF
         OuSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        fh=3+ObVmxMIdqbdZyV0CjyiEQQALaLrouzyEhIzJvGYSM=;
        b=maN1Ky4NhMg7se0pRgGeI+MC3DdNjcoWVb5c+/NQLkcYEMCvRJaWSHLczgEmFnej+M
         BnDiDJqzO/atNYEjyqNPKnqEUqgXcPgILtSZUzSozM6dlDFfx91n0WHEA+bwiBz+HMgr
         5aEO0fOpm+X312JtE5HRI1Or/TvFRn0srDlo2lHBrgdmj/+QeMvMLyqtmjtu1VU76+8O
         uxSa9WzDY2bepe4a0KvH7CwDrNIqm1/fL3ZvT7Mi7GJoGs+01Ug7Ze780eXTDHoDo1BA
         A2TiYjGmttKKnCMNh1RF7kz7+pf2fVx+nqcSCG/8Ov20q9Pc6xj2/ETSRmioeCnIO+8V
         9TLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621292; x=1798226092; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=ovsvRPyFQRyVd9vRlq5c6qYwdPA4oLKgT85ptOpwVeQMJm3Mo3V9jEZO6xSMjocJbA
         UtM1QdvxKcYkeMRi2gNn+m92OS/r/KI8pevyQ73ElASSP7VB4LRMMrmJxjyvvAQi9dsa
         XPmmSX0JATYBPhtjHv+TDkcdyz1P1mhkK4UFGMyIDRuRQfs/zGoQUqbXnU2zQjsPeXDh
         z0JwVljAT959Ro6TroWRKyECb5GDF3lkIILwrisX5aUWPXtoNwbH/kcxHRKkZfjHXPPT
         F4PJou9gPvvoC/tQ1voNdlDsXbgdceIhrLeyNuQ9K2k2BC+sUxaMP47BpIZ1DTHZTjFF
         q9Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621292; x=1798226092;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=nEI6cf9nTztOt/f+e2sSeKxznp65BmZ2kQe+iRhspHa1lm4JHHeVvViYZTDRhG9RBK
         Ln/M8rxsP3xF15qb1SYY31PvFGp/WxpV/I78lJa3ebLXewnN/XDLhioVct/w6V2G4+ot
         bpWIFUjcnU1XXdscq08yzzBfz5Oc2eaXhwSW0ia2AKO1ekL9Igp5oVLRuQiz1nCjb2Ck
         V5p1P/8D8e46mZtaJsBtaGgCf449VZHSLM8wx07I0csxYdgtmC0+OqMdnNAOhmqzk8Og
         NBbueYow52waG+aeGkAHueB+p+NZS3q69XryD9LuKK91sfyq5ZAWcPqAYK/VYODZ4Wl4
         tFUg==
X-Forwarded-Encrypted: i=1; AL+hErGJvuyaZ03eFpbWvKGfJpmEa0q8VMHZz4RLEMt4NUrYHKU8kKa0GF2HJpqrclLCCi6WJLS3bc2sz3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDFoWsBeLdhhQC40Os4nBJzQQruzmCkKFWmy7A65gwSkfzHxD/
	okyQ2rX8kHfS7TINafNHrYbfo2XV24SjtoC+raivVM4IQRSQJdv02nws+j3Cx2gYEj4GT2NPlJi
	8C3dePRsso4+gGTtPkx7aw4XB6h/nzxodcvMMtntw
X-Gm-Gg: AZFdTZfGEOLVmFHAeViEWVBS/LCJ1gM9jwtCERUQ+qO2y01Rvj9+RSvIn4tWLOoGbHd
	0kyDvkLh6nIPN3rO27TmrFCQri5MhaqGRKW7hdSVNf41MWnn5OkyvO3miWKaNkfFJhl24x5wASa
	CgxIFA3MJjevN9VrLU0m8Gt3rnbLTEUTpaDJVXIQUy4YtycTGwR+uZUA5mjDYdk6s3d5o9meuey
	o5yarWaOkUhMngstRj7ErzND3nSuTrMl0Dvmgo1vZkkJ5GlQH4jXFDPDaUSvvXgrtM1m1Z8KT5E
	a+TNhoE+1gMdalzIDw22oFytpJY1vbGTvKQoAnsoN7ipdv/dr3BHHsJ4nrcdg0hVLezun/9r9R/
	x67DdDbkL2yLesl7TLkopvrELHcGw3ARntFw/qZ2OGqN4PVeO0mroA7S3QvYrvPv1100mTAo1JC
	anvqHQ1aIhcQ==
X-Received: by 2002:a05:620a:6301:10b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9504e683075mr421606485a.56.1797621291264; Fri, 18 Dec 2026
 11:14:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:14:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54o8SBrE-1XLsoGxclATQJzinmpUUVjwluv6jgTK5uBgH3Qm_U6T_lXMi0I
Message-ID: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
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
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> This iteration adds a series of configfs fixes. Two or three weeks of
> locking, RCU, mutex and refcounting work later, I am no longer sure the
> current approach is the simplest one and I am questioning my sanity.
>
> Can someone take a look and tell me if there could be an easier solution?

We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
we went through all 42 patches in detail. To answer your cover-letter
question directly: yes, I think there is a much simpler model that avoids
the RCU/kref/dev_lock tangle altogether.

Right now, the complexity comes from sharing a single mutable vkms_config
across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
the last userspace fd closes) and storing per-device pointers (->plane,
->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
Because DRM callbacks read the live config, config->lock ended up inside
mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
krefs, unlinked, and rcu_barrier().

If we instead snapshot on enable and push runtime updates one way:

1. Under one ConfigFS mutex, vkms_create() copies what the running device
   needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
   DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
   side points back into vkms_config, and temporary ->plane/->crtc/
   ->encoder pointers stay local to vkms_output_init().
2. Runtime-mutable attributes (status, edid, edid_enabled) update
   vkms_config under the ConfigFS mutex, then (if enabled) take
   dev->mode_config.mutex to copy the new value into vkms_connector, drop
   the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
   get_modes() already run under mode_config.mutex, so they need no extra
   locking.
3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
   (no vkms_config_connector kref).
4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
   config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
   live ConfigFS struct.

That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
is never reversed, and drops dev_lock, RCU lists, all three krefs,
unlinked, the encoder snapshot, and rcu_barrier().

For splitting the next revision, a 4-part split would make review much
faster:
  1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
     and zpos comparator overflow fix).
  2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
     12-13).
  3. Static plane and connector ConfigFS attributes (patches 15-36).
  4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
     note on patch 38 about dropping live encoder attach/detach).

Note that v8 changes a couple of ConfigFS behaviors we will also need to
adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
and requiring edid_enabled=1 before edid takes effect).

I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
11, 31) and left concrete comments on each remaining patch. One disclosure:
this review was done by static code inspection and checkpatch.pl without a
live kernel build or KUnit boot yet. Happy to test the split series on
Cuttlefish once the snapshot and colorspace/EDID fixes are in.

Thanks,
Mark
