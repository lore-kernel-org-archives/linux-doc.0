Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621511;
	b=TWMlutyqaBq0AFtd212hXF2o9StvE8eMCbmVaDSfCHnYB3WPyWALFXqlf1zSXpYICEaf
	 vUXyRnzSPaI5rvw/OYYs+o+2JPMsIaC3YeMVt6k+mjo8B0wfv8LwDckhZmiUsM7xGCVal
	 g8zgsO0C1/0LYeiEQmOlKlHA4Tr7TqOXLc2CnwZx0EwNGAycewOtHqA+PRFLGy+bB8eIS
	 8dbqkjwnlEpBIJrfwYTTxvAK8o6vfiDaqefgUQAIuB+i4jVlcl91Ph3iziCxDbSLYqwVS
	 LNYYpkOEmOlflu1gFT7ABgK7Nm4Xmxy029aDDiT3+aC1dPKOeim2yvZbJIV/crEYayA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
	b=Y3bY3DLF/mR9Cnm0Lp/az05TVukuXvn5QVTaLq8A983/AkMnz21T1BJG6FhT/da6ufvI
	 Z7UnCBmlWPTGb+pfTGjQC7NPGCVe9oEmwLY7Wb5c6uhUlOk6i+h3J35LmZHs9cLXbD63u
	 wqg1gc9ZVkPEG76ddPTYJ1Ih707uRTnoovuaBIcxiGU3cLxutzoRi8GxWZaLU4gsbRYUa
	 8EJYzHCVXnxnDVlPcOMCWyulMdcTZyzvhQW2MbopD6XKnvPyf9OGOnAE4SGCzgQrof07N
	 2OB/MHbjSVhHeUoXVPwlpvrwyAAw5Z1M+fSaOHT6jhw4CTkws94wyEcN3JWvR5zRVxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="He8/vu/s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05561606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05561606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=He8/vu/s
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e6cf94434so23323111cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621510; cv=none;
        d=google.com; s=arc-20260327;
        b=IvDMttHCGTHtJEXMBODNEEX5AcEeVbWaoenqy26aFb5a2BOkR7L1qcswRHAfDZPzR3
         GIrpvoYXMaHLL6euPBw1StZoiGPmsT0c3tMx7T+Z3c8A14scSPvvdILa/Y4BWjtEjtu3
         0ZuibVPKJ5M/alRiH/2aFM3ePxh0PauI+aKRWICMaveN3o6CrraAJbdn4J3w6YFtOqqx
         j12yNOhOolXSN4HwJ/yf8i7JbQz2y8N+B4YnwB5NDNg/e6xy4DH6x8nB8Onyp8jgqaWa
         pGMXEL3lyTrtZaTjJN0NUTUcNBxcA2//A3rrcWsTtW2CcKwHwdkxeeRpgGBBp7cdHqMx
         JR8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        fh=4j8zufNSuicuBQ/V9YrQ0LlMS+KeUKf9tcVpgfQfllw=;
        b=oe8hJRDypQXDXUkEULF1JSUaZjeIWYqBRDMLsIqew1O3Cpz0g4SUkKz6vdN64pk2/I
         N7Fm2fdxKPDwG4boYD4xTZB5xxYqMyW5hDwpD/EriHAxYoQXDNZy4kEtSu0yX3V9Lhfl
         W+Nz8lsBgslMC3gsJ5NsN1gXHtreZlxHRUKAjyJIGLxXCQXf7YWvbseGXrYNiX0wIr+F
         mmNwEM9AZfC7E7T2SKo7ZsTMmYGGnCuwvAjZUC9JVc/XYMsq0obJXKPF9rhhkBWhRj0y
         5LQoQ0oitBm/lZmdSalxQvb74Fbav5r/bQ6TwYT//gCDhw1p9Wow/QT53DQhoIypcpX+
         qESA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621510; x=1798226310; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=He8/vu/sCKYzA66LB+9LaiEy5gHycWWcrJGyR7gcICeFsp8V4VCmrg3pRkknK/PQSz
         QXvMoMVUFM6GfDksX95B5OZ1sMg58IxSw9J8wdn6wg3fCl4gSEuV3tplUjmd8oSV9oUB
         uXQiM1daLA/k0F+Y5mHcXcPtZZtXcfa4l18dAqoQbTHfH9SGDS7pVd6q3QMjCMT4YfKv
         spe6S/bFO44/b88lKAxi36S9HTdoW5hQ9zyE16pcbNK5SJiieQEdetyc2XWqZryihoV6
         eM49FMjWlVBRePHREBAPDOLtlqgmXi4300+h6bPS4/q73ZTjw45ubAx87KjbJZ2Ldc8D
         FqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621510; x=1798226310;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=fp8s0o39JuuqBAPf79RcynY0CnXKqJZ0f+OAoDLeCB8vqtaqSj2CZnqV5tWIxuApDM
         QPDQ4HM/KyaiuSwmYS9qxPytDJBAWLk+x+sYhXUE4iuaE+CgLv/2+DjqXWxhluSwHky8
         CULs5e+Tb/ov0DE8TLzhNFxX8+26QDXlypLOZmvRSh4VTFaE4IjrVjYo0PWKnxTIfOb1
         OVi70dt4mLY/yaPbvcJwrlPn6ULDhyrFw+tT0W+SeiC6F8QGB02XWh1gTVzwmgqMlvb4
         TauSqAJiJ0JxBsq7To+gHMrqGixzT2k71eX+Sk5uazALGwet2Vh3184tdjNrlf1wCh0J
         GuAA==
X-Forwarded-Encrypted: i=1; AL+hErGhaUqbcdjFH1Cqg/QmVCYB5dKFWFeooFQsin4hDZLZ+kyadsfI40hZXhZcxW0GP5rCFcuWbVVumaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwe85MvW1CvyWiKAl+CH86G4dVTd5QahxCoq+DeCgP/RYLLweX
	L3yidc1yUX9gLjYDdSjKn7Xa/thouNl7s1UDg8eFJ2ZUlwPcL5NWGSqOiAfS8gJOuvk1uPPx/Ev
	iWygaXVWq81oVVSC4WlpgCOerR6pYPtWnujxXBuCA
X-Gm-Gg: AZFdTZdOdY5tUOM/xhnTRcRzG22EDCnXV4/75wEjDNm/gdWGeJKpxWBV+ZUpzxgppbj
	/IaOLg4aMhB1s2u1IjgXxqBGavuZYLFucYsDaPVUSkrBoIfSz+pOitR5UFYQbYfqv2ltSFVVI8h
	EMDng2n4jJwTSbsWMgNeL9C23mLwmzAZtchCNf7tujHj3jn6WIqfErKoTPXii5zahCTdPRJseEM
	tzvYzX/qAADTE7eXF4deQa4e5yb6XvCZM0W1Wu+d7vIkE8sB0kVwO9RMIFQ19mrHdjwslOZhAU6
	1/TEalWQkkJaKFNUQ3U4owJTQwLLaXeyuvApD/R6XdOYD/OP15J1KRXAj/kob3F1YT0RvNNfF50
	CzNw4TXMAdkF93+LvNuF6EHwhLXYn3rh4K63MXUB71q+sCZgr3uGPb2bB1v8aA2gjQl+xRL5oH+
	7v2tda3e2Y6Q==
X-Received: by 2002:a05:622a:1b89:b0:560:2999:ed6b with SMTP id
 d75a77b69052e-56050adf542mr103259101cf.58.1797621509142; Fri, 18 Dec 2026
 11:18:29 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:28 -0800
In-Reply-To: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:28 -0800
X-Gm-Features: Aa3M54qowUK_Lq64MhKs9QdOdcHY3bM1-uMgNM6NtRvns8t631rJqL6Ztk3Qeqs
Message-ID: <CAC0gqY663LvrXG7gz7Q+eQTDhPeJdYceU4dgG0+06+b1u8Mz=g@mail.gmail.com>
Subject: Re: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:23 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Add the attribute supported_colorspaces to configure the supported
> colorspace of a connector. It will allows emulating some HDR features of
> displays. This feature is only supported for HDMI, DP and eDP connectors.

Two doc/message mismatches here:
- The commit message says `supported_colorspaces` is added to configure the
  connector's colorspaces, whereas the attribute is read-only
  (`CONFIGFS_ATTR_RO`), derived from connector `type`.
- `Documentation/gpu/vkms.rst` says `HDR_OUTPUT_METADATA` is only created
  when `supported_colorspaces` is non-zero, whereas patch 33 attaches it
  unconditionally (patch 42 fixes this; best to fix it right here).

Nit: `colorspaces` in `connector_supported_colorspaces_show()` should be
`u32` (not `int`), and indent the line inside `scoped_guard`.

Thanks,
Mark
