Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282338;
	b=ONW/nzzCYtu2PDWLqx0CnBMWzPadXTVfU6LrNfKzdS/cO3PyKGfrf15BU1Z+08bpFE/T
	 9D2zArgqf+BvP0RdZxkepoih9ed7UuejuujFukMyHtAX4K0VDA7Yl5zgsQMREcBhmKkAq
	 RhQ2TvrfTawP05oGnaSpyhIC/a7KAx4U2bkFXKsDSviBAweNSV1Mwb3O0Kx8FIa0+2292
	 NegBtPEBfE4sXFMaqBx6S/gqindRRejSICLun2yhZqgZmzN+qXnjoU+OD34amvvnjB/1G
	 qMXKNvLebHgTTOuVIM9LDsIiJIljJCvEHtb3EqN6GaAB8rfn66I2Z797ZSCPSa4eK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282338;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=ojwxJwSgsYfg+dXVKIRC7No+SCdXI3JJo7H2a8gmjwa6AfbciQ67piW/IxT1QsJuw7nf
	 pFbMM4nkZlxXDfUwGvTO58TkYLpuPDOfJZWZhqLKNBtpWizJslUCp/xpP8bTCEW5NkLPl
	 cMqiyS8vERR/xhsVjR1eYMqVswnU+4rDvdb3Y69UimmpXIZ6CRAJGkphPrIyabrxNwHbL
	 gmlRHmsXtMk+tL+3PrzAZB1bVuonhsPVmIHli310pdGZZPoeACViMc1tHGlIuq2na+aBY
	 tAbbIjeYRf4PmlUnwb17xOU1936iMKJ+9LPpwSEyybUtUCFQYx4N/FZ7TL1oUvS9itw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S4ctmLNg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNFHruS8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BE6606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S4ctmLNg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNFHruS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=S4ctmLNg2LgXjB17VZnPOENuuG2kz26wjbcG+oWJbn2UYJUfYZOz5Lm2w951sUhGrl8vK+
	W65uualtPEtxY/6yx+bjiMmbtLGdPNEAFBsQ6Yb5PwXofNU7c3NnoqkQHTS8dzZGwTZqZZ
	K4rUQU4U5zO33PH7R0y3gWPb41Xf6dA=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-9rQ5fXCpMgWE28Sso_Hg7g-1; Sat, 26 Dec 2026 10:52:15 +0000
X-MC-Unique: 9rQ5fXCpMgWE28Sso_Hg7g-1
X-Mimecast-MFC-AGG-ID: 9rQ5fXCpMgWE28Sso_Hg7g_1798282334
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso28498115ad.2
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798282334; x=1798887134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=dNFHruS8WJUDUD2kvpTIMYRPehtjrkXiNltK8lby6hsbikxvZYlCM7sZueB/J7wEhp
         0uA2SFm73ZvRoapkA/scoQrGZHBeu5d6WD+UZobJTmWb8J4EDbC9IO32mjD1AzSMVPxw
         8qcqV8pXGTSoAhKwM69XBa8E1tXwhS68E6cYl4Ll5zkxUi5IOhBCGrxR6PNakolOrTJ2
         Tvrjj/EqmiVqIS0IIH0I5F71Vx+IhH0VoHY/W5o2QnxgBzTDmtrjl11axAFfpJq57Zky
         LPK9VTKySZ9ub8Ga2YDFQmq1iGvBePVLboY1BZYbG9HCED8J73Q+tM6HWvUK8UF1u4z+
         x1lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282334; x=1798887134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=G6uhoQw5t8UFJkE0B3LdsMBr1THFRTO0xLfZYcDSeypN7Yd8IElE8pfNJIyMQ1dt7/
         Tc8jtjA3GrUTj+PA4kboaym+0odcYyKv93SaObpaoWWyqOMCQjifm0RFUztsA8mTgr6X
         mjeygO9ioygwYFgVs+4Z8o7CPRrniTD6uh2webAgGimDbXRg470rZjsH5oX3k7cSKR4d
         CAAh6OhTZm96Ij9gF/6+JU17I5zIARlMEtdyX+cY25PUhVdRRqJ0YcS04MFOZC/fNg17
         4LSX/Vk2aprUhHGN5jA8DscNwM0PtUCQkx+cucSQjGRUsxrAyhctrhqGdDQeZpE/ubL6
         EsAg==
X-Forwarded-Encrypted: i=1; AL+hErE2oQXSX2Jzj8hpGFwdvVSuCPBv73QeEdCRo3Be4PqZi2DmVhIeYzqG4rOZ9FJE32RU12ryuS04F2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHIDa3XqgNCwzmVUs4SVv/WiAFXVCrNbklhV4mKce7v4j+MWKR
	UIuApZivA4joOD9tOGwlqNYYAbWLZoqCqr8lyJ23QhElMZZDEquY+g554Ee12Qfqab3EsYQ0Zs5
	gUUBwr1duvm0hMW0oCQ0fJBT7pIf8UD/LNSfgelGf2zNhsqKYb31JPlY+fmjEBA==
X-Gm-Gg: AZFdTZd+S/EUrQKxKZpwXpQNR//+iqiKQxFidRjGhyZCG6TrffLZ/jyAtyNdOfuYgNk
	JWT7kW6ff9Iapk9Ss4jub8ogqpWbVXngeEt8kjPaaaGByf46hyeVZSBeggZFP6i7qFKeYu5sZ9F
	/5JiW2lLe98rjE66jGdLzdYvtth5Njy8eI8Bc5cTiW6JCJFVfStwxenXrZUZTckGE2u4KVX1cD+
	ab8x7xdILs369GzlciJsR7/UqFMZEQEhDv1Nojqx9zFSh0HkhugC0QBuin6e7XSjC3BLMMWT95n
	DKZlXwt1GqukS0StkhMfZNnU5lIlCtMJBQN1z+kSWJIRAG7ZGoGFbCjIXEDbubKhxF9QaxLnbOw
	14zXagfYqGu2WZgbyZe1PaTPYiJ3zkiCPN6qPdeDsI4n7VBu4t9x8YhlElGjV2n0z5rARnOTL6x
	E8YoskGiP6
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470545ad.27.1798282333872;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470485ad.27.1798282333471;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:40 +0530
Subject: [PATCH v5 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261226-zboot-loader-v5-2-7e98991a91d1@redhat.com>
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

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)

