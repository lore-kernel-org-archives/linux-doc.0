Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591129;
	b=PXncua32apXUNVWD3ZmjzCarS3hqArnrCQ/9MQwbaGlZoaitLI30+pOeTHyzXTIEy2d8
	 GQJ0wxvo02nwH9TPyOHAPpiKybeLV8IpKosckU+//z68jiYv6+NBUKCYKzyEqBcgAdbA6
	 BKN8CaqKxIlJlKbjSLTzUB9xSX1yNS6xTBAdPfqvfFgQfSsZg9PFhFhsaQkuQqQU0DYup
	 PetNZkq6BS50MYQp/vaCyMCpKYXZ12e63GtFW9Ek0FURZePWRZVtFRq7L/A95GT3cGGmt
	 Fp+YbvHf+EPjJqP6EzxeOurYaApy+rWsHx8CxRbopZ8cYxM/p8CEE/+SVqZiG9/C6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
	b=Ed2jvNGgrVtMWMJ33mQRMFC3hKgS3YKI2yVdYZ5lt4Ex/wlwu0OVNqSyxqAuYbxC5V1A
	 Py8l3lwUsu+w2wMckdO9d4J1TsK8ZjTDzAJku4BOUz29itd06NO/c8OfxUk0FWYCeZVw2
	 gGAtKIlx5ulGDWKf1yo9CgFQ1thMVhOykLCP530RgcFYkX4RHB0hsNkJyiEaaiPtYRjMe
	 OKRdKcN5rVEsgr96oA6DOYZLw9GgjyDN4U/ZfcF9GVvVYKRY39xHp1NMK1M9X8S3hbPlI
	 I4/CL8LcgQdL0KfuojSOu9XPm9VBG6wpit3cxp9HtXHvVDdHFync5Ehh51KpKerFDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1584606A33D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1584606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1286060f8f.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591127; x=1798195927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=osdpCWq4L/K30jz7ODvZaKgkOzOB+RttTyK9XFOm62qDJBg3NDhyomyfc26zXxbEQM
         XezxGcbNpXtifhTuQ2MnZu1V7d3ut0TJSGB3kolba8Qw0uZzvr6kafW14LH5V+jN6SAN
         t5tqrO7QWDtpLy0wm0dl5KekqBZZ/N+2asyjkH+XE+/4KBnJ6jXdcOHSWq6H8P+E8oYx
         9IxCuAzmnPJ4iZ3rlK6tYE/DqcEB97LaXTiZlRYJpqY5ZL7Z0wJLfbappEGqRbbG/H97
         y5iF8jQusJkdOjU4ndH9Eo0AiXU5aqLmBA3BUpG/omr3Xli3OKj3u7zj3sS91BMKtdDe
         ZRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591127; x=1798195927;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=TtOUMLfnTHh4hf9xxES9E5eGQaztNYF9uOCEZuSK3/4XzvZU0Wb1XpOmYyol54H51w
         bWPWXQCQklwsp492b9Pr4dP56QU4o1d5sY18+QwstJJeNcsD6DuPlaDSC6Q8ISCLvpgb
         a4FsI+VHcVb9JFOkl6Fubgsa/gHtRq2T584MrtyxvsKoZKTBLabeLlV+9wxF5pPnSFzl
         wKDvtrJFMS8lN6Uh6t008FZRoAWYf8Uft+M6p3ZhBeCEcukwBrXxt7mokDhpHa++FpEn
         85XdrhshUlzWwdaqfWx8dPxXSYdV35HjKtz/pYRio46yCp2zp1dPjaCNH5Xi7X1yNvUl
         rTZQ==
X-Forwarded-Encrypted: i=1; AL+hErFHePISXUszE2HwL3IgAA7RuXykD/IPzWqRutj8x6IVZ2g+iV+4HlokmQnAIB2LfkPlEa1mZN6uwfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUnu2bQmFc5P38cVbjPiz4Lrfae0ORL9Rmiz15lUjIe7q/T2IK
	0UhTrXTQkyyEYlcolX5nXCR2qMmx7ik87ORZFnDzXKoiUkvPxuF3Wtms
X-Gm-Gg: AZFdTZe96JqNQKEZuZhdFsINndQKXOVnC9SBAZpD+4h7oHMJqQSHf/nhfpnXCmmA8ss
	0zmFVURWtHdccqheNVqgAHpoqEf2DbTWE4Krqy9mOQjBsMlmMXtXQjXvFe5ctnEQ0oB9h85L/ZH
	5ysaGCRRZkPCvv+yWpV40g3wF66Sb2+PR7MbeLC+8Q6KZxZ8hj3LFD0sfLJuyPMT7xFh0Pglwy/
	Y6nm2NZXK8xEJ2CoKPMZn5nmkutlRGp6cxUWDngHaDtV2tvIf4KZHs3JqDHxhh6vu4hs4C2oIGK
	8rt1TaHaEUY971kM/j7mJam/1S0xLhlzIjM4xcxfVg8UVdG62HSLRpqql+pGsyqIlJqex96mXGO
	cS6IV2Gt6vD9P3+FIHoqhc3buy6zfWFYcGABz75VY/s9mL1fitdNTXXc+yftE9r60yLc76Ojrdn
	3SUfy8cerxG/vyakGKkJjSVVsD1A5//2ySHdP2cEXnuX+Ly1VSFwTvXLRj4Kwevb+/Gk+AMUBPQ
	C1kQ0vGEwmPNUqcmg+RhLdgU571QMyBeS9o2c6UMgovKCC8o7wePSuJfyQOyl9cyDxpvcFz26mJ
	7VwkAz79gckekiw8ZZZRI8esLtaVI+KWTPuk9VQd5nPtW5I10y74edds4A704tF85mXb9N3agRW
	XVA==
X-Received: by 2002:a05:6000:26cf:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4ec1efbc0a3mr8883007f8f.43.1797591126911;
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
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
Subject: [PATCH v8 2/6] efi: bgrt: add accessors for the boot graphics
Date: Fri, 18 Dec 2026 11:51:56 +0100
Message-Id: <20261218105200.1179158-3-maximpedraza@gmail.com>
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

The DRM splash client shows the boot graphics the firmware left behind,
and needs the image address and size, its offsets and the status bits.
Reading them from bgrt_tab and bgrt_image_size works with drm_client_lib
built in, but it can be a module, and neither is exported:

  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_tab' undefined!
  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_image_size' undefined!

Rather than export the data, add an accessor for each of them, exported
GPL only, with stubs in efi-bgrt.h for CONFIG_ACPI_BGRT=n so that users
need no #ifdef of their own. The variables stay global for
drivers/acpi/bgrt.c, and are only written by efi_bgrt_init(): mark them
__ro_after_init.

The table gives the image address as a u64. efi_bgrt_has_image() only
says yes when phys_addr_t can hold it, and the address and size are 0
when it says no, so that they never disagree on kernels with 32-bit
physical addresses.

Reported-by: Mario Limonciello <mario.limonciello@amd.com>
Closes: https://lore.kernel.org/dri-devel/5d7067de-97b7-4232-9cf6-e4b978696482@amd.com/
Suggested-by: Jani Nikula <jani.nikula@linux.intel.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/firmware/efi/efi-bgrt.c | 76 ++++++++++++++++++++++++++++++++-
 include/linux/efi-bgrt.h        | 39 ++++++++++++++++-
 2 files changed, 112 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/efi-bgrt.c b/drivers/firmware/efi/efi-bgrt.c
index 1da451582812..8f5f5edf5ede 100644
--- a/drivers/firmware/efi/efi-bgrt.c
+++ b/drivers/firmware/efi/efi-bgrt.c
@@ -16,8 +16,8 @@
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
 
-struct acpi_table_bgrt bgrt_tab;
-size_t bgrt_image_size;
+struct acpi_table_bgrt bgrt_tab __ro_after_init;
+size_t bgrt_image_size __ro_after_init;
 
 struct bmp_header {
 	u16 id;
@@ -89,3 +89,75 @@ void __init efi_bgrt_init(struct acpi_table_header *table)
 out:
 	memset(bgrt, 0, sizeof(bgrt_tab));
 }
+
+/**
+ * efi_bgrt_has_image() - Whether the firmware left a boot graphic
+ *
+ * Return: true if the BGRT points at a BMP image, which efi_bgrt_init()
+ * checked and reserved, at an address that phys_addr_t can hold. The
+ * other accessors only mean something when it returns true.
+ */
+bool efi_bgrt_has_image(void)
+{
+	return bgrt_tab.image_address &&
+	       bgrt_tab.image_address == (phys_addr_t)bgrt_tab.image_address;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_has_image);
+
+/**
+ * efi_bgrt_image_address() - Physical address of the boot graphic
+ *
+ * Return: the address of the BMP image, or 0 if there is none.
+ */
+phys_addr_t efi_bgrt_image_address(void)
+{
+	return efi_bgrt_has_image() ? bgrt_tab.image_address : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_address);
+
+/**
+ * efi_bgrt_image_size() - Size of the boot graphic
+ *
+ * Return: the size of the BMP image, as its header gives it, or 0 if there
+ * is none.
+ */
+size_t efi_bgrt_image_size(void)
+{
+	return efi_bgrt_has_image() ? bgrt_image_size : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_size);
+
+/**
+ * efi_bgrt_status() - Status field of the BGRT
+ *
+ * Return: the status byte. Bit 0 tells whether the image is still on
+ * screen and, since ACPI 6.2, bits 1-2 how far it has to be turned to show
+ * upright (ACPI_BGRT_ORIENTATION_OFFSET).
+ */
+u8 efi_bgrt_status(void)
+{
+	return bgrt_tab.status;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_status);
+
+/**
+ * efi_bgrt_image_offset_x() - Horizontal position of the boot graphic
+ *
+ * Return: the X offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_x(void)
+{
+	return bgrt_tab.image_offset_x;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_x);
+
+/**
+ * efi_bgrt_image_offset_y() - Vertical position of the boot graphic
+ *
+ * Return: the Y offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_y(void)
+{
+	return bgrt_tab.image_offset_y;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_y);
diff --git a/include/linux/efi-bgrt.h b/include/linux/efi-bgrt.h
index e6cd51005633..1c287e5fd388 100644
--- a/include/linux/efi-bgrt.h
+++ b/include/linux/efi-bgrt.h
@@ -9,7 +9,14 @@
 void efi_bgrt_init(struct acpi_table_header *table);
 int __init acpi_parse_bgrt(struct acpi_table_header *table);
 
-/* The BGRT data itself; only valid if bgrt_image != NULL. */
+bool efi_bgrt_has_image(void);
+phys_addr_t efi_bgrt_image_address(void);
+size_t efi_bgrt_image_size(void);
+u8 efi_bgrt_status(void);
+u32 efi_bgrt_image_offset_x(void);
+u32 efi_bgrt_image_offset_y(void);
+
+/* The BGRT data itself; only valid if efi_bgrt_has_image(). */
 extern size_t bgrt_image_size;
 extern struct acpi_table_bgrt bgrt_tab;
 
@@ -21,6 +28,36 @@ static inline int __init acpi_parse_bgrt(struct acpi_table_header *table)
 	return 0;
 }
 
+static inline bool efi_bgrt_has_image(void)
+{
+	return false;
+}
+
+static inline phys_addr_t efi_bgrt_image_address(void)
+{
+	return 0;
+}
+
+static inline size_t efi_bgrt_image_size(void)
+{
+	return 0;
+}
+
+static inline u8 efi_bgrt_status(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_x(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_y(void)
+{
+	return 0;
+}
+
 #endif /* !CONFIG_ACPI_BGRT */
 
 #endif /* _LINUX_EFI_BGRT_H */
-- 
2.39.5

