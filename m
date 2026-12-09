Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798214;
	b=DO8EPitDdhyVDZ96FmU87/pP7v/jt50wRaftKCcA3dWf8p6Sqd50RYhmj4ng4uWkPyMy
	 /YBkJwvo2uXMfYz+QFBOG7d82v1Wi8Zum23gq8FXu+ZvHdOkWLmUUbdS+tFobcMNgZi1G
	 sWjLTnQ6cFtKoa7YQQCFWcQtWGyI9DQt+H9VSE2y1ve7oOuKMauXaAatERVieAOPR5NrC
	 j1bGJA2xa2YNQy2Df6EZEpPJJV+O/vUwESjnJz17Aa5aSOdqCScoaMBnhSz5udNWX0PDR
	 iV5P01/KtQ1n1HsIY0GCGN1zgUlisZLljz8brMPkCGVJGrtiN0DiSbGqWqs7PYasFdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
	b=GiAPFZ2k3XxRo1wXeG89S2gqt3ispfstsDR7SJvUUTkUVOigSFpLtR7suID2YFZGHDUN
	 9zVp4YLs8IwTdVv3d6cZ4yanu1cGNiYek/k6FetWG1AfYY9ChR1XxE64poVMxaJaJl4lP
	 vsQHHA9J3NwkTYjg4+2d2Sw3MZeszjRWgSKgLu+GCYY/PZswoxN2Wpy0C/9Xcogic9zTB
	 s+csydUU4AijjhSi9FHvx6sJ7S97oXRDj0gR40iZk1Y6OSBcAWuIYqmsPZ+Wf53uwwXIk
	 kSyJOipIQ1A6X11LA9nYLzK2ijWZStA8TFWiJ7DWLj4T9Wkr7pL1i7E5u451CODFNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAeg7mKo;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C32606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAeg7mKo
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso5094505e9.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798213; x=1797403013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
        b=NAeg7mKoLC5Wt98TUmVKFj1bYsAnSNL92Z3uvK4ohrhAX5Q3F5pyOJjfzxbQwEzgj+
         KpmD8HWQ2/ED948g4TE8BacpTRpThDe47lLGno9aLdOUgW4mQi2mxOCED+m0unLBVWFB
         fZRS0tuQl3BoqCXRK6/hhRNi3Vp2d17GsHi0fE4Wklc5xgeVUTEa5e5pHiXGsf3Pi3Zj
         OeJnMgcW1tkJnyEU3ug7ds7k2S8bVT/2xmGqLLF9pmGdLIYtVfkmEktiAFzaZDyZf1WN
         fSuBZs1c+UNBsSLn/Ra4ykEfdufYaOAdBCXC4WGvSPOOCeN0jV/cTRhUnmHhH97gYAU7
         3srA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798213; x=1797403013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
        b=CRVVIdsgE49mBW7hQUydOPlAOoPN+NsT8wqNYbfULN8aVZX1i/+9zekRQ1QYzBJ54Z
         zHBou6AnlBySicsg63UISE5F0CHV74nutDJnkKrKH344PRN4atKhK30fKzBpXnhSUV/y
         bhfF2dp6gUjS5VII5T3h6SwV6c64Z2OM9761m2cuZlsGSwInhipqYArHZjF8f893zaet
         BTr2XH1131mYkBOmDSbdla/tGRlGvWUTcPUT38z9v9naXncoTF7AfklFGDLmZQ2/Giqf
         b81pltT3Q3X/5UNGJ930KW16vBqATCTEIrJfftammbwXIyS+1Uxefj5JjwCu9C647UD4
         xoNw==
X-Forwarded-Encrypted: i=1; AL+hErF8YS3mIbcTgM9LRqTCuavS3PzJT2KhXTu9KQsJAwGfpq1w7hgzQEWhsBLU5X6lWDE8Ia3MEshDr6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m3rVBR/VU9NFZ+H+F7+cAGlMqejIAm7v/avqtkntBmaDHfllO
	BaNaWD3X87Zl0CwcdiaU5QN/TCFBtLtfZmbu3g9sd8RCGvg7hXl34SJ5u3KfCRyF8Ns=
X-Gm-Gg: AZFdTZfnCC6P8bwG1QxL+HKs8X3Xk7p+v72uwWR5MWTQS7OxXvSoFTcZyNBv6/q8/YM
	xf9QuY/atwOH/DHASeptuO6SLeP3Sch6ofHMGlvC+PZaso7a0Wc+OzNOIEMCbOihI4pNxeQEo2Q
	O1QSBuuyafrBLx8EX3Ia5lCzHVMYQON3ZKfD9gbeSiSxdTu7uAWAufTbJ+lgDBIZOKLsXMVl6Z7
	sunJ44KGStBg7W5GhzBje5F/1HlQcWfYXij9Xzd1+NLd1xUB05/nzvvi4rPlOATBXYIFGCfzDrm
	K4j7n5guxLanAeWvXDBaWti0ry/7tAJ+kACsDZKE5y30sFY6+FbI9JAC5nCMyq1fpETzi1HOkI1
	nplrtugyR/xOYfL93b2HEG7/1Jm5DKddnu1Xh+xjKZZ5aOyixjuxzMtihloBBSalr/yPEn1Dz+b
	FEVjqX9Z+tP2gVefdLKSSSecwP5/sA/wbB0Y6/WMmq7LzDqCKmJzINl1Qn+8ukQcl180ssNQAUO
	VYroj7chL1Pt5e+noVQ6TMDuzJ7f7xlnPq6Og3BKdcVlUaBeHwGzyTXWhJj9M9DNPXvJYovWKdX
	Z18HmlNgVdcTz3IGzS5/Jc14TFMwqkwN7NAcrg==
X-Received: by 2002:a05:600c:6304:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bc0ec703e8mr37604185e9.0.1796798212465;
        Tue, 08 Dec 2026 22:36:52 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:51 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 07:36:37 +0100
Subject: [PATCH RESEND v4 1/2] drm/vkms: count the composer users
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-composer-v4-1-ca5df3773e80@gmail.com>
References: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
In-Reply-To: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The composer has one on/off switch, shared by the CRC reader and the
writeback jobs, so either of them can turn it off for the other.  Replace
the switch with a count of users:

  - the CRC source takes and drops one reference per open()/release(), and
    returns the error of a failed take, so that the open fails instead of
    leaving a release without a matching get();
  - a writeback job keeps whether the take succeeded and only drops a
    reference it actually took, because a job can be cleaned up after a
    commit that never reached the composer.

vkms_set_composer() becomes vkms_composer_get() and vkms_composer_put().

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 Documentation/gpu/vkms.rst            |  5 -----
 drivers/gpu/drm/vkms/vkms_composer.c  | 39 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  2 +-
 drivers/gpu/drm/vkms/vkms_drv.h       | 30 +++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  7 ++++---
 5 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 1e79e62a6bc4..fe7dc8def44a 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -246,11 +246,6 @@ module through configfs. Use/Test-cases:
 Writeback support
 -----------------
 
-- The writeback and CRC capture operations share the use of composer_enabled
-  boolean to ensure vblanks. Probably, when these operations work together,
-  composer_enabled needs to refcounting the composer state to proper work.
-  [Good to get started]
-
 - Add support for cloned writeback outputs and related test cases using a
   cloned output in the IGT kms_writeback.
 
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 0fc915a954ba..9ff9e030ad13 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -711,19 +711,35 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
 	return 0;
 }
 
-void vkms_set_composer(struct vkms_output *out, bool enabled)
+int vkms_composer_get(struct vkms_output *out)
 {
-	bool old_enabled;
+	unsigned int users;
+	int ret;
 
-	if (enabled)
-		drm_crtc_vblank_get(&out->crtc);
+	ret = drm_crtc_vblank_get(&out->crtc);
+	if (ret)
+		return ret;
+
+	spin_lock_irq(&out->lock);
+	users = out->composer_users++;
+	spin_unlock_irq(&out->lock);
+
+	/* All users share a single vblank reference. */
+	if (users)
+		drm_crtc_vblank_put(&out->crtc);
+
+	return 0;
+}
+
+void vkms_composer_put(struct vkms_output *out)
+{
+	unsigned int users;
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	users = --out->composer_users;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
+	if (!users)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -734,8 +750,13 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
 	int ret = 0;
 
 	ret = vkms_crc_parse_source(src_name, &enabled);
+	if (ret)
+		return ret;
 
-	vkms_set_composer(out, enabled);
+	if (enabled)
+		return vkms_composer_get(out);
 
-	return ret;
+	vkms_composer_put(out);
+
+	return 0;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index fe17f49305a9..4e15abfd92a0 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -29,7 +29,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 	state = output->composer_state;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && READ_ONCE(output->composer_users)) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index dea6cad3f1b9..4f9f1614281a 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,8 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	/* Whether this job holds a reference to the composer. */
+	bool composer_wb_holds;
 };
 
 /**
@@ -210,8 +212,9 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Number of users that currently hold a composer reference; the composer
+ *		    is active only while it is non-zero. Updated under @lock and read with
+ *		    READ_ONCE() from the vblank timeout.
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */
@@ -222,7 +225,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -317,7 +320,26 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+
+/**
+ * vkms_composer_get() - Take a composer reference
+ * @out: VKMS output
+ *
+ * The composer stays active while at least one reference is held.  Users
+ * whose get() and put() calls are not guaranteed to pair have to keep the
+ * return value and only call vkms_composer_put() for a reference they took.
+ *
+ * Returns: 0 on success, or the error from drm_crtc_vblank_get() if no
+ * reference was taken.
+ */
+int vkms_composer_get(struct vkms_output *out);
+
+/**
+ * vkms_composer_put() - Drop a composer reference
+ * @out: VKMS output
+ */
+void vkms_composer_put(struct vkms_output *out);
+
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index 858df1f89f66..8891e928930e 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -118,7 +118,8 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	if (vkmsjob->composer_wb_holds)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -141,11 +142,11 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
 	wb_frame_info = &active_wb->wb_frame_info;
 
+	active_wb->composer_wb_holds = !vkms_composer_get(output);
+
 	spin_lock_irq(&output->composer_lock);
 	crtc_state->active_writeback = active_wb;
 	crtc_state->wb_pending = true;

-- 
2.56.1

