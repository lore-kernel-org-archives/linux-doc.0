Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952252;
	b=yqhYZM3L0W0xafmQtqj5iSHwJ1k27aQ083wHDkPaqOhxzLWK5S0fFHXOmTedXtRJYRg5
	 RsfJKqI2b5lz8S7pWOrRo14mLxHfwnCB5Z0zfwDrX2muPF9KV/yGsKgjQ2gp8CBiUQLzz
	 znp5I9rDDP7OCxd0er622kzBajFGGTeEj9IqaipbxIDGGeZjqTvbAHhOJPOM3OXnKWhen
	 rIdecH/Vb2EXRqNN8woo1MS4WdMeiFep4bRPHS/pfmEHLI29lf5KIaRm/eOyulIO4Wl2V
	 U/+a0iKSnytKA4xoMAS2e29YJOwtm6KKKk+EVnc56rXsTZhrDv0ajLJmPwhS3B6of/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=O90SDAjujySEWta2fpOrIIjtiqcHlwW+H3zC7B8gxpI=;
	b=Mqwwgofi55UlfFf7ZJGJGF50N641eNZWbCAz17XZqHU+eQiecY/1VA6IJ1w1pdGQpCTJ
	 B3MLTSAnCLsnYnGMyxt+qBc+dio46WFZ3H4rXvYaQXEY8NBml8Uiij+cPHmHwOJuS7YOc
	 axUyyXSs8COWfJqAqBWEfnix1/h1efWgSX7WgY9XTLSIwexpLqsGg3H1QH1MSoAGMckWD
	 3Z1A96rLYft5BCbJbF9FKTlhCsqXEmMdubMplNP+ZBueK/kZXjTC1oq465X7A+44iY8Xf
	 NBwb4fkio4CUzLpvJmdwe9A4PvmmLIxi+FnFUlqf57uaD+3WJE924xjQO65TLakJmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uxf8iSod;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611BB606A33D
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611BB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uxf8iSod
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso87881815e9.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952246; x=1796557046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O90SDAjujySEWta2fpOrIIjtiqcHlwW+H3zC7B8gxpI=;
        b=Uxf8iSodwRCa4KZOlpdQbjRAvimT2i1W3yA2Zn8eTfFs+AbC69T24QHynKRaxaVYly
         hWADS/r7kKkvDsS7tS8QrTJQsvHzNkE6op1XoWmq/IZ/91j/IriFEc5OjecAzWp8scAk
         FAmBoHzzUyLphJZYZhRHf75HAK3h9sDmXuISOsoonzzyXOKft494UZYB/enqj4oPQ/Ob
         nGZ6E2kOO7DMAkA8pd1mwnVwRjDBL8Q9TceijvBkWcM5BGEnddNWn8WTjYWuMyCzNcVU
         kNYiu3+01AbSR2vFZaleF4aTg3yimjQ99XmGgYkas79LzM0D8tc4DJc2Z7Nnedpw8IYD
         59kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952246; x=1796557046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O90SDAjujySEWta2fpOrIIjtiqcHlwW+H3zC7B8gxpI=;
        b=uHXmN083AYpQAD6UbtpgHAiwy41QrEmoV2vKXYJ2MDd1TdgES1AGRJUQDWZ8TdgXMp
         xQQ2FWTdEViwDcLNi9jDwefUc8kcAZinlDFYZViG1I6x18YcuoHjYhcOqm8my3xrmL/X
         NpO6ZC9GMJCvYgCpOE74Xo9dEHaj34JiUzIk+3zmpvZSdq9lN8vkLTr4Wq5pdp5Nr3n0
         p/ndHtBon8RyEz0+fXGgJG16RRVWr5TFLEcsAmGFX8BzkgBdVcwUSKqJhCFvTIOZHzTP
         P79LV0QPy1P/0mvtjiUAeb7p4CiZ5/69XaLIwS34g4CWhun2PznqGEtkpOV7DjVCfTHc
         GD1Q==
X-Forwarded-Encrypted: i=1; AL+hErE7cvRYTVkAV/iPzc25KkO5HGS86gsM1XLL77+mQDNLt8O/J74YJa0tKsICPzsEi/ujaOlleHxMYNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E+jFcBIRVa39upk2D9PNUXDuXd6WHO3ZJu2U/Zxn5Idn4hNNP
	rwwAetZ58mUY3kocYms/386yvtqqLrfa7ES39fxuwcGIiMd/f26LJSVyogyV2AmCudw=
X-Gm-Gg: AZFdTZdF/uzuP/+simXCHlOtY+KfPHJHX8DviXLEgrxGfm9rjsOO3QGvXqYzL2cdJk3
	cvHRNwB2MDh8nNdzw82oMQ1BoLLEXgzQSDwrp5xk//VApSjnN1GYe5DC/0V3V4wp64iXuzfuBXf
	lsWWknsgw8Ni40zaBAvritKrS8xwgJcoZRFY0flSfeDBRii4HhMcleJAwO2eDKZO257S5dA1g54
	wu30l6FgMr5n3iu0P2r5m1JZCG79HRMO3j6MNz4QZYLvqkdNLq3NpuPNUUricyOdMeHZ+xgyWmM
	+2rZezLwPkHf9O3nzh9IUG7JlW0J9iNeXZWJpnScKq7Ki2wcxjTraHwu4zYOtdkPHkwCTk6NWHt
	r/It5HLz2hQAujy4MhTzLWnEbOYm/lF/TdOSlc014f5fCalfAZG7tA140iTtgvf2VAaqQUz7tUa
	3WufYidIiQrYyAC2O7uIIjPVXsd+3D4gINuOEl/eItIm1hqoICIJyxfu4uffwUtWTQpFUgEnsGJ
	7H9TARnnqcY4NwZT6NiEK/+Wkz1LFDjtLjT2M8t3Lk4AXIjv7KlBPUxVH8B5k5HaKpfyTqQCZTt
	teYHC9j666iksE3d0gOfs/setRpXxOtOwE54qopRjgDCWM6LPL424xDS3WmYNu+skuzXFNYlkjy
	FJKdVwj75cRz7NO2wfXrgTzpBtNBfONv1YRhlKND7msK9/uadWw==
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr653132665e9.30.1795952245584;
        Sun, 29 Nov 2026 03:37:25 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:25 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:43 +0100
Subject: [PATCH v4 10/14] accel/thames: Add IOCTL for memory
 synchronization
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
Message-Id: <20261129-thames-v4-10-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

These DSP cores have their own access to the memory bus, and it isn't
cache coherent with the CPUs. Contiguous buffers are mapped
write-combined and need no cache maintenance; the others are cached.

Add IOCTLs so userspace can mark when the caches of a page-backed buffer
need to be flushed, and wait for every Job still using a buffer, readers
included, before the CPU accesses it. A wait that fails returns before
any cache maintenance.

Initially based on the same IOCTLs from the Etnaviv driver.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- No cache maintenance for contiguous buffers, which are write-combined.
- A wait that fails returns before any cache maintenance.

v2:
- Add thames_accel.h UAPI header (Robert Nelson).
---
 drivers/accel/thames/thames_drv.c |  3 ++
 drivers/accel/thames/thames_gem.c | 62 +++++++++++++++++++++++++++++++++++++++
 drivers/accel/thames/thames_gem.h |  4 +++
 include/uapi/drm/thames_accel.h   | 60 +++++++++++++++++++++++++++++++++++++
 4 files changed, 129 insertions(+)

diff --git a/drivers/accel/thames/thames_drv.c b/drivers/accel/thames/thames_drv.c
index a51938ed492d..1b34e1269f19 100644
--- a/drivers/accel/thames/thames_drv.c
+++ b/drivers/accel/thames/thames_drv.c
@@ -253,6 +253,7 @@ static int thames_ioctl_##func##_entered(struct drm_device *dev, void *data,	\
 
 THAMES_IOCTL_ENTERED(bo_create)
 THAMES_IOCTL_ENTERED(bo_mmap_offset)
+THAMES_IOCTL_ENTERED(bo_fini)
 THAMES_IOCTL_ENTERED(dev_query)
 THAMES_IOCTL_ENTERED(job_create)
 THAMES_IOCTL_ENTERED(job_submit)
@@ -263,6 +264,8 @@ static const struct drm_ioctl_desc thames_drm_driver_ioctls[] = {
 #define THAMES_IOCTL(n, func) DRM_IOCTL_DEF_DRV(THAMES_##n, thames_ioctl_##func, 0)
 	THAMES_IOCTL(BO_CREATE, bo_create_entered),
 	THAMES_IOCTL(BO_MMAP_OFFSET, bo_mmap_offset_entered),
+	THAMES_IOCTL(BO_PREP, bo_prep),
+	THAMES_IOCTL(BO_FINI, bo_fini_entered),
 	THAMES_IOCTL(DEV_QUERY, dev_query_entered),
 	THAMES_IOCTL(JOB_CREATE, job_create_entered),
 	THAMES_IOCTL(JOB_SUBMIT, job_submit_entered),
diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index fd1ee8429e0c..3c2846bb5297 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -972,3 +972,65 @@ int thames_ioctl_bo_mmap_offset(struct drm_device *ddev, void *data, struct drm_
 	return 0;
 }
 
+int thames_ioctl_bo_prep(struct drm_device *ddev, void *data, struct drm_file *file)
+{
+	struct drm_thames_bo_prep *args = data;
+	struct thames_gem_object *bo;
+	struct drm_gem_object *gem_obj;
+	unsigned long timeout = drm_timeout_abs_to_jiffies(args->timeout_ns);
+	long ret = 0;
+
+	if (args->reserved != 0)
+		return -EINVAL;
+
+	gem_obj = drm_gem_object_lookup(file, args->handle);
+	if (!gem_obj)
+		return -ENOENT;
+
+	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_READ, true, timeout);
+	if (ret == 0)
+		ret = timeout ? -ETIMEDOUT : -EBUSY;
+	else if (ret > 0)
+		ret = 0;
+	if (ret)
+		goto out_put;
+
+	bo = to_thames_bo(gem_obj);
+	if (!(bo->flags & DRM_THAMES_BO_CONTIGUOUS))
+		dma_sync_sgtable_for_cpu(ddev->dev, bo->shmem.sgt, DMA_BIDIRECTIONAL);
+	/* Order the cache maintenance before the CPU reads. */
+	mb();
+
+out_put:
+	drm_gem_object_put(gem_obj);
+
+	return ret;
+}
+
+int thames_ioctl_bo_fini(struct drm_device *ddev, void *data, struct drm_file *file)
+{
+	struct drm_thames_bo_fini *args = data;
+	struct thames_gem_object *bo;
+	struct drm_gem_object *gem_obj;
+
+	if (args->reserved != 0)
+		return -EINVAL;
+
+	gem_obj = drm_gem_object_lookup(file, args->handle);
+	if (!gem_obj)
+		return -ENOENT;
+
+	bo = to_thames_bo(gem_obj);
+	if (!(bo->flags & DRM_THAMES_BO_CONTIGUOUS))
+		dma_sync_sgtable_for_device(ddev->dev, bo->shmem.sgt, DMA_BIDIRECTIONAL);
+
+	/*
+	 * Order the cache maintenance before a later submit hands the buffer to
+	 * the DSP.
+	 */
+	mb();
+
+	drm_gem_object_put(gem_obj);
+
+	return 0;
+}
diff --git a/drivers/accel/thames/thames_gem.h b/drivers/accel/thames/thames_gem.h
index eb58193644e5..18b170820944 100644
--- a/drivers/accel/thames/thames_gem.h
+++ b/drivers/accel/thames/thames_gem.h
@@ -45,6 +45,10 @@ int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file
 
 int thames_ioctl_bo_mmap_offset(struct drm_device *ddev, void *data, struct drm_file *file);
 
+int thames_ioctl_bo_prep(struct drm_device *ddev, void *data, struct drm_file *file);
+
+int thames_ioctl_bo_fini(struct drm_device *ddev, void *data, struct drm_file *file);
+
 int thames_ioctl_bo_bind(struct drm_device *ddev, void *data, struct drm_file *file);
 
 int thames_context_create(struct thames_file_priv *priv);
diff --git a/include/uapi/drm/thames_accel.h b/include/uapi/drm/thames_accel.h
index 2c2d997415cd..74d340f368da 100644
--- a/include/uapi/drm/thames_accel.h
+++ b/include/uapi/drm/thames_accel.h
@@ -54,6 +54,12 @@ enum drm_thames_ioctl_id {
 	 */
 	DRM_THAMES_BO_MMAP_OFFSET,
 
+	/** @DRM_THAMES_BO_PREP: Prepare a BO for CPU access after DSP writes. */
+	DRM_THAMES_BO_PREP,
+
+	/** @DRM_THAMES_BO_FINI: Finish CPU access and prepare BO for DSP access. */
+	DRM_THAMES_BO_FINI,
+
 	/** @DRM_THAMES_DEV_QUERY: Query the device's capabilities. */
 	DRM_THAMES_DEV_QUERY,
 
@@ -144,6 +150,56 @@ struct drm_thames_bo_mmap_offset {
 	__u64 offset;
 };
 
+/**
+ * struct drm_thames_bo_prep - ioctl argument for preparing a BO for CPU access.
+ *
+ * Waits for the DSP to be done with the buffer and invalidates the CPU caches,
+ * so that what the DSP wrote is visible to the CPU.  The DSP is not coherent
+ * with the CPU, and the wait and the cache invalidation are deliberately the
+ * same operation: userspace has no way of skipping the wait and keeping the
+ * invalidation, so a mapping is never handed out with stale cache lines.
+ * For a buffer created DRM_THAMES_BO_CONTIGUOUS there are no caches to
+ * invalidate, and the call only waits.
+ *
+ * Returns 0 once the buffer is ready for CPU access, -ETIMEDOUT if
+ * &drm_thames_bo_prep.timeout_ns passed before the DSP was done with it, or
+ * -EBUSY if that timestamp was not in the future at the call, 0 included, and
+ * the buffer is still in use.  It must never return -EAGAIN: userspace reaches
+ * this ioctl through drmIoctl(), which restarts on both -EINTR and -EAGAIN and
+ * would spin forever.
+ */
+struct drm_thames_bo_prep {
+	/** @handle: Handle of the buffer to prepare for CPU access. */
+	__u32 handle;
+
+	/** @reserved: MBZ. */
+	__u32 reserved;
+
+	/**
+	 * @timeout_ns: Absolute CLOCK_MONOTONIC timestamp at which the wait
+	 * gives up.  A timestamp in the past, 0 included, makes the ioctl
+	 * return without blocking.
+	 */
+	__s64 timeout_ns;
+};
+
+/**
+ * struct drm_thames_bo_fini - ioctl argument for finishing CPU access to a BO.
+ *
+ * Flushes the CPU caches, so that what the CPU wrote is visible to the DSP.
+ * Userspace has to call this after writing to a mapping and before the buffer
+ * is used by a Job, as the DSP is not coherent with the CPU.  For a buffer
+ * created DRM_THAMES_BO_CONTIGUOUS there are no caches to flush, and the
+ * call only orders the CPU's writes before the Job.
+ */
+struct drm_thames_bo_fini {
+	/** @handle: Handle of the buffer the CPU is done writing to. */
+	__u32 handle;
+
+	/** @reserved: MBZ. */
+	__u32 reserved;
+};
+
 /**
  * struct drm_thames_obj_array - An array of versioned objects passed by pointer.
  *
@@ -741,6 +797,10 @@ enum {
 		DRM_IOCTL_THAMES(WR, BO_CREATE, bo_create),
 	DRM_IOCTL_THAMES_BO_MMAP_OFFSET =
 		DRM_IOCTL_THAMES(WR, BO_MMAP_OFFSET, bo_mmap_offset),
+	DRM_IOCTL_THAMES_BO_PREP =
+		DRM_IOCTL_THAMES(WR, BO_PREP, bo_prep),
+	DRM_IOCTL_THAMES_BO_FINI =
+		DRM_IOCTL_THAMES(WR, BO_FINI, bo_fini),
 	DRM_IOCTL_THAMES_DEV_QUERY =
 		DRM_IOCTL_THAMES(WR, DEV_QUERY, dev_query),
 	DRM_IOCTL_THAMES_JOB_CREATE =

-- 
2.54.0

