Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282345;
	b=FLOMx8m+5SiuPZlWmHX/wWCVe0YrkVOd4Zrw3+idbk4tvVdMhrNxW1TErbA+ArslN4dW
	 xyZH1X5bCA/n+jaeDl7hHoA/ACb3ls9RAiJs7bXo2syMWwAV9t3drlEAiQDjM8xNpPjuf
	 XSzq0g1M98xL+Xcir6qBVyMddfgQobuZXZlkNdM/VKd8V5IF9BLIaHSGa3qX9+vESupun
	 4lhCYTOWQseanXS4LGA92oz7FZX0AwcqS3CXhZblLfP91KkOLuKLGo2wRFWk3Sa3mK57z
	 0ar9PDvUVdcFIjJwfb5c3wMrTCI/KPs7W5TPIqa5Y9//o6MvvTLfAlmYutPpdV0ZXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282345;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
	b=YCfmdgmMKpfieyfMzRfekNK2oEadBwqyqrH20xg5yJiJRuwplbDiaemH7PNr5bY/Wcgx
	 yV0RG1Ep9zzutWxq5Oz5Nsjsg27PuMbjyCsc+lCDUz0zIbDHzaRM//XaZMzMK10mXxPxT
	 XDBKsPHgBvZX9mdhnag8rk1tJuqBu4l1Cqef+nORIryJelTfZsjubdzKgrga3PUs5PZeP
	 hJjUdWxeF0T2yagY9RmG15BgJcWYwNAgueGsjc1Wcg3IWjbdI3Xx7TWRq1Vz33Rhgw5pG
	 K7EItsPBtXKTdK0XRD7t5BGnQUF2JAAsZ7g+t2FqnF9GOBBG6oYBYw6kefqLbXRmwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7Y9VwRF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MTaLDebZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30B1606A31A
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7Y9VwRF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MTaLDebZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
	b=f7Y9VwRFYvNVVsVgwnyvFppLZsf7SjAkY0jLMmp2Czp38vUO8W+EA6pTM1zX3naujqyoWM
	t5DyJvCBYaHkmQtcCl4Jzwt54IH4kRKLDRyYb+GEF2Vo9nIn63G7CqgAq4xvxZ+EqKg4kA
	NqOPyE6yex5dhDs9S9bghtCMSVvd2WI=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-j9yhIdwzPx-t65Dd_KfMew-1; Sat, 26 Dec 2026 10:52:21 +0000
X-MC-Unique: j9yhIdwzPx-t65Dd_KfMew-1
X-Mimecast-MFC-AGG-ID: j9yhIdwzPx-t65Dd_KfMew_1798282340
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7e7a760e0so5051235ad.1
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 02:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798282340; x=1798887140; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
        b=MTaLDebZalpPVZGp4aWWeuEgt8PMubTur3n61jOAwUNRRVGNNYiutzHFP5fQwpPe5P
         rL1QYXEzInw1IUgbhcKKzj0NZkRDT5D16cq7yoQ5w+av6JynhqwzPyKXIpfnq/FfT+ht
         AO0O/gHazzpotr9lzHmx1rylIQI4z3s87KCMuDlMymlv7nYIJVOmvsUNj1miyHrJu0VT
         PFncAstpO0ksEAE3bx44RfBSoWFrhiUdNlEGn1T2KoMo0TZwBNVSYGDY4HFuGhtPj/wY
         BFCu1F5W8D7q4OODmP0BnXMPOpvbiG7wB+eL+l9PcxIwExsGs9K83kCWcLWY8kPvSi0u
         SfXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282340; x=1798887140;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
        b=zJHxp+ylmAWi0PSiWjoww0mP4CY02ZD9OuCZU1W+V8mkrhm3VETFFeC2SnDzezCP6/
         aO3z0eoWWANnxpL5msVq+hSTtpl6BfjWYvUdniJ+Fe4ZBLz73cGOvXRzuB7Upx/b8dqf
         rydBuR6wNdHRE3WhegfP3GlvDbbum1j+xNrjqtJ9Kz/RkljdPbzKuAbJnbutBgwpUvau
         TybzGB0sBjYZ49QWVxIPshNRrTiY/tBJr5GczAmjD+4jr3vGUzalBzQBv3LXEmzuiSxs
         ErgH/2vc9CdAG7z2gvvrZ/t9QJ0Nbl4+H6pzh4uQMui+yBVG3ejRBnz70kZ6DIaDsF37
         RcKg==
X-Forwarded-Encrypted: i=1; AL+hErEhmUiAVebTF5jp3G/GEKB85foAHztxFOk650zKKRHkaqyg4S/lX+BGbSSjxjQp+AAMqp3EdXENgWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uExhQINcWEQxwsqwDYXmuq6Y/X47MneDiIUqNiCCk0xd7ruJky5
	V+QONBEu1BtLWQ/njIWpvEvKO+dY6/U6pAu7MHXXsp/7JG0S+PJL178SS52bB4bsS4dXLMGVbRr
	xNDGk6zlwdqjY4c97x/llWwMcg8URY4qpg5BNy8MxsYD7atSIlth1xEmPSVtw9Q==
X-Gm-Gg: AZFdTZegwn+tEcOSN9odN9IoJ6/psrrnh9bxNiDQ/mv5dHw1WjFQzYljd74glFGgaQg
	p7XXNl7np6kKY0YS8xZCl8yVe2Rm0daeeILH8IaAkzCdgK17W2kVqNFdkwW3pp+Re+kRzZU7Wxt
	LiOQBL7kzXD1L8FaxE20qmqfKrl0oZ6oUpEQvztLDHQONZFGT8pKeDgE6/Yqn9OYffYskllETi2
	Zvbc5oKx/SHc3XkgE7d8c5mQ2UWkvHbSkE0DIlgzojRQ+XGwECsQb30Vi88f/qP8GGmkXmw85UE
	dBNHhBm2TZnXuspqzksUqQ8mAEkHtavfO6TE4Afj9w64GnfBvuefDNfEE7c8sQ1zKCG2wuN/bjP
	M6jcDzGXd5VgzBaZGdpKPRUC9yX4YX4oqyiUDFF6MwapUv5pHWFjpKg9lUVuoknXeFVXfOKRnKA
	ctwX+Kdkat
X-Received: by 2002:a17:902:cece:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f7722707ddmr109216035ad.70.1798282340335;
        Sat, 26 Dec 2026 02:52:20 -0800 (PST)
X-Received: by 2002:a17:902:cece:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f7722707ddmr109215885ad.70.1798282339793;
        Sat, 26 Dec 2026 02:52:19 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:19 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:41 +0530
Subject: [PATCH v5 3/3] arm64: kexec_file: support zstd zboot images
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
Message-Id: <20261226-zboot-loader-v5-3-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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

