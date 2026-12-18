Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=4pVaYGWPeOlT2edhpvACTsjswij3GRRj7Vxks1s6oB/lUJs7O8GPXpVCFQ6uYH2evc2L
	 woPOc14Vf8ioeAAvNY3uv9uahrteKaKwe3yVFEelv2rUFii724tBgaTTE+5mIOT5oXO3h
	 suRdS9M2meF1hKwf42b7kzRrK3aWgjn/vS6DApb6SEo98ch4UKV1P2xk7mEjQdzUp9mz8
	 1u8pojYtxaT/rr6xIlWxKXtLr99lTRwd8WXrTIIn2e5FUdsCtFFQfnYSKzKLpO8Z0LsOs
	 XLqKjGhaSk/2xnp9Pr+TsmQ5N2DDmE2Lkx+69vDOBmIxmJCrU4U3S/5kHWUvLYMMulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
	b=xU6BeVi0UC/ck5JN0na/sqR2cz51pQkRU/owUWuCLTFWDw4wmTnqc1FUK0+FPp1I2y3l
	 Mvl+3PwTmzKMojERJcvVwczv7tgsSiPM5f+yh//OVHSF81IpSeoYvPoG4AFd9YWP/ag/b
	 +Zq5NVAbLM7lrd+MBHbsEmE7BppdnrQKmNeqKBAuBUVjobCYfri9iDOSrQXrVyA4n598K
	 u2LSdxsG8w2VuOYOGw5zdyM2YhLJKlCvp6Y/nIiLjY5RnVC8KKd5dnhP3bl/l9lArXNoi
	 RWlWVw5auJ1ol+Hr1Q7b65Vh7AsfqMTQkAK0ShObJjQ1Z0cgD9vPHnsCQu9RRMH5ZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB66606A68A
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB66606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso375951f8f.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=aDtGGhiNb6m7YNwhLz7KvKXW8/HknGUNLudaY3LpysD+PQYU3axHiQUSaFVRfDBN81
         DVvEqqb+xknlQtxMowYUFsxmqGlCg7eBq5ubJYBqtAvL1LV/41YdaemVR46lfg3up9/p
         WM4bvLMAnafIgKU954NKkyujPjeWrfMBCq0G3wggCZqu5rCpCBuPcOOsgXbsxPtwFN0D
         su1vgf50APPN8CaggGZ9CxICN1UlhS7UfbCalNDUMekdOQV6He5DHQVNEJPz7MIYmwca
         rgunO+DG0WBXivrqOD/rhSC31nkewKTSsQ3skS/0UFD7bLas0j+BijHRUYuMcAmTQ3WP
         pT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=KMd2rvweWn35YQRQrcMmsGQLYvmI5/ng1K1wr6qAJ7r/2NYAurwGgq7v+K2PVnpBDJ
         vd723IzjJqPVJAoIDRTBGGn3WfaMNsM6HPseVj+ylwGOqRNnCJY3wdRt2kvb++8zE6bU
         8FhINI6PFv5XmoCRp4IEHJfWPeTuWxKVpnHQH7OfWxOjmFYb0Vz1BV78K1dZLoOJmeQx
         Yd+Ko6EjoQZ9WmxCiVHWwbyWMRuQGopN7n8KsaL0vdG8gls+t+zscLq/c73nErK0OD8c
         Nb7EnAUFqAEFbc7KvCarBvW6Kkbp/Lo6JlV9OxH9qQ1VBjleAfHMxriK/W9e3ZwVf2p7
         wrBw==
X-Forwarded-Encrypted: i=1; AL+hErHviT8nS4Dh3NGdQwHvR3jcoyGgwS2wSCj4YXGdShS6vI8IQq+XNfRhaNVGjj/icN895ryA/X0Mb+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7TqbBbPmKPhq9qm40HxcL1zasTBG5KcsGSjK7BNo047dn7qM
	DcWKp7ziiC7fFZz2Z7LAk+aGSOuiUzzimbHfZUTmSSwyeu8GE9T07PNV
X-Gm-Gg: AZFdTZfgVTyQgwyhdcwtQJ1eyMm/g2IIsVhjokQKvYxEvCx9ExrAgV9utRzNduR7oDE
	IJh8J+sNS6eJcvNJcHxHIibCNA50d6SxGgjdl/JpRQw+tXJ03HLvUZzqFzSAaH+5upT2itmryGa
	buoh8bDQZPvAe6AVUQtZHywhu3BcxeE0ErbkjW3AXQ5jjgPmXY81zTxHzu8j08KYz0eek5/QSQd
	PTsvAWrMkp1apo7ROeCXj2UHG4LdW7bBYgVV+Fy4BgcyZZVEv/8+Tnh5VHbs61C+JH4IvVojTKb
	lSwC6cuJ9FM+QubSn2isQee1CsKeV8JRDAIwTTq5XTCQSXdDn1PZHlrLyRExLdOxqQx7pZ5C2XK
	T5HxTetPLByPNXBtcQncgJdE8mmoIq2MnWOIRGORTCN0FhJueSr8Eu1v38K7FG5+UR0nsE94Pg8
	VKP0hHM21oKZlEJhh+ZLVLZ2UW8pQRN/N4A7nEuWX87GhZlOlNsvDHS+p3akhan2uwhsDPGB6X+
	3SdjlkR5dYEnIhrbuVbzti1hJzyJPUxa09ytEe3icEkFKE5f7rWkbXP4JF9WBJaSPFpzCxfqkiI
	0Bejo77Ts2dVJx3dHerBPdq2HI7Satp6gCMIJB7RunhDwssIxW36NBijF/oTS1Z1j4Oy7SrMF56
	T8Q==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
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
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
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

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

