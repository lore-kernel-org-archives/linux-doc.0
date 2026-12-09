Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798221;
	b=KrzasABUePrj40mYv2SfjYH40DLRKQpXQGpWyp+0Jbm3hFM3k8OftNNGDIgWcC6bxN1T
	 i+Gn2fg34qf76qf9Fn66rO7UOK1GeGA+KdrlIi6iLSkVAqWuahcNdcj/IypsTUZBK4hiX
	 f5nRlSayk6rnjuB09ky1w0itl/LvMma5SRiD830xJ0TC1Q32pHh+Rm4UGWDyWEWcpGJam
	 g4nV/l+h7N/q6MJbjNq+o/QDro08L7EN0o0zsFFqO+lfllKHsR/PTrz9jG/VDTwvDoPA/
	 UkI65fVp7/m8a3KxZwP889uXjtaf3UkhQn0yFnOl24UugaujKD1bOSZ2VHU3FfnEmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
	b=bzJXKarZgLQjWHncUtiGfzIAMVxCugKId5JIMK52NyNYzIuuoBMxRf3mnghHnF3QeeHI
	 qmjpfxamN3VslMn0Srm3RbsJzbI/OXxitj1qZ373pH+EvvVIO06eNx+ZcLxOc627X37tb
	 C/JQZuLD4j4niZ6gfqZEgSy8vyfpR0hr/uaPMT5GN1Xuu0V7cwAKCis+efTDxXpBwmSsL
	 NkfTJOux2othTXL6phzGNudmEdMbQKjrakKYIHkbK6XZBQBLULK/8eg4pxJIVKnRhuyUw
	 VLoSH4IdG4RhS0b6FeyPzk+DUSg9eAm/RpLmT+IUz3MoKlGGweUX8qPB8Qgn+pmrbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEhw4tV4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FD1606A339
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FD1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEhw4tV4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo391251f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798220; x=1797403020; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
        b=kEhw4tV4mipjC1WUd50QjaWvgFU9lyI4BKm9uVA4FdVVaj3yu4wxuXL5JSLR1vyAQf
         s6GOdb2pdyUTo6NcfPmkm+lXi+Srt48ZRyGuSAUrixvMx2Vq6cA9bC8KicZelJJGDMjg
         QRMGqMA5itZIy+TNRH2qaJTfRS4g/ADdtbWH9sfKq1nMJrTqm5wZoMjkn/YU0EKPiXeI
         8DwY6u1EzErARWf9MRxoWq6tJOD24xyoDba5p77nRNgIRneosOiqCwx1N2yggMOr9wYa
         U4caNLvbs3OIctigA3x9d1PlYnU+810ENZSE/aARTD46RvfraCmKuq2Cpo0Sy9k9ywxe
         JMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798220; x=1797403020;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
        b=Sx8hVy1OjeundBGrTTgnNhRcxAIJxeUYOHqoNilUmldE/bhPemNaAUv0lgxi6mKs2L
         1b7G1xLH79s2dDzOtx08vwjGhNPQAe/IY70GGrBdz8ggXGC+j2iG008kwWJCIos/Rh9u
         qViO+sntQd87pKEhs3oslkEz+Y2yjvYoQdgYVRz8S4LrV8Yvd42zZe8rDpv57dsTxuMv
         2/Un+Loaoz7VBktNsTGVcftPbOdUlkcLn3d1A1lD1/xhg8Mm+05T3JaOopfynxTqfoXF
         I5LqpCmdBxnYVqGJ47DB5GDcBGt6qV4PSOxtJnjE2nbZZiRJ9HHeV+GgtyPV11tbNue7
         ONHg==
X-Forwarded-Encrypted: i=1; AL+hErGOErXVOtGXzanuVFr45nbt4Kfy8CqRge5WsdWqH9vZNSYYWttZ2Uv093sdwvUNxCG2tCDgCPmh9Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyJQ8CEpPBlTYOrOCfLSlCNJAqymjpdDzoCZOJMF4O9iDVst2R
	p5A0mTGgda4zsNgwwV2ExVlY3251HJzGzkRBwHAqhx0f1aPGcLYNUGwrTs3/mpX+2Q8=
X-Gm-Gg: AZFdTZdpPtj1xop6Xi2pdyfVKd10f1oiRlppiekoHD94RTmghsw7ImuHd4okB/ftJgw
	6jWB+GLLnTNowHe0Y7M4I7TdNTcqWw5Ar4wOcKd00X101jcv8Mp+WQAX2S0yvAwgLzb/fHH+wns
	croLLNdtsgaQppWSpGGmQU8Bi+J2qJtpuMiLlxP0VT6bJHIlyEQ2PITTym47DHXBVGxSvc4rBE6
	PzuNqLJ4bKcnMwVO9NTSGp5hKkZaWNAq5ySopGa5Cw4ALUmngS+TXzlfIRkFuDjyZ94vU57DbSH
	WOBEYZDxrpj30qRTISWcxqQH8HKue4kiSSfBfIoCkOLqkh413Yit5Dy/mYlNlqkoW38KTYvg9Ys
	/0I5O19egTrOoZrEtjfbuCwrT7UQ9jctNr7VtoblYYRTA3ckN45KODodBTPbzBhwr7HT4HQnfxH
	QMmsfKk3o/JFpV7zFJFJratnmD0JYDBfIT3Pw6pspFI7guLNU6OysNduW1tL0Lt++tjTSkB3Pby
	Krnl2nhSlNblSRvee7z+SJ/lrX3Vliw2FQo5NrMvF9kYIrg+w5kOMbLlPJGLgSriO551bAjNiJ/
	oA03cCLqL9I2ez0dOKykx9dNbqZsI7ZJuJct8g==
X-Received: by 2002:a05:6000:2306:b0:48e:6651:5956 with SMTP id ffacd0b85a97d-4dd725e1ffamr11579968f8f.0.1796798219662;
        Tue, 08 Dec 2026 22:36:59 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:59 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 07:36:38 +0100
Subject: [PATCH RESEND v4 2/2] drm/vkms: queue the composer work under the
 output lock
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
Message-Id: <20261209-composer-v4-2-ca5df3773e80@gmail.com>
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

vkms_crtc_handle_vblank_timeout() reads output->composer_state under
output->lock, then drops the lock and queues a work item that lives inside
that state.  The commit that retires the state frees it after flush_work(),
which does not wait for a work item that has not been queued yet, so the
queue can land on freed memory.  A legacy cursor update and a CRTC disable
both complete flip_done without waiting for a vblank, which is what makes
the window reachable.

Hold the lock across the frame accounting - including
drm_crtc_accurate_vblank_count() - and the queue, so the state that was
read is still the state that gets queued.

Fixes: 88ad7f3a5660 ("drm/vkms: Reduce critical section in vblank_simulate")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h  | 3 +--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 4e15abfd92a0..d2c6ffbad07c 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -27,9 +27,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
-	spin_unlock(&output->lock);
-
-	if (state && READ_ONCE(output->composer_users)) {
+	if (state && output->composer_users) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
@@ -49,6 +47,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		if (!ret)
 			DRM_DEBUG_DRIVER("Composer worker already queued\n");
 	}
+	spin_unlock(&output->lock);
 
 	dma_fence_end_signalling(fence_cookie);
 
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 4f9f1614281a..290eeb988498 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -213,8 +213,7 @@ struct vkms_crtc_state {
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
  * @composer_users: Number of users that currently hold a composer reference; the composer
- *		    is active only while it is non-zero. Updated under @lock and read with
- *		    READ_ONCE() from the vblank timeout.
+ *		    is active only while it is non-zero.  Updated and read under @lock.
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */

-- 
2.56.1

