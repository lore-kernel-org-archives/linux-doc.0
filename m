Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621518;
	b=PeiOYV7Gx6mv2R4oodUPxR/ridg8fnxHDUAJJyRWgFQykITARuKlQqQPU6Zt9LZpbT3Z
	 eKChvMVRsexs1TL9E6kfP1qyp9autNzO/w/7IroVWG6GPqI0GE05w+MWbDB+O3Er9H1Vq
	 QxTYwDRPERKse/sBS63EesX1NwmNINRF9fV9C3dSPDs7KJzta22Xtt5eEoj2Rkv4ObLSJ
	 eBErV4TtBK3JkAc7f7dCyEKreXGnzja0IsA9RBnAjqJfJL1XIw5nEykxoGijX3jUszU4i
	 4JrIj1mfDqAY2+vMM/DtTYsjwy4o9lTjolkIXlua+/j8UeKGmfLDd7Yf79vO7Q/sx0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
	b=XhXrbRGBhU9EyRmkqFwHg9BueKnRhd8z7VkHHwY/2CcxkqgBq7jBSNPbatEFwKRLxjvy
	 /RIS9TfbixvaExbZijip2FGx31X2Mc3Do67d2xoLsQcwPJW0JuSzdjUp1/aRge+d5M6Pr
	 TsNhkn/nZ/987C0BO/zkPd3a0nz770oQMoLxFBnA6dJloDl4faRbbMpZCQ8nD/WSUTxCD
	 jlXlelvN2fINPIbez7iW2giYtoip204k63Qfr4XyP1uAgvXBe8ccPGfrVNwuTOTfL4DA4
	 iuVNAYHakzSGMBtHsxuLvNGN7ihuuiKHybZj/qdCbnpj3ulTNJWAcMvfRlMnZ0fZsrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVW4b5Of;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D098606A681
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D098606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVW4b5Of
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2049ea7aso167553485a.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621517; cv=none;
        d=google.com; s=arc-20260327;
        b=nCpRxHLPEwokLaETtzUdvu5UUE2FK74R/agXgyCEHykioZ4v/JeZFzinN1glM9Drxk
         KnRAq7NZ6EU5Y4bQaV8qQPXEajAqu/mTUF3Awm86O+/8NXV/ny+ocHimC7spgts7/tjW
         WVK2s+hjFBsbXfsTooA+toJwr1B5E/bTPMa0hiJ+A4mGi7ga2DVj3ENftDSYBGYg8oHJ
         TRbzrZTRe8Hl2ggo4fX3SSlQRuJflvc9kffA77lwdhBzcCgJ1cgRneIGet0AM+yy8BzQ
         gzMuanoaX4d7n0tzD7Ak3P7HI7J5Qk/6bOvY8BAkz4+sGeXwOTAvCgzh+nBi1kNI8yE8
         gHWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        fh=xIHdEGX6lppSYvbE8i7T/jufZj4jTBlFoSviyamBY9I=;
        b=oNOa8+uxptoK/IuksJ0S0UF3nY3faotlMfFeEjUfCD4d/UYlEOJ3vznyTcKwCLcLQq
         sz3KF4MnvBuYBOR+IRrw9eeCIspgX7t/tGj5yPo5mg2vEGOQwv73kvs8/BBrEdsaKu4K
         5tj2MFpvzPEzWTJKqK6fLaHPSC4ZFp7sAgEfql42wlfyT8LCNGzaMzHTBxIVdGgyHYwR
         iGECLCcR1D9m57NbAmMvKsQNW7APPF0BbFwW61tGOFYYBjbppzsg3Nw2+/b1gCH4qTR5
         MwiPl//29I6ATwdU+3JlYbjwYqgge3dLdnITkbDWmD1dqCx8zBBoLr4ULiIoG+fZGj8l
         TDbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621517; x=1798226317; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=nVW4b5OfVJtxhnODqueUWopZyRDGohVNt1io2W0RhcyBA8UObV2rcg2VqmbEEgz60o
         Lm8l5Vj9mWPFWsmk2LDbbwGcE1m4oFPSwqsqJ1qmVQCHgUslahh0MFXTVDrJBgeid2eV
         VQV9tkOYyT4VlYNKjLCwRUYdydIJDvHICtbIcPuDP3Rqnd9zf0u1W6qlNzoQAyKJyuck
         9L7XqzploT1R+rzGKjdf6Wwipd/U27tltu78tbbA+HhmvyEX1dMb3jOUUCmmbeqHhJys
         Z/OW5xaNzxoqTTeUCHxbfQctK4zjWwo7vfWwzliNINFfyjnZbJOzQAoQt4qMUJDH65QX
         nGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621517; x=1798226317;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=oQnE4rL+qG+NeSxL9BWhqagsj3ZwY41f5PdCQj9NixlubR5GlukZ6o/lChkJmHSqVL
         YK9AqY60eXew0OEhzI+GVmMZsTqyPXUNwd6tP4yLSg37j5fR9Ctzs+4frpOqca8kMptE
         PjcCbuKzdLhyQoTrZGE4ci1j3lCXnJO6fe21pP6c/FBR6h/mSyPNbYq4f8bbys8g4Dyu
         noyoHhT+argkNB2aaSvZZ9lulB/OmBwCPNRuX2xUO5ZxrenXuS6jYDADE2ZNx5sh98lY
         bBgxooGphnvdfE5Ik3szyroCdgBMuoJlSn8gOACRp2V8C/XzXC2gVtfB4FNGiFcy4XAF
         rzyg==
X-Forwarded-Encrypted: i=1; AL+hErHX5hOLvaDAy01jorwSM3nGrn4acI3tuWUd9p8jiEsAbEgBOaIbfVPOaecAqeYy63zaBipq+17ljHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeR9cr5jid9n5i8O6la2kDUtPOEgwoheRYibAQuHklfX+OqYR4
	ahbQnQVhYswXDJx+lQtfTSKu1yeS3Rk13QQfoaIJByzjaDvKSfgKidQ7RRy5HCEd64VG9+QFtMk
	ycNt2X7QNSWEpiBj/FSv3gta3jqvr+jiTWs96rC66
X-Gm-Gg: AZFdTZcNfpX06IWDhY/1znvg4RxHztaPCeYhmbe1bLk+QEaTb5vsrbfS8vZ5N08dl/p
	1jyeJhPJFVq7pwuWwERcv/smUe04xp6tTSaoz3mLbBnVocf9H9VM/Wtx7roCHOu0nieDDOlmr2U
	n8oP5x6VP6kHPGD4rJYo9eqSSmhOOjT6u0Cmd3hr/yZykgfUnLO6AUza9citIY+taO4MZtRHud8
	bK5W+BvCmddTCI70DFzVga9lcY0NFjROqLj64gmMuBl20ToEBqWHfjTe67iYfEWFGvTRt++kzbD
	gdhxZ4WJ4fyHGza1pXH2l6qOkbiZUsi1It38ULWTLNONciFOKhk5s8MRp4S9CvUmz3+5Q+SSO1X
	kEFNyjNNpL5HdvXKzybQCfK4xeST0gSR38kfK1fda0a9Hw8y5gYcVrXfTVcQCFN3SsD0YJEcY38
	Bfc6olPPqE5A==
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id
 af79cd13be357-94f0f233d2emr1245832285a.5.1797621516792; Fri, 18 Dec 2026
 11:18:36 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:36 -0800
In-Reply-To: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:36 -0800
X-Gm-Features: Aa3M54pL5CmyJ3ftbqe4IXxlUwhrBSNcubFdg9oDvKsmXNexorpSe8C71bka-mk
Message-ID: <CAC0gqY5okXQLfXYJwXT4KKxGvs61vsxZK94M2--UR_aEaWYayA@mail.gmail.com>
Subject: Re: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:25 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +CONFIGFS_ATTR(connector_, edid);

Using a standard `CONFIGFS_ATTR` for binary EDID hits three real issues in
`fs/configfs/file.c`:

1. `SIMPLE_ATTR_SIZE` is hardcoded to 4096 and `fill_write_buffer()` only
   reads up to `SIMPLE_ATTR_SIZE - 1` (4095 bytes). Writing a 4096-byte
   (32-block) EDID splits into 4095 + 1, so the second `store()` call
   overwrites the EDID with 1 garbage byte. Multi-chunk writes from shell
   pipes or buffered writers break the same way since `CONFIGFS_ATTR` has
   no offset parameter.
2. `configfs-vkms` states that writing zero bytes clears the EDID, which
   is impossible here: `vfs_write()` short-circuits 0-byte writes without
   calling `.write_iter()`, and `fill_write_buffer()` returns `-EFAULT` on
   `copied == 0`.
3. On 16K/64K page kernels (such as 16K arm64 Android), `connector_edid_show()`
   clamps `copy_len` to `PAGE_SIZE`, whereas `fill_read_buffer()` rejects
   `count > SIMPLE_ATTR_SIZE` (4096) with `WARN_ON_ONCE` and `-EIO`.

Using `CONFIGFS_BIN_ATTR(connector_, edid, NULL, 256 * EDID_LENGTH)` avoids
the 4095-byte cap, handles offsets cleanly across multi-block EDIDs, and
sidesteps `PAGE_SIZE > 4096` warnings. Also update `configfs-vkms` to match
how clearing works (e.g. via `edid_enabled=0`).

Note for Android Cuttlefish: our EDID tests currently write only to
`edid` without setting `edid_enabled=1`, so we will adapt userspace on our
side to set `edid_enabled=1` too.

Nit: commit message typos `edid_enable` (the attribute is `edid_enabled`)
and cites `PAGE_SIZE` instead of `SIMPLE_ATTR_SIZE - 1`.

Thanks,
Mark
