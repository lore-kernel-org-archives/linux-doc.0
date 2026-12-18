Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591136;
	b=ZPgg96GGYENrYMCdzvFx7OyiegR8AbkWPyvvawQByvifKEaL3xk8OJ9duWtOsTzDkTeF
	 diHLWBUSgk+KH9eWhS41kBUqe2hpHcKGjQljzg0FIx6Oun9iyCb6l9LUWsv5TTIKwI1UJ
	 3K0vx0sVgLZ7reimKQaqvCOO2WahLwhaI+oVlGNMxi5v/VzTAIS9lPY5PT/GXHaUnPWiR
	 SmgcpRrVI0dGzuSXN0HHHVp9iok6nh0Hpnr2gLkMW9v9Zs4bZILG3ZOcSfb1SeSA0jCid
	 Ur0gfnrAxwoA7XyltpgvqoSSddCXIodg7NxrntEieGaqU4fIblkV7vekqTytROcJA3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
	b=HQeet4CdC5f5exk2jgPSAS5Ub7aVXTZM6rGnpatF4+xPRRxFA8pHsUFrPZRuatWdWdx8
	 cIdyknkfMIvvH1m3Qa5E61BK99S66QO03KsiF3UQupUb/eU4RJUaR+sD6ymoMkjbfVkOp
	 OpgEfaj7R+0ehqrWrCVsNS+kZKe1D4Nee1OtU0usAMoAz1EfVP+Ck5JJ65LkWUEH4cZxm
	 lYH6wezc1ffHhqULFl6hjG9bmYQ8jKlQQVysIxCh4Koqo+2Ul90SBfs/KmOH8pRS0JwAs
	 lxnYQnlokTBf+ZvQGJ5Bzu7zECyRRjjsZZ/6MH+MEKldq3jO0wpCQHBlbl6M5QKtfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E02460A2606
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E02460A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so1072615f8f.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=05gzRd9zgKVJGaETfgK2nKfjQ0koUXbzMWnx8ohlNwgSe2ihUX4keR5CDCVd5rtmtL
         HA51y+5CrZC8Q1bxvS68O+LwpdF4iNArtBzHN0kaN+ax1b6b2OOI7qAHVDDr28ANxNJz
         GQm6lPMw+cxRrbGMgV8VhAQ3QnmiR3gfg6YNrVHNM0Ui/LrZzQilhwDGB/x43rUnPcBm
         eJKbCHH2UsRtvN5RzoRxyZGJwPz8JB7JBpRF1OPotaF9f7dG+KVWLGUDvM71IFLMV6fj
         DvXo804LFFhmCpheQ7vrSP5xba1TTYW118i1mOqXYVlbfrLbgdA+bLiuJ1SlX2QPX6VD
         NxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=yf/G9Ctv/2nDCVcmAk9/3svIqwK/4srWDwjsx8uTzqREmz4bnZG1CwO25G8CW7n5dM
         J8yNuFsJDh4N3yrwP6G9loiuv4iZyWZhbS8gzfIiIcbf0flu79Lza1rofWXY2Gcndv3+
         kDTedpBkHcwyXjdNdQcgAW1v3gZTvF8UcppH2RIy2v45ogbV53q7rQj4uzEOBVzBzQl6
         o2tVOzW+iJRVcbFJ+Tw5UZrQvj91/PiA9sPwbxukZy/tLE9+TWkRER5c53WGMvVJXDzZ
         kPLZztV+qmM3zM+ELCGWdWqdOj3MRo6wiKPKyorzsD9PBJrry6JgAbrNWAes8InPzy+V
         EVCA==
X-Forwarded-Encrypted: i=1; AL+hErHMuOpzu/ngxsICR5Q1+dEoglzicWhykUabVPDVvYphnPdAGFG28FQ2x6/d/zHpu5yxSCYUNxgmxJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpQUhU7UYijx4Zr++KxhvMptIHXvhPWh4FhmZ42uIDnKP4tevk
	3if/Xjl5/g7GKwn2q7Asecgnoezzt/Iidokc5C6BXWgkUi+LfT7QmVt1
X-Gm-Gg: AZFdTZcjWX2zJW5ID0Y8Xnf4+KudN4kHB30QWUIsYx/XIxz8GSYxoIurmdsp+jlHyHN
	N4O8h8ZZ61cFYDEOR4VYRjYPmkJHjeP/gxEQTbySBmlAhlkjoocTxK+EOt88ETYCsgP/r9z6SPr
	Ce+tSrhdroPOtGhuOGCSuadk6Jxu2yPi//MOW/MvQUKpKP7LFYF2qur2qmWII9J8ZK3VfagjvT3
	IWpDSwPmcNEUnq9HS9W34dVPPqI/wBWrrIx2O+H01VwM4WK76D1lLSAtTjzgclWcB9mSWU9Z3bB
	HXtjA1ZUkUTzI+SB3RUdr3CD7P1F2eSTwd9JVZ+XFs0rJbOo2x6RUiIgwsF8ieRE6BeJ5Q94wHZ
	F/szOYZGaqpz+ZVoCX8KhAiNZ8oDYo9F1yNymaAo2A3CkmnNn20VwpNi0LWgKbPAelg6Km9NL1X
	E1rfJTCwTgxDgVI6GYC/PT9U/+fAklpw+znbGNcslea1HcrDJUpPxPCL7CtezB0awp9hXPpsZmF
	H1wG1aHqYqlEP/lf4/Mu+pZsU/5IPfrm7qkLuaxivEJdyQpuF01t4xZF/4qH5ryD+2iLeeziine
	IEQ4fWLcv4Z4iWr0UNAKLLXXREfi0eet3nR37t+uP5gvbjMYKVX4vPaNGIcR0g+w4bQY3C9NfW2
	R0g==
X-Received: by 2002:a05:6000:1863:b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4edebf65dd9mr1123402f8f.1.1797591134559;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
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
Subject: [PATCH v8 6/6] drm/client: splash: pick the image source in one place
Date: Fri, 18 Dec 2026 11:52:00 +0100
Message-Id: <20261218105200.1179158-7-maximpedraza@gmail.com>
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

The client chooses between two sources with a boolean: the BGRT if the
firmware left one, otherwise the BMP loaded as firmware. A third one is
coming, and with it an order of preference that a boolean cannot hold.

Name the source in use with an enum, picked once by
drm_splash_pick_source(), and have drm_splash_image_load() switch on
it. No functional change.

v7:
- DRM_SPLASH_SRC_FW for DRM_SPLASH_SRC_BMP: the BGRT is a BMP too

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/drm_splash.c | 46 ++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_splash.c b/drivers/gpu/drm/clients/drm_splash.c
index e90e441c820f..44546c969d1f 100644
--- a/drivers/gpu/drm/clients/drm_splash.c
+++ b/drivers/gpu/drm/clients/drm_splash.c
@@ -39,6 +39,16 @@
  * a static image.
  */
 
+/*
+ * Where the image comes from. drm_splash_pick_source() sets the order of
+ * preference; NONE is zero, so that a new splash starts without a source.
+ */
+enum drm_splash_source {
+	DRM_SPLASH_SRC_NONE,
+	DRM_SPLASH_SRC_BGRT,
+	DRM_SPLASH_SRC_FW,
+};
+
 struct drm_splash_scanout {
 	int id;
 	/* Modesets scanning this buffer out, by position in the list */
@@ -93,7 +103,7 @@ struct drm_splash {
 	const struct firmware *fw;
 	void *map_data;
 
-	bool use_bgrt;
+	enum drm_splash_source src;
 };
 
 static struct drm_splash *client_to_drm_splash(struct drm_client_dev *client)
@@ -441,7 +451,7 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 		return -EINVAL;
 	}
 
-	if (splash->use_bgrt) {
+	if (splash->src == DRM_SPLASH_SRC_BGRT) {
 		x_pad = efi_bgrt_image_offset_x();
 		y_pad = efi_bgrt_image_offset_y();
 
@@ -511,13 +521,31 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 static int drm_splash_image_load(struct drm_splash *splash, const u8 **img_data,
 				 size_t *img_data_len)
 {
-	if (splash->use_bgrt)
+	switch (splash->src) {
+	case DRM_SPLASH_SRC_BGRT:
 		return drm_splash_bgrt_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_FW:
+		return drm_splash_fw_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_NONE:
+		break;
+	}
 
-	if (!IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
-		return -ENOENT;
+	return -ENOENT;
+}
+
+/*
+ * Pick the one source the image will come from: the BGRT is whatever the
+ * firmware shows, and the BMP loaded as firmware is the fallback. With
+ * neither, only the background colour is drawn.
+ */
+static enum drm_splash_source drm_splash_pick_source(struct drm_splash *splash)
+{
+	if (drm_splash_bgrt_available(splash))
+		return DRM_SPLASH_SRC_BGRT;
+	if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
+		return DRM_SPLASH_SRC_FW;
 
-	return drm_splash_fw_load(splash, img_data, img_data_len);
+	return DRM_SPLASH_SRC_NONE;
 }
 
 /* At unregister, once nothing else can use the image */
@@ -872,10 +900,10 @@ static void drm_splash_rebuild(struct drm_splash *splash)
 
 	if (!splash->source_picked) {
 		splash->source_picked = true;
-		splash->use_bgrt = drm_splash_bgrt_available(splash);
+		splash->src = drm_splash_pick_source(splash);
 
-		/* If no other image has been loaded, try to load a BMP as firmware */
-		if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW) && !splash->use_bgrt) {
+		/* The BMP loaded as firmware is the only source that arrives later */
+		if (splash->src == DRM_SPLASH_SRC_FW) {
 			ret = drm_splash_fw_request(splash);
 			splash->fw_requested = !ret;
 			if (ret)
-- 
2.39.5

