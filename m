Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952262;
	b=F4IvTtExhljEt4YMB2IGrSST1IY+yEM5JpouKQqwOhzqsnP8zyrSw5rmKp0JBiykz1KR
	 aNiq/9bK3Q1cy+oSqmiGNjzRanM5pr4WelJZWNvNFcx4Td9ypZq+gjzzQlvojbipMSMzg
	 iPDd6xoMcm/yRWSggrqgKK1HSDeJ1u3zPzSsWS3WfEELk3SkKsrpk0t0Q39mhS/mNtLvz
	 bj7Q/CvCqNbqcSWsORQS6O4ycp38AFU3kR8RFh5awnnETfqNbxf/McentiGZE8qDNsubV
	 GIrs7ggP44uFsaIEDxppcVoWtZnXsyCKiCKnR4Mnub6keXUT/kPW/boZfc6DI2N2s9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
	b=E0EeimdISWtMRaLF6ofM0u8+2b7xD3yb0VW7PNvkQpDrCmwn+NSogNAxFyXV02ZRvKR6
	 YdFVEwA2lp9GyEf9RU9CUQVdkjdRQwJM1hSluh7PVqkpiHb7oAxLIOBZNLf46qDq2fqEK
	 kBywjoHf7YShS5+HJA8XLdUiAITqzimqJbXRS1sweVga1RCYndSZIielrMuPT95aeSZYh
	 2puqjgh20E/MDa3+alsCqlVDaie6jA9DXtdKc+cvdQC3lMXMUtz8OxLlrIqwd7vC/al+y
	 Bg05GIWBPBKEsmHbJKkXzTwHD3Ws5YL2NiMvzN+8D8oTBTt6STfKCWYX9CFtG16Suzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4DmuOC3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164E960A263D
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164E960A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4DmuOC3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5611195f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952250; x=1796557050; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=e4DmuOC3pL23Kk9QE1PIQPoNvrxus3YrVwG6SM10Yedsfvw/e2tAUTyTY9OOZmsRDR
         Uv+XoP0qMRqU4adCgt2jOua2YDA4hyqKdiWPkQ2Q5sY7fypzNpoPB9476jr5V9bqsm4a
         6YNcnJaFdPXxKJ/cxCf2zPTm7oLUg++3Yuu5staz+Yv0XXO6v8zL66Jlm5CwB5YryEvS
         rQbOKEXxhHj9j1qJ45Jqi0Ws57jouwjDC+6ER/dIB0XrrHO1y7PXoxXDr5oQ3ynaOfoG
         igPZZ1P6xw/BDpvBxgaQdmcbSCbC6iEbgrjWGrwod2JmGCA+R+H1Bj+VohaqIZTNROXf
         ohVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952250; x=1796557050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=WHekwQ2e/r5/KY9O9YH97sZ0/6sCVdVcRCNChEzVRC8JBEAHEbT+QW8BlZKurhnzcO
         YAqsUoxgIBM5vr9Lg4+qiPjNJiUr6NCvLKkQm1wQX3IxoNM037DaFEpnZqOiPg02EHG9
         mAEIUEs7DN0OkshHKBDWfkUc4yvK5maaA2RFk6lFBua5a0cfvFm5otf4oUdabhA5X5FY
         r7SLTv7uKWjyaPyZyWQjGtb7ouh31a9QlltKF/T+6FR4zjzYVaV2UH9DxbnFb3PRV2S6
         JEqnUNLXL+PBM98nf8DcFNiHgkITru+3FqZe1morSVDkFpJ0J+U5dVUfRLCxJpqNO6+D
         KevA==
X-Forwarded-Encrypted: i=1; AL+hErGx42dSuAiCDNr4z07JIqqB/X6Yi+JptyrG7Iv+2PEaElERyq95gKOwaI0JZv61pxPFj+yLZ6ckl2A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aKXUS0CF+NL/OTrycY1+hRO2cyREcAnIoAsuGNUSk/z2m3/n3
	Ly2rdMiObm1YIMODleQLtTaWQaNen5hvPcpQXtAKvJpHPHTttetjgitbyyu74VPjAuA=
X-Gm-Gg: AZFdTZdODOZEubbYKA2uNTb1ydnahLTsSXmH2rmvZq8cXLjZ0OFssUja8r4HKwujVFO
	aP4+1FUeqU/0V/vDcjKDcGUS43EcPKVFwWMToEqK4urhFR8l+zdCc+dXrX1iV3DidCw3WHdpUq9
	62fAbv4PLK8ZvEAFEBWYVH34a2N8GM6AejJ9R3CsaCSLRoabl6bouTHt2I26OdMUI2g6zFCXOt9
	aX6QGMXGVsEtRzHHvrSu4L5wxw/rCu9aMUlkPDWdG3nHLc6d0PS9vFSUp4HfIbuqORFFDc5gHGU
	anu1E/kQC5JFbxmdRhSWvzV95MHNO028nN+fCtApVa2O1D64a8WBOSXXO6If9THAzhcBV1x+D7r
	MM41pA7NIQ17uTEgh+pdh0iTYB99s/uo8pO+vLmRTputeA9SIF75XLs9eLJwWL6Vg35ElN7kvEp
	iaG0s04A0XaaUr3ggemuZD7Uwmce93D3pI8D/kDyCq0TpSlaVvt6olVYK5w4bSRBv4iExgxpbML
	yQ2TTV77PUP8xYqnCMdBGBN2AgoAZWiGcVTTyP9MN0zg1L7egHDGaPDbkaqxFhoAJgqeL39RBZC
	0otSjyAIElDFmW/4kpo88nVbKzZesDGFLqFvWmWRCFm4lcb550eimxOR26JXMegA4gMIs+SD3IN
	isiRdSMG4j5adZ1BxMjw+hRvyqxDio1Z74BpbGW9xGe5tHtI/BAMU7QEQO/xgwR6izP52vv4=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4c0a100dca2mr13519288f8f.43.1795952250386;
        Sun, 29 Nov 2026 03:37:30 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:29 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:45 +0100
Subject: [PATCH v4 12/14] Documentation: accel/thames: Add initial docs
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
Message-Id: <20261129-thames-v4-12-003b1e3365bf@tomeuvizoso.net>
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

With pointers to the other components, how users can make use of it, and
how to enlarge the CMA pool when a model's buffers exceed it.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Describe the attach, the capability query's contents and the CMA pool.
- Call the firmware's word the sequence number, as the uAPI's Fence is
  the dma-fence.
---
 Documentation/accel/index.rst        |  1 +
 Documentation/accel/thames/index.rst | 54 ++++++++++++++++++++++++++++++++++++
 MAINTAINERS                          |  1 +
 3 files changed, 56 insertions(+)

diff --git a/Documentation/accel/index.rst b/Documentation/accel/index.rst
index cbc7d4c3876a..eb115413db07 100644
--- a/Documentation/accel/index.rst
+++ b/Documentation/accel/index.rst
@@ -11,3 +11,4 @@ Compute Accelerators
    amdxdna/index
    qaic/index
    rocket/index
+   thames/index
diff --git a/Documentation/accel/thames/index.rst b/Documentation/accel/thames/index.rst
new file mode 100644
index 000000000000..7d3c4727b5bc
--- /dev/null
+++ b/Documentation/accel/thames/index.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+============================================================
+ accel/thames Driver for the C7x DSPs from Texas Instruments
+============================================================
+
+The accel/thames driver supports the C7x DSP cores of the Texas Instruments
+J722S as compute accelerators, for workloads such as machine learning
+inference.
+
+Each core runs a firmware that remoteproc (Documentation/staging/remoteproc.rst)
+loads; the driver attaches to a core when remoteproc starts it, or at once if it
+is running, and resets a core through it after a fault or a timeout.  The
+firmware's source is at https://gitlab.freedesktop.org/tomeu/thames-firmware/.
+
+The driver and the firmware of a core share a block of memory reserved in the
+device tree.  It holds the core's Ring, the queue of submitted Jobs in the order
+the core runs them, and the sequence number the firmware writes as each Job
+completes.  The driver adds an entry to the Ring and rings a mailbox doorbell;
+the firmware rings one back when the sequence number moves.
+
+Each file that opens the device gets a Context: a page table the core switches
+to while it runs the Context's Jobs, so the buffers of one client are isolated
+from the others'.  A buffer is created without a mapping and bound into the
+Context at a DSP address the client chooses.
+
+A Job is created once from a program, its parameters and the transfers the
+core's DMA unit performs around it, and is checked then.  It can then be
+submitted any number of times, in arrays of Jobs that run in order and signal
+sync objects when they finish; the call waits on no sync object, the fences of
+the listed buffers order the work.  The drm-gpu-scheduler spreads the
+submissions over the cores.  A Job that faults leaves a fault record, which
+userspace reads with a query; the capability query returns the kernel driver's
+own limits and address ranges, and the hardware ID on which userspace keys the
+hardware's sizes and addresses.
+
+The buffers a Job's transfers read or write are created contiguous, from the
+kernel's default CMA pool.  A model's largest buffer can exceed the pool's
+default size (32 MiB in the arm64 defconfig); the driver then logs an error
+with the size asked for, and the pool is enlarged with the ``cma=`` kernel
+parameter or ``CONFIG_CMA_SIZE_MBYTES``
+(Documentation/admin-guide/kernel-parameters.txt).
+
+Everything else is done in userspace, as a Gallium driver (also called thames)
+that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html
+
+The interface is described in ``include/uapi/drm/thames_accel.h``.
+
+.. kernel-doc:: include/uapi/drm/thames_accel.h
+   :doc: Terms
+
+Hardware currently supported:
+
+* J722S
diff --git a/MAINTAINERS b/MAINTAINERS
index 065723fa307c..9ef30eaf381b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8224,6 +8224,7 @@ M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
 L:	dri-devel@lists.freedesktop.org
 S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/accel/thames/
 F:	drivers/accel/thames/
 F:	include/uapi/drm/thames_accel.h
 

-- 
2.54.0

