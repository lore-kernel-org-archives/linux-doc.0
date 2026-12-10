Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907630;
	b=sfS3IjYlraO4om+J+qcYuo2UnJVF0NNy2guscOR9/rdYp2HlR9YOJVqewzAxblAnu0Qt
	 6tY4gjmNjNx5qFqanFortEXoXqJRNYHfm1dZHt6NW5SIF6WvBdCy6YP39Oig739+UShW+
	 Tw2lhcuUOh2itxfM9DYuLRCOseXu33thT+4lB7M0swJjBjAIM/nUcGsdyIqoRztxDCDXP
	 fB1qV4XM/6vL1pGJ2IFo0wNmYfjbw9BRD9pWZa667wW0CICY2pa0B7w/NK3uwu42Awsy9
	 cIZ+gUTIPcRfjnx4OttQ+MqA0Z5BLgFEvI+gggo+Hp9OgrhneW9tq1fMsGR8f5MfWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907630;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
	b=Ig4ZFNtvLI47HQVwOyRSzEr0v/PRWc16SsraO1ntc5b34GcxpsHYAcgjT/6Hj6rtLFCC
	 q6MTf4cCL77ITjntU2RWLSK7ZFto0+GwSfYgLNdosFB6jkya9/Ond7qO6M8WAJQHcmgsx
	 bMDRMSO3j+ULGRYyb/04aEsJkFQ61NxEjfbm8ecN3a2fX84sqV0/hsxz9GCjuaYGPGvaB
	 PXtSt0W/ps69c9kKSFICQviuAAUnLwcjL3sJ2UmIzDQdmvBJyGY9Gxr2AC3WkA4xqDYsm
	 ReDzqtmkg44du8AC3SrEfG0urQac2K/bdP7WbJUKh1hjXhKy+5HXgAmvz2sTFYTl7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDNuF4wZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hP2yTEte;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94311606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 13:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94311606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDNuF4wZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hP2yTEte
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907628;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
	b=VDNuF4wZ+xn2VX5nB899ZNgopzY9wNzZ4zSM9201MdbG2eDq/+HpdPDJOOGA+hOEiU+Srj
	NL+NHbQ+05d6IdrklMMbo7tpt9qoPRflsfDmDk/22LNeVxDj6ae1O+NMp3x56x/ttMlksU
	+cH03BXbENX5iU9gKcwSgck4ZlUvR8s=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-532-FIIKdmreP4CiQva4eMeigA-1; Thu, 10 Dec 2026 13:00:26 +0000
X-MC-Unique: FIIKdmreP4CiQva4eMeigA-1
X-Mimecast-MFC-AGG-ID: FIIKdmreP4CiQva4eMeigA_1796907624
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so26923855ad.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907624; x=1797512424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
        b=hP2yTEteQBUoxKxT9T/58doq37CofWrNfPYsAfI0s1kwlJTzxMWW5KaujYm4Oim3lS
         f4cVQE+6g4QdTdKVuMYBKD0qaA4H8X08DLShs7kuWkJYDUMrLRmLEyG17i00tHlKYmfo
         Y7iAeagvkK21c09p6hrsImvLQRh1csa5TGYida7iqTs4/FBrXBF1u2uSjGfP1kjlwGNE
         YgfemhSL3tTJeo3Ak8I8ghYOkZyJq4nkGMYAqAchDbgAjQcaKsl8Qf5D8VMV9IfjmJFf
         kqFSIfopaQak0kS7dw8tQc9lpBqcJfzHS5Henu6rzIXiZe/rK2tX5969YMdrAXwFCOYJ
         VbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907624; x=1797512424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
        b=Aq+BSvunKOviSyBRVg7pO/VZs1TxQpC+TcWJ2p63brI1czRBJUnKz3QORhtU88Gghm
         J1xxUV+iPNh9rF/Yi5vWNnxXWa7DwKrc8PPCQSJtz1iHWs/fO7QcvrIQE+cDRi8A8qBs
         /ZQk/zzXshxKlimquEwYEnK5/3eXN2y35PFnw7P8wrDSatLrVa2AnZdr58mX+c6HCQaj
         S8iGj35FaUrpu0GFuHaDNgB9hxYgkjxy6sHRlsho0GBVLJYp0BIj0kSJO8++g7jO8E4f
         gnvrCrVyfMGZmC7RxonlqIh0mq9Vm3cDrIO9mGk+CRdmfRktynlZGhloVgWGtYEFO+xt
         4vrQ==
X-Forwarded-Encrypted: i=1; AL+hErElNb2NYzCRRd566lGX+eEiUJhOy+TYj7cLadDLUGO/rJzkcx+chhVA17BxL+e6lfTcE2CeNYQ6H4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd12qdLsdFgCtkSVdcxPMHIdZKx1ET4AZpTKcUcaB8MdnZgGwA
	4bGikqwF4vxx1Bzb89ZErN3vvmQ3VElGhLMe4X9kUrp7/eshScZnYrheBMUmlAYjKQyvlddA/hb
	v18SpjlKI6OH4PwkR0lU6+lCT94SodPWBdQn71kRKi7lOTWvzBS0Z0gBfUX8Nbg==
X-Gm-Gg: AZFdTZfzswESp79fqvVa+09k8UP9sUfCbktHa0VWDDPXtRq7/gEBH3BWSYAz1Okk8jM
	VSSY7h0W+Jny+g6zsId8dWYmyOGXxjU4Mj7Wn/HtxsT8ddIe707a5uKHVcNeoW99xUJ+WGTM6UW
	7FIWBHxe8aR9Hc0EJPCGIH65apANbEPA7djUgiPOMyrH5TrFas04ed3yNEciwnmREHA24AM7xpZ
	i/csTHF5XliPFX1RZngkYQyrpk3DStQAktYGcth7bAy1JtZzHsetjgNAEDeHdcJ2y+9El86O140
	BXevnh+E7pyhbJDGsEPhL+qguN6hH8eIagoJPWyTXSHxe0qdlGia03T+lcjR7+uz2tpc6fMN1Al
	QsoMUVMySc9UFjWXt4tAzAM/hol/ndizrh+iHnR9+vR9UKP68bruAuHu/3qR08DeDcsObcql7cw
	==
X-Received: by 2002:a17:903:32c2:b0:2ed:379:158d with SMTP id d9443c01a7336-2f42c3ebd9amr63311135ad.9.1796907623342;
        Thu, 10 Dec 2026 05:00:23 -0800 (PST)
X-Received: by 2002:a17:903:32c2:b0:2ed:379:158d with SMTP id d9443c01a7336-2f42c3ebd9amr63310535ad.9.1796907622734;
        Thu, 10 Dec 2026 05:00:22 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:22 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:46 +0530
Subject: [PATCH v2 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261210-zboot-loader-v2-3-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

A kernel built with CONFIG_KERNEL_ZSTD is packaged as a zstd rather than
a gzip zboot image. Recognise the "zstd" compression type and decompress
it with the in-kernel zstd decompressor. The uncompressed size is taken
from the frame header, falling back to the trailing word of older
images; ZSTD_DECOMPRESS is selected so a gzip host kernel can load a
zstd target.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 116 ++++++++++++++++++++++++++++++++++------
 kernel/Kconfig.kexec            |  13 ++---
 2 files changed, 107 insertions(+), 22 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index 0fc743b2d781..51383c5b0f47 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * around a compressed bare arm64 Image. The bare-Image loader does not
  * recognise the wrapper, so without this loader a signed zboot image is
  * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
  * Boot.
  *
- * Verify the PE signature over the whole file, decompress the payload in the
- * kernel, and load the Image via the normal arm64 Image loader. zlib is used
- * directly as the lib/decompress_* helpers are __init only.
+ * Verify the PE signature over the whole file, decompress the payload (gzip
+ * or zstd) in the kernel, and load the Image via the normal arm64 Image
+ * loader. zlib/zstd are used directly as the lib/decompress_* helpers are
+ * __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -27,6 +28,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -37,7 +39,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le64	load_size;		/* decompressed Image size */
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -51,16 +53,23 @@ static_assert(sizeof(struct arm64_zboot_header) == 0x40);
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
 
-/* Validate the header and, on success, locate the embedded gzip payload. */
+/* Validate the header; on success locate the payload and its compression. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -73,27 +82,35 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    le32_to_cpu(h->pe_header_offset) >= len)
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)))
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
 
 /* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
@@ -168,6 +185,59 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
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
+ * A zstd frame records the uncompressed size in its frame header. Kernels
+ * before commit 9bb15b6bedd5 appended it as a le32 after the frame rather
+ * than inside it, so zboot_parse() reports the frame size only; accept that
+ * form too when loading an older image.
+ */
+static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
+			    const u8 *buf_end, u32 *isize)
+{
+	zstd_frame_header hdr;
+	size_t rc;
+
+	rc = zstd_get_frame_header(&hdr, payload, payload_len);
+	if (rc == 0 && hdr.frameContentSize != 0 &&
+	    hdr.frameContentSize != ZSTD_CONTENTSIZE_UNKNOWN) {
+		if (hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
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
@@ -177,17 +247,28 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_image_header *h;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u64 memsz;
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
@@ -198,7 +279,10 @@ static void *zboot_load(struct kimage *image,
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
index efb137be38f0..27fa9920bfe5 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -130,14 +130,15 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
-	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
-	  for Secure Boot. When kernel image signature verification is enabled,
-	  the signature is verified over the whole file, and the payload is
-	  decompressed in the kernel, so the signed kernel image a distribution
-	  ships can be kexec'ed, and used for kdump, without user space first
-	  unwrapping an unsigned Image.
+	  PE/COFF wrapper around a gzip- or zstd-compressed Image that
+	  distributions sign for Secure Boot. When kernel image signature
+	  verification is enabled, the signature is verified over the whole
+	  file, and the payload is decompressed in the kernel, so the signed
+	  kernel image a distribution ships can be kexec'ed, and used for
+	  kdump, without user space first unwrapping an unsigned Image.
 
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool

-- 
Git-155)

