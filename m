Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907616;
	b=BcV8/kDXI/yoxibq8Jro3mxHR/vbQIfwaYJ4wR5f7C4Qy+wm09JOJlWqoZKiCCdgBSRO
	 8aFIouum5Upt7T2wMKuxUQEZ3C1N1QIoabDsCXn379oOP/cO7M5g3qQc9jeZQ0sdoBSt7
	 jBGdk/HH57IBHMbd8zm++IxRzhCcKETB0Cq7AO4DoREBnLI9eTmUumS7RiMSnYvDmHmIN
	 NY/Xyr63KVT3Iued9eWgGiE1gBi40oGHuw1+9pmMnI7Se0eFpMhfOu5xug18Pz/lF2aKB
	 A0vm7M/hduTgJgIkybnnT7aBvPgIOkMbSPVknXGOIPiCQpNsc9iawVRBI6vABlAeycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907616;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=cXlkDQB60QeMV47VdY/0WdFCMkBK3Uih45giuTWBOz0=;
	b=COuW+BsXhZN5oeyF0dJK/liO+Tnu4H02HxOwLZAOENw5P/AA5ipOhRQl/uq/RHY/1Pyw
	 Dar2DQAFuyv7lzSGqz+U2D5ALAlH4ECcfGfAskH6peZvqT0HlCraTHCvA4dyQ2hhc8rug
	 77zikhnflv4nBhjQ6L0g7+Xew6w1mArzSVEVFXrcRBSSNek6F4XPq4D24tJwKDx1RCUmQ
	 R/kPzom6jwwl2sQDp4HeygqNPmfxMXU1rV57R1rXwQxaRONUeGA/I3ENyfKZnUJ++WcEC
	 yjSk9EtT184jv2EsqrDoj0/om3QRZtsDPwtnqHpbECRYO6vGmgLNLRX4Ypfm4FAt1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BBZD+xAv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TH4HDEcK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE69606A32F
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 13:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BBZD+xAv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TH4HDEcK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907614;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cXlkDQB60QeMV47VdY/0WdFCMkBK3Uih45giuTWBOz0=;
	b=BBZD+xAvEavFMLvBFqubOJLG7m/tl3juFDP5lhlSmiOg+5jWgtd3tNbvONppqakVx29ye2
	oUovQs7YPXVp4VAhQkEUacK38rOPThLM+03uptZ1l2oLcaC/xuBBWpH03p4phavZYXaujr
	MungMRnefbG7ykzYMyadz3cwymFmTNs=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-Q_64XqpMO66TrG_Z1wXX9A-1; Thu, 10 Dec 2026 13:00:12 +0000
X-MC-Unique: Q_64XqpMO66TrG_Z1wXX9A-1
X-Mimecast-MFC-AGG-ID: Q_64XqpMO66TrG_Z1wXX9A_1796907612
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so9486735ad.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907612; x=1797512412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXlkDQB60QeMV47VdY/0WdFCMkBK3Uih45giuTWBOz0=;
        b=TH4HDEcKQLFkUSmLtGnekyOFbDs2iZOyr75cJZkPJplrwHlNR55rEKgvrewEcnJdZK
         Rgtb53EQgQMvflbsnlBNMpRx5IdWwhQiEo5Pvr4eI0Qj1vf+r+7/nugnV90VtUIumbxR
         JxmsbACT9CSIp+EUtljH3Pj+KIPRssKWe1Yh7IzOzf8V2hl+02r5AFOMG3LaUzqVCX/A
         7fGYsDloR5nKZi5MQ/hd1UH85gYayYtv49L+FmElNK9/nXNHcq+q/ONd4yHvgeUgmJQJ
         Zv9rypDY+XvtHqROvYdtXsK9CccPP8LT8i0CCXB4C+Lo6FJih2RsRo9PO36S2/xkvTOi
         3GwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907612; x=1797512412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXlkDQB60QeMV47VdY/0WdFCMkBK3Uih45giuTWBOz0=;
        b=TB9/xBvYdgDitgj0ZK0VFmbMPGJGxT+05eiqqstVkrgSMpeUUsKSVXOGHbHYCjO5FJ
         F4MSDLqnAL5VlxH9TOE2G24omFK9rgbBPiTEchhuShXq3pgbZaB7Vlo0Nz8tecGx9dkQ
         yk31qGptguDkdQ7M0qMFhF2b5MFBec6b1cjgyxzfZXfgQVwC3UtfeEhTXd71j31YvtmG
         HRudx0p22Kmd+Z6eq8+xKYyTQ+Kx4quD7pGADHkKpFxweAMZNaPSHQ2xyS/xwCwDf6qF
         8OBCvwXdvDSzN9sKmqM80JxuYGfCujn9sLmaI5ugi4Spu1pQEn4aD8kr1TX6eDWyD7lO
         al+A==
X-Forwarded-Encrypted: i=1; AL+hErE3h55X7irb7FM/pk7lUkqOPYQhSOe686TXOUsIwDW7EWv4nnkQ22jttYdOXD6nxyGqzheorg99a7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb/X4ZRSSGoSZdG0mU2eI5EI9bZ6CyMYETpBc9uBYHkBa1xt+x
	6R/8aTyCahy5w9+abd9KilQxBM8jf5qL7BSIAIMLB4c3Bli8UAnSm4lRJCr/HgH+E/UcWu0AuZN
	A3pJPDq4kxj7uiucu5faxiVzY+VlxHOki3+gwg2pj9fRZxDrRBIk4RtqzlsxUXg==
X-Gm-Gg: AZFdTZd5Cz6ZnPdN4+2f7keBrKNhCuk6xv0Ese2ZP3JbxhcN5+CRRH5tHqP9Sgrxi6T
	eGt78i5DDt6S+7xVhLWt4IcJ+PCqeMTUO5OYTRcjumqhxD1dBJUNsLWyGYSh5yqThXbBJLmd0CN
	NPJeWX2KRFkeILqinmRS62Ph72SJ9FYwnBX1nlwclKiyBdCGYm3YO/5CjB7HZJOzm8X/FszttN5
	E4o5u467YPdAI2v4LwuWKmZ4rO3DyaaF2n50OlwbMOp4ryj3t/pJMbOcbuSBe+0WrpNXvL8ouOp
	edTxmWG1bbh0XtMrSs4Z3f6MaxbcaJ1ThUmNwkZkMbGUCz65lNYXsriOtj2k7XqzUQIjX6DATwN
	6XUZ23a42RyxrM4rPEnVIPW3Bu9bfm6YRwzxo+A/tum8hnF5rW7P5C0+Fo/DUB9JApNV64S3Myg
	==
X-Received: by 2002:a17:903:4b0c:b0:2f3:ff8d:10fa with SMTP id d9443c01a7336-2f45737a813mr20146345ad.36.1796907611349;
        Thu, 10 Dec 2026 05:00:11 -0800 (PST)
X-Received: by 2002:a17:903:4b0c:b0:2f3:ff8d:10fa with SMTP id d9443c01a7336-2f45737a813mr20145895ad.36.1796907610716;
        Thu, 10 Dec 2026 05:00:10 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:10 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:44 +0530
Subject: [PATCH v2 1/3] arm64: kexec_file: add EFI zboot image loader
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
Message-Id: <20261210-zboot-loader-v2-1-e1a0fffacd19@redhat.com>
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

On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
kexec_file_load() only has a loader for the bare Image, so it rejects a
zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
only interface that verifies the signature, this leaves kdump without a
crash kernel.

Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
option: verify the PE signature over the whole file, decompress the gzip
payload in the kernel, and load the resulting Image through the existing
Image loader.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/Kconfig              |   1 +
 arch/arm64/kernel/Makefile      |   1 +
 arch/arm64/kernel/kexec_zboot.c | 267 ++++++++++++++++++++++++++++++++++++++++
 kernel/Kconfig.kexec            |  19 +++
 4 files changed, 288 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index f28c54007cf9..1aca2e8a92ec 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -91,6 +91,7 @@ config ARM64
 	select ARCH_SUPPORTS_KEXEC_HANDOVER
 	select ARCH_SUPPORTS_KEXEC_IMAGE_VERIFY_SIG
 	select ARCH_SUPPORTS_KEXEC_SIG
+	select ARCH_SUPPORTS_KEXEC_ZBOOT
 	select ARCH_SUPPORTS_RMM
 	select ARCH_SUPPORTS_RT
 	select ARCH_SUPPORTS_SCHED_SMT
diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index fc5d1a0c38b3..3a795190cf91 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -65,6 +65,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
 obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
 					   cpu-reset.o
 obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
+obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
 obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
 arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
 obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
new file mode 100644
index 000000000000..0fc743b2d781
--- /dev/null
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -0,0 +1,267 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
+ * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * recognise the wrapper, so without this loader a signed zboot image is
+ * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
+ * Boot.
+ *
+ * Verify the PE signature over the whole file, decompress the payload in the
+ * kernel, and load the Image via the normal arm64 Image loader. zlib is used
+ * directly as the lib/decompress_* helpers are __init only.
+ */
+
+#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
+
+#include <linux/crc32.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kexec.h>
+#include <linux/overflow.h>
+#include <linux/pe.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/vmalloc.h>
+#include <linux/zlib.h>
+
+#include <asm/image.h>
+
+/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
+struct arm64_zboot_header {
+	__le32	msdos_magic;		/* "MZ" */
+	char	image_type[4];		/* "zimg" */
+	__le32	payload_offset;
+	__le32	payload_size;
+	__le64	load_size;		/* decompressed Image size */
+	char	compression_type[32];	/* "gzip" */
+	__le32	linux_magic;		/* LINUX_PE_MAGIC */
+	__le32	pe_header_offset;
+};
+
+static_assert(sizeof(struct arm64_zboot_header) == 0x40);
+
+/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
+#define GZIP_HEADER_LEN		10
+#define GZIP_TRAILER_LEN	8
+
+/* Sanity bound on the decompressed Image size. */
+#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
+
+/* Kept alive until the loaded segments have been copied. */
+struct arm64_zboot_loader_data {
+	void *image_buf;
+};
+
+/* Validate the header and, on success, locate the embedded gzip payload. */
+static int zboot_parse(const char *buf, unsigned long len,
+		       const u8 **payload, unsigned long *payload_len)
+{
+	const struct arm64_zboot_header *h = (const void *)buf;
+	u32 off, size;
+
+	if (!buf || len < sizeof(*h))
+		return -ENOEXEC;
+
+	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
+	    memcmp(h->image_type, "zimg", sizeof(h->image_type)) ||
+	    le32_to_cpu(h->linux_magic) != LINUX_PE_MAGIC ||
+	    le32_to_cpu(h->pe_header_offset) < sizeof(*h) ||
+	    le32_to_cpu(h->pe_header_offset) >= len)
+		return -ENOEXEC;
+
+	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		return -ENOEXEC;
+
+	off = le32_to_cpu(h->payload_offset);
+	size = le32_to_cpu(h->payload_size);
+
+	/* Payload (with gzip framing) must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off ||
+	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+		return -ENOEXEC;
+
+	if (payload) {
+		*payload = (const u8 *)buf + off;
+		*payload_len = size;
+	}
+	return 0;
+}
+
+static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
+{
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+}
+
+/* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
+static int zboot_gunzip(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	struct z_stream_s strm = {};
+	unsigned long hdr = GZIP_HEADER_LEN;
+	const u8 *nul;
+	u32 crc;
+	int rc, flg;
+
+	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
+	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
+		return -EINVAL;
+	flg = in[3];
+	if (flg & 0xe0)				/* FDICT or reserved bits */
+		return -EINVAL;
+
+	if (flg & 0x04) {			/* FEXTRA */
+		if (hdr + 2 > in_len)
+			return -EINVAL;
+		hdr += 2 + get_unaligned_le16(in + hdr);
+		if (hdr > in_len)
+			return -EINVAL;
+	}
+	if (flg & 0x08) {			/* FNAME */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x10) {			/* FCOMMENT */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x02)				/* FHCRC */
+		hdr += 2;
+	if (hdr > in_len - GZIP_TRAILER_LEN)
+		return -EINVAL;
+
+	strm.workspace = vmalloc(zlib_inflate_workspacesize());
+	if (!strm.workspace)
+		return -ENOMEM;
+
+	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
+	if (rc != Z_OK) {
+		vfree(strm.workspace);
+		return -EIO;
+	}
+
+	strm.next_in = (u8 *)in + hdr;
+	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
+	strm.next_out = out;
+	strm.avail_out = out_len;
+
+	rc = zlib_inflate(&strm, Z_FINISH);
+	zlib_inflateEnd(&strm);
+	vfree(strm.workspace);
+
+	if (rc != Z_STREAM_END || strm.total_out != out_len ||
+	    strm.avail_in)
+		return -EIO;
+
+	/* Check the payload against the gzip trailer CRC32. */
+	crc = crc32_le(~0, out, out_len) ^ ~0;
+	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
+		return -EBADMSG;
+
+	return 0;
+}
+
+static void *zboot_load(struct kimage *image,
+			char *kernel, unsigned long kernel_len,
+			char *initrd, unsigned long initrd_len,
+			char *cmdline, unsigned long cmdline_len)
+{
+	struct arm64_zboot_loader_data *ldata;
+	struct arm64_image_header *h;
+	const u8 *payload;
+	unsigned long payload_len;
+	void *image_buf, *ret;
+	u64 memsz;
+	u32 isize;
+	int rc;
+
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	if (rc)
+		return ERR_PTR(rc);
+
+	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (isize < sizeof(struct arm64_image_header) ||
+	    isize > ZBOOT_MAX_IMAGE_SIZE) {
+		pr_err("Implausible decompressed size %u\n", isize);
+		return ERR_PTR(-EINVAL);
+	}
+
+	image_buf = vmalloc(isize);
+	if (!image_buf)
+		return ERR_PTR(-ENOMEM);
+
+	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (rc) {
+		pr_err("Failed to decompress payload: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	/* The decompressed payload must be a bare arm64 Image. */
+	rc = kexec_image_ops.probe(image_buf, isize);
+	if (rc) {
+		pr_err("Decompressed payload is not an arm64 Image: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	h = image_buf;
+	if (check_add_overflow(le64_to_cpu(h->image_size),
+			       le64_to_cpu(h->text_offset), &memsz) ||
+	    memsz < isize) {
+		pr_err("Image header does not cover the decompressed payload\n");
+		rc = -EINVAL;
+		goto err_free_buf;
+	}
+
+	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
+		      payload_len, isize);
+
+	ldata = kzalloc_obj(*ldata);
+	if (!ldata) {
+		rc = -ENOMEM;
+		goto err_free_buf;
+	}
+
+	/* Hand the decompressed Image to the normal arm64 Image loader. */
+	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
+				   cmdline, cmdline_len);
+	if (IS_ERR(ret)) {
+		rc = PTR_ERR(ret);
+		kfree(ldata);
+		goto err_free_buf;
+	}
+
+	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
+	ldata->image_buf = image_buf;
+	return ldata;
+
+err_free_buf:
+	vfree(image_buf);
+	return ERR_PTR(rc);
+}
+
+static int zboot_cleanup(void *loader_data)
+{
+	struct arm64_zboot_loader_data *ldata = loader_data;
+
+	if (ldata)
+		vfree(ldata->image_buf);
+
+	return 0;
+}
+
+const struct kexec_file_ops kexec_zboot_ops = {
+	.probe = zboot_probe,
+	.load = zboot_load,
+	.cleanup = zboot_cleanup,
+#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
+	.verify_sig = kexec_kernel_verify_pe_sig,
+#endif
+};
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index b7e29e4d4ad0..efb137be38f0 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -120,6 +120,25 @@ config KEXEC_BZIMAGE_VERIFY_SIG
 	help
 	  Enable bzImage signature verification support.
 
+config ARCH_SUPPORTS_KEXEC_ZBOOT
+	bool
+
+config KEXEC_ZBOOT
+	bool "Enable loading EFI zboot images with kexec_file_load()"
+	default y
+	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
+	depends on KEXEC_FILE
+	select CRC32
+	select ZLIB_INFLATE
+	help
+	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
+	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
+	  for Secure Boot. When kernel image signature verification is enabled,
+	  the signature is verified over the whole file, and the payload is
+	  decompressed in the kernel, so the signed kernel image a distribution
+	  ships can be kexec'ed, and used for kdump, without user space first
+	  unwrapping an unsigned Image.
+
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool
 

-- 
Git-155)

