Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585146;
	b=nVqudnbx4v7Ii8BhX12A5SLCgdX/TCslf7Y3gKi4tqGdpaMTt/8K/gRrUhLOp0Aga6YF
	 Eh/0WNkI/yxQJSbelj83+wARN9RROxvtoYpitkLVAbmbD8zK/p/cAHHkoeYh4DIepj6mk
	 q2xF1+sRuyVZoN4CW0OcGQFFPuAXsBg3ZqR7DvvhX+w8zr2bwZC9ja8zZfoIHuk3GP4/4
	 nGOCnVDYEA+KlvfTaLEaokk8PH0hDyaYKCWjt9tAaq5rgbbmy/ohg3IkPYsaxYNMNoYml
	 lQBEk5lcXsBE06o+PFb2lF2MKEQ30SbAuH7MnQ9e40qtVbNtfc5ZIEMvYpIjqaTTYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585146;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
	b=uIXobFGlTnOq5ULM5GOapyoz6Ct5cEL79oQ/BFMurT174JRoRV3A5ZG5DVWchvTbNuXl
	 EE8DXwF123IbiAhyMCv1LlvtqipfiwXffKP66H0A/EeL0tT0H9h24DUzTFLm4259ACNzQ
	 txHQdIlJWjXFHCqhVYTeg1SDVs+H1pjAYZmgHUgFDA0vSXsrkTjd24GHOuwDMyGAGhs5G
	 POlwurDJcvCKr44A2NY7ilOasoweU5mOyDVH7uRP33PJBkGOQ83p/oe5JV/ezHjty0mBi
	 68Ne5YUSWLwV3NAa2PAd9nx+tXmkCPHSuzwvjSIndRRmURpCj+VkPtquIaryiPcaCkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IthB3tgr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mdsTvs5C;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF7606A33C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AF7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IthB3tgr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mdsTvs5C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
	b=IthB3tgrRm8C1RhUWPkilidQ71+mAEiBL3y+MSpu6WU5IZMJxk5LaX5Jsit987Zeez9MBp
	/9jEXb+58o5HWgPBj0mg3cggV0YZTC1DPn4r5jwT+FWiCu/2IkIbUe6jDCNkrZYPoJZBWY
	kzuEBl38AZEkMRQZICXrwAXIA2XfDAA=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-LdxmJezZO3O2o51QsifiJg-1; Fri, 18 Dec 2026 09:12:23 +0000
X-MC-Unique: LdxmJezZO3O2o51QsifiJg-1
X-Mimecast-MFC-AGG-ID: LdxmJezZO3O2o51QsifiJg_1797585142
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso1277507b3a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585142; x=1798189942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
        b=mdsTvs5CA4XnrGbM2kbri0qBCFOzXyLfKGzM6vwZmRgm+wMYxW9CIpLicrBwWaNw8R
         5umF18mSYGNUBWdP9jCP9hFQ38L0+fRSOA3jEmYXQgi9r5MEw+AAB+1OvQ5GRAe7LVcF
         yJvIV43De2E/uFV/XTsXYE8XXRI8GtACS2en10wcnvzn7d1+7xueEBe9leVuxlg9aFrV
         CsooSm1EKPKE8wKzAanqNSHAy7vV41sLylcZCV25y9jVw32oFSAjzX+Ba5kbvBnNbN3j
         +/tmS+8QFD8n7jbYBx4a1xz29Kgr6WWoNT+bA4/fZo2UR+XdiCF2hOwBAY5ymka4tqcQ
         OF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585142; x=1798189942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ZWdYv+Z2bm8fuAP5zs4aWQWrAolhutLAfic/aI0VZM=;
        b=re6BuS3YHiVj2q4QzAm6GmQP4ztFgYeY+M0ClEYvXtwMhD/OYKIpF4//vQ2RMXta6b
         FXE4ysxMcvDYq4PYbVzDFVWf00s8kbtWOJ38HLkCUalIznXazIcApl8k+DDJ+m4F1v68
         BbY5O2qQuA4RtRK2PzK4kkXpgKI7YrMIcj9JrGrWC2TJO422XbtxY7Yt0hWkIcx4dQ4k
         6z9xyERQZzTDauY8tABpRIfgood9tEnvw58WloEAqGJjythcyF9i2LAIbAo4ylx9iXG3
         W8UkvoONzyUIP2F06OK16xYZtQ1i/QNpRE3uPXciWYcFfpikuLMf3zXK60C+E4bQTrfl
         OR1Q==
X-Forwarded-Encrypted: i=1; AL+hErGMlZiflnuOBVa0EUwtq9yNk5KKv5e87AV1dCTrXD+A/AN07uYf3DD8Y7owu6kHV/F8l0zt0Ssb3YY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKrrxYUmvF3YP5+bZJXjIzf20QSpUvGDP78hmB0jBeuAOCf6PG
	TiFKEFpDAUnlosC9UYX2MyolJHjH5PKuxZ+ZzwApWsxY/QUCPoUj+RMtgz/3aCA4IA6CoJOHGdv
	TYLVBiGRkGyFPn7ffXXmK3ZQTWbr3J2k8q+hlDLwb2Xr7MO8yxy5fy34GbQsEKw==
X-Gm-Gg: AZFdTZcui5UYMQ3n5/oVsqpDVTAJd4F0M5yBWVi6a7mpPuG4ZV5etZfab5+ZdHhaHAo
	Pn99FdPEbNhUql9HQZHwbch7aovsn9+u84nrAVYb12uCCnkjMimHinc71OIUa/lPm1XgL+GNao2
	iARh0GOZm6Arg59xpoYMagZe03+1XuHQPIKvQInMshTlJsRJYyD2+MSTio9J4N/4np5UCW73GzO
	e2mi4sYECS7gEr8M3uTqqEsDVjYvvfOiVuwKgsR+eddrFmoQ3IOOPHWT9NGtNy+j8EFi7YDHN/v
	lo7ZV5g8qs3dLpT7YcTMJTpMOJ/tPiQt0bzPYTUD0q7mcemWpJR/viaQ9CMFHoNCWKUKhS5yedC
	6hFCxJtLqjcQ2Zgx/enoAy6VW8rfP72MO3yXAeFdbjqhRbccrLNjvNdtFxcLnKz6j4WxCSGM6I+
	KYwD/c3I0=
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr3554640b3a.47.1797585141961;
        Fri, 18 Dec 2026 01:12:21 -0800 (PST)
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr3554604b3a.47.1797585141401;
        Fri, 18 Dec 2026 01:12:21 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:20 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Fri, 18 Dec 2026 14:41:48 +0530
Subject: [PATCH v4 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261218-zboot-loader-v4-3-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

A CONFIG_KERNEL_ZSTD build packages the Image as a zstd rather than a
gzip zboot payload. Recognise zstd (and the legacy zstd22 name) and
decompress it with the in-kernel zstd decompressor, taking the size from
the frame header or, for older images, the trailing word. Payloads that
are not a plain zstd frame are rejected.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 125 +++++++++++++++++++++++++++++++++++-----
 kernel/Kconfig.kexec            |   1 +
 2 files changed, 110 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index e7b4315d4594..2fc3c9ff0880 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,10 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed arm64 Image. Verify the signature over the whole
- * file, decompress the payload, and load the Image with the arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init
- * only.
+ * around a compressed arm64 Image. Verify the signature over the whole file,
+ * decompress the payload, and load the Image with the arm64 Image loader.
+ * zlib/zstd are used directly as the lib/decompress_* helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -23,6 +22,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -33,7 +33,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le64	load_size;		/* decompressed Image size */
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -47,16 +47,23 @@ static_assert(sizeof(struct arm64_zboot_header) == 0x40);
 /* Sanity bound on the decompressed Image size. */
 #define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
 
+enum zboot_comp {
+	ZBOOT_COMP_GZIP,
+	ZBOOT_COMP_ZSTD,
+};
+
 /* Kept alive until the loaded segments have been copied. */
 struct arm64_zboot_loader_data {
 	void *image_buf;
 };
 
-/* Validate the header and locate the gzip payload. */
+/* Validate the header and locate the payload. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -69,27 +76,37 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    le32_to_cpu(h->pe_header_offset) >= len)
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	/* Pre-0b2c29fb68f8 kernels recorded "zstd22"; the layout is the same. */
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)) ||
+		 !strncmp(h->compression_type, "zstd22", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_ZSTD;
+	else
 		return -ENOEXEC;
 
 	off = le32_to_cpu(h->payload_offset);
 	size = le32_to_cpu(h->payload_size);
 
-	/* Payload (with gzip framing) must lie within the file. */
-	if (off < sizeof(*h) || off > len || size > len - off ||
-	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+	/* The payload must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size < 8)
 		return -ENOEXEC;
 
 	if (payload) {
 		*payload = (const u8 *)buf + off;
 		*payload_len = size;
 	}
+	if (comp)
+		*comp = c;
 	return 0;
 }
 
 static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
 {
-	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL, NULL);
 }
 
 /* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
@@ -164,6 +181,68 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; it carries its own integrity checksum. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
+
+	wslen = zstd_dctx_workspace_bound();
+	workspace = vmalloc(wslen);
+	if (!workspace)
+		return -ENOMEM;
+
+	dctx = zstd_init_dctx(workspace, wslen);
+	if (dctx) {
+		rc = zstd_decompress_dctx(dctx, out, out_len, in, in_len);
+		if (!zstd_is_error(rc) && rc == out_len)
+			ret = 0;
+	}
+
+	vfree(workspace);
+	return ret;
+}
+
+/*
+ * Older images (pre-9bb15b6bedd5) append the uncompressed size after the
+ * frame instead of recording it in the frame header.
+ */
+static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
+			    const u8 *buf_end, u32 *isize)
+{
+	zstd_frame_header hdr;
+	size_t rc;
+
+	rc = zstd_get_frame_header(&hdr, payload, payload_len);
+	if (rc)
+		return -EINVAL;
+	/* hdr is only valid on success, and must be a plain frame. */
+	if (hdr.frameType != ZSTD_frame)
+		return -EINVAL;
+
+	/* zstd_decompress_dctx() also accepts trailing frames. */
+	rc = zstd_find_frame_compressed_size(payload, payload_len);
+	if (zstd_is_error(rc) || rc != payload_len)
+		return -EINVAL;
+
+	if (hdr.frameContentSize != ZSTD_CONTENTSIZE_UNKNOWN) {
+		if (!hdr.frameContentSize ||
+		    hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
+			return -EINVAL;
+		*isize = hdr.frameContentSize;
+		return 0;
+	}
+
+	if (buf_end - payload < payload_len + sizeof(*isize))
+		return -EINVAL;
+
+	*isize = get_unaligned_le32(payload + payload_len);
+	return 0;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -173,17 +252,28 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_image_header *h;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u64 image_size, text_offset, memsz;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
-	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (comp == ZBOOT_COMP_GZIP) {
+		/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+		isize = get_unaligned_le32(payload + payload_len - 4);
+	} else {
+		rc = zboot_zstd_isize(payload, payload_len,
+				      kernel + kernel_len, &isize);
+		if (rc) {
+			pr_err("zstd payload has no recorded size\n");
+			return ERR_PTR(rc);
+		}
+	}
+
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
 		pr_err("Implausible decompressed size %u\n", isize);
@@ -194,7 +284,10 @@ static void *zboot_load(struct kimage *image,
 	if (!image_buf)
 		return ERR_PTR(-ENOMEM);
 
-	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (comp == ZBOOT_COMP_GZIP)
+		rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	else
+		rc = zboot_unzstd(payload, payload_len, image_buf, isize);
 	if (rc) {
 		pr_err("Failed to decompress payload: %d\n", rc);
 		goto err_free_buf;
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index 7c88bfb63e92..95993a09dfe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -129,6 +129,7 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Enable loading EFI zboot images with kexec_file_load(). The
 	  signature is verified over the whole PE/COFF wrapper and the

-- 
Git-155)

