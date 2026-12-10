Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907623;
	b=1V+24Eut76Mv3hYCkNyzAZq/iRbom499Pq22fJSaHlE5LVmp8V5JsfBmb1MI0plc16WG
	 xjuST0odMWWhmSc1bl3jQQ7thf0tG/wY663xWnrI9/Qk3EBIWSgy2E7wU6I43svL6/Ahu
	 iLZwGl5i1VXBus2eSmh51Cp/1CxMQCWDQ3ajWcIj0SyFm5zNAck3Gtb3T6SXDuWuQKVPl
	 CKuxiDlYaSDYB5pXWau4sgS20rQEEpBu7dD5W/mNmDSqFtWs7D0TXbIBaVgzgLV7DIu8O
	 Ztde0SG3tob3PhqLQCerhPrHpitZy7ie7A13W69eBPfNt/QUUnhIMmrhHKMRvqXsetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=fLtYJO0twhRawQ5bkKmLfjrRle19u5tp/LtNt2DKY7PTw4VDQy9+o7RGkvUejOgHhLYo
	 SRYrEw6BJMUYCXk/gFljUdEj3uuVp50Co6UBk2E6IFbie8+MTI4Kt65dBLjm5K5jlr7iR
	 KgT6Rkpw2N5qjTEyRnQadzPFHZlwwnyvrbCJZFmdxLFBRF1An+agU/gDT7iASI5/AZvt4
	 Nz7OOizTJ0+FNlBkDakPejWJybmUbADaLxdLr1oGilNklNWg4eyp3N+SCtWVx9+4DV+1f
	 vkdFStk0BL7YeyvF+8NJ7qcS0bPbemkfOlzyuz5WGV0emnKBaNJfya81HZ0sdKpq+vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvgmGicC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T3TJoMY7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DFA606A329
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 13:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DFA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvgmGicC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T3TJoMY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=VvgmGicCklXdouLakefuxpzFENGZEw2uDx+xVZTzHtp5WCOLP7ZYh+u42G68WPHCDoHpJ1
	CXuhmBQ9LPv+vGGL/HajAuf27UXGXPJmk/nKpXeRAjE6JKGmVkWJLVGAPBjP3UUcbNjVdM
	1r6PKgsjG4TzdIUjsG3+5ON8oJuO76w=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-OzmzV1UGP8SrzoLwFaXgmA-1; Thu, 10 Dec 2026 13:00:19 +0000
X-MC-Unique: OzmzV1UGP8SrzoLwFaXgmA-1
X-Mimecast-MFC-AGG-ID: OzmzV1UGP8SrzoLwFaXgmA_1796907618
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so7498165ad.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907618; x=1797512418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=T3TJoMY7PfKNFu1FuVTx8hFmqjGoyd4Zaz2UT1JKkik5w62JrXaHIPGE/8t56VnhiE
         B5uvE73W3ZHjpKt/2CWibXuGySidXGXestQ0FQIfErsT/zg0m2YWfNFTAAM85jAIB8Xb
         wJntElHPomjzuAD+TysLO3IlsEcsfq0pkCtRuM+I0lv9ZyL/lDkOV/XciPgr0UP1zRuQ
         H7R53xVcg77XVsIN/T12RxpjRStpoI5cb25XVtYsaznPiHkLlBHuewESgW8PdN6pO4/2
         LnuntTfdBLlzdnpuv962s92ugWZhGuD60lqbcFuubAN8DCuCd8jYzFyvQsPlnMKz1Lae
         rB8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907618; x=1797512418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=NUsByDl2Py404Rojhs7Uhr3KkmY2FmE9kUM8oGIkY/zphXwwxSUd38uttRtn9Yh0N2
         MXoJGxS2jx2AaIVG18IqYko4qfJzubHvlLFgNrS+gS5CP9mRMF9Wbmh5hsanCkV1Q3mv
         iQ6OFrAZ69Vj0dCls2gATS21gyw9k+my1XWiEuS495H7aDzqZFLxC0dEC1xpKJqNyP2M
         Lx4590orH+5yEHu8PYXezugihApFw0Hbk/1NDaeJQadnLzk6Ift6b58Ji2+D+E8PW7SA
         FFf6b4kTzbXPdBdIRl/WEj9aqsKYLss7vl+W0jJ4qSB2vjIJwcNQ46EAArhQEAnybwlF
         zdNw==
X-Forwarded-Encrypted: i=1; AL+hErEVALTlCLM+WrCqNmumKJI6pzZoZJH47zpXZS/rKK0FEhQWeGdswXJGF2BMpD7fSedWe3kaR0mCdNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb+AOVFsASPdPJ+mkZsduCnKkNGEKlMdS1aa6hIjdS4P8x1wUL
	adUMvplQDoEvZfnP761A0cODy1SoO5KExUp9xL6gSPK5MvgTK+Y2hluwqha7NxXWrDKl6SakWN/
	NvYA61KDgi8mpbe0UCIMCh4dItgEfnppGjW3aDqDxRoTIhU4AnBa8N3xkonrtSA==
X-Gm-Gg: AZFdTZf1CRBxiBVdJqe4N7/1/ZJ6781RPtfUt2EaJ18/HLFcRqpjEEOA+xYvpeYMsYu
	G+uhVMsVBp6JUYMTOefo521zWsuxei3/48OS2umfhP1dFvr/0sF3F9oL6BguCiTSIKsU3TV7Z3s
	gtrBlo7PViQE1j1EpPHNhDkPsWUT1wulxOn1t7Py3+zrrC/+94r5nqZUA1HG28byhBwnqXVueSE
	c1CK/uolIS6qsmbmzWIzyx0RCQjsQf32BJzwjiDxXI2oR7wme4Fge/N8cQtEOU2TgV9VLvXYD4W
	59JuCho8SRDSTJgk4so8IWK+QDXmoUsESfd9VJvtxEL/ZoJd/xUqUYqP/TqOAttkzYoMB+3aC1r
	jcChpyhM+HmVfVr+AUDCFfWnNPVJ4H/QXueO7i1UoYNuRBCsf5fkgae75i8G6eds5d+Hv6yA75A
	==
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65440415ad.61.1796907617659;
        Thu, 10 Dec 2026 05:00:17 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65439895ad.61.1796907616932;
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:45 +0530
Subject: [PATCH v2 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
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

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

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

