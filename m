Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591134;
	b=SIfpW80fvcsb2B/nPWvJ00W55eYhCbO9izVaaRstewhmIRq76ils65vI1nS9+3rg2kNB
	 wRefCTSnoc4+Sy9+6aLSZDVO+TEY0MHHdvgNvQiNw9WYkdakUKnqx0OOSx5QKymNjaj4h
	 u+CZWQ/TcD7QWgXEej8VCLsxFDiCGCx0uxLc8s5vZL7xNg+jThFbygQD4PABKTX3G8V+X
	 S54nHKbT7oyTRRDMkrvup4wnFZtnUEZqQWlNey/4nWGa7iS2CWXkbiTiVhPRsO38VZJ/6
	 ADMHy00vckouFGoi/hVi3kLY+d4ACUEso26uIacHuQ+3IvyWuaoXnrLZgPqTNXrMi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
	b=uuSRA8kN251/GGRA0S/ECW7IkCuboQ/tLUroky2OnjIRzQ2CmSJIAS5BVkmMW2EFAO8N
	 J4jQ6OhGe0z0rD0jShStlMbHk+mvcMxmjsSHoqzExYEd8H3pHiKowVVk+Xdbjv3ZkhiGJ
	 qmBDJ679mP7E+/PCARQwgMWu8+utJzTUvxqSSu5mGd4rCqmtLUJ/LZpd8JTCVmtLtlFap
	 bN9OAdvZdyH7ojubxqt0NQES5XiexsZtH8p/yYiqO41NvsBJUU4eQwdun3szEBQfCE7bt
	 C9Ksn/rz0MKi+gSGJwQSyVKXqZLf31HyfCPd9EeIb2yAmULln2HRURnEjCNRUSKXr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6D8606A6B1
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6D8606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9283225e9.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fmDBLBnmNONyhRjNeiBVoi2bTz58BytpSlm/ph+mfMpxd+ajrVwMHIC8cX1Yj5qH3T
         4zdi34qmE587A5TjQMNZH3qNX2eKPYRDqvXgtWuDtLavaV7IOa3exWMFC+qGUqNILWfk
         N8td9ouoFfOMyfpI3fUQ0UwYQZ9CLrJvrpBTCLTWusUCzFPD+3jZHU+cUU2SxKY0UbB/
         JP537hN5DWF8X6Vj9M7kMKklIGYyYfC+c1l+2wjAHgeKOjP9bSDNkOAI6Z6y7gD9yauX
         dJvXkNMU173d6ISPupY2/uc4YXLmyBjIslXjDmSYCX/8Wwxf9zlGfZfeKaTxd/wetXCS
         8nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591133; x=1798195933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=VYhDBUwaOzow9sh/xnPH776N/Z5Ti+bRfqogOg5DF6TbJL3RMQDXPvDwPcDdO58Qus
         ve6fcYFRWUiYsfUVhDyPqzd82SIzm5f061dSJrZm+jr0w6YHc3DAcvpDVpV7OeHcUA6P
         SugIxlVYJ0GdymY58xkmh4JDdmdldPyBB9eD+bsLqe9sLVwB+zOXDguY56T3ull/kBAE
         FamlmAb7qT3zAvWRORrHA/q4Fu5IZQ36iL/I93MMTORkSjtoYNeMz5WcwUzNjzVhznA5
         ZgDmiY2WHWmIbkstAUIDJl/KVFmcFLxTqjSbo/MNrW45Kn66h+Ke9VpdzvV36BdZ7OG3
         /rzw==
X-Forwarded-Encrypted: i=1; AL+hErHJxE5oJIt9dQHE0SfcCaeFYJ+nuuuTfx/2uvK1EH9rrlV/7v2rdyYOC2oF/pzN5ibL9Q9lskDq3vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uECTMzsS2FF9kR8eACfY+RXwTVKZkTr8+XRmLDn5PT+iROTAkyk
	UKnXADmfMvsyGqDHbSINft5UmcmvaHvPxueZlEAaOF8vFUo/JZkSLmpl
X-Gm-Gg: AZFdTZcnh8yhZ7hqDlWS/SMXSdk43Vuh4QefZ9KMoataA6N9+/hDTkCcwrOivNhfsQZ
	3C46n06DxmvUjeu+S4ynWTytx0+bbrkMQW5iTKPITEF/L/2Iq4nN5yrooUzFEs8E93kJTYOiN1F
	+6OgjYJ6OCdzyC+d1ul5hwSIfgepldG/jBiRx8gHN/FPQwYWhy9LZO3h0bMMuKBFvHeqHkLRFff
	JM/saeio7zRj/zZJXC576N4/K6yLzst24IbG8cMwwGr/s3eqp3sG5tMUfUPb6F4cD9AaCSk06wW
	ok7DS5gm0WA6VVI2yweBHZu/1rFWx/DY1Ct0cFkZFbWJKHUqTcXhXt2edEwLpsC2bDHN45TOtKc
	WxWeGCx0bV3FYncstRP5JD9/+vogdLJq+wG8Q1/aCMR4enPVZEu3xrHfUmRyc0JDppAgwoaNI2+
	CD2o+fji2no09IizemlQ6DGNIiNfm86KgksC/QQLu+MKrjEMYAMbXhRQ+wFKU2Ww7EMWaYnus4y
	JOhF0rs+2zc0WjswFWn5zh0R4i/NxQ7nfpRB8QZpgFhVn/AOO1eB+xxA9tB5LvLEJNuGod4twOC
	ju3fEvauRgwOO9yqUtbb1b9kpz48Cohm1CZG/ODSgf8MipxhTU7KqFGAlAeFTmSGgpTy/9IS6DQ
	Pxw==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725;
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

