Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785189;
	b=L29+AuF4omNlLwFkIIfxUPMXoVPzR26GVSrsTe7cebf1Esr2mOlBvYFgNrJMxBqi7byc
	 yONsCZaIPzZJeT8WsEYJ1y5GM7oLtQZlh5wMfp58ZtF+hGfB4268e4oyNWGGu1ViZl8X/
	 0hS8H17engp1coit9GRKDw1tHZrRRNllIOJir7Zc5uoED0CPDZTs9xKO41q87bJgFWOaE
	 NQK/PSIceNB3mc/Bf9AMN9fdM8CEtzB9EJtxNrldeJOy8eo0n0e3joX2k6d5eHDoybHSm
	 Pc54kEaeFFJ4mcJpAyAX6gU/Xye/UpUAzr5fIEsCOhdzsTg+j9InxlqZUoZU7qRkk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
	b=MuJdMjUC+8Mz8WYBTp1bhFwnPRGiBIqR7+u9SavQN1cvO3aDZD7Nxkghd8+JS00XQA//
	 LrR3AoppHadY06gC2jBzRuHtttXfe6V0aC8JdybIcOif6kponwPw2D2aGu5TLFq50i7TG
	 oK3rZ3PjvZbIyaYn2g2vKRDp4ZnJxXtFDAYC1eMYRRKODa4LPdVDAJknmrG4Y2tvG/zaU
	 MHozcpaZHZI2o+s6haqV0JgzYHLSDrMIrgZ7B6dNrPSy9VOdJmR1WZDqrI5yqzZ4NUPb+
	 zWbLpCQG7a/y52PXnb6YdJusf04BblVD5Aki3ieNgFNuXIsCHm9yvaFgnp+Z3Ata/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jtxgk3lP;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C131A606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 02:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C131A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jtxgk3lP
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da69e7c31so551749d50.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796785188; x=1797389988; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=Jtxgk3lPDDp8Aq5Kwkq9Tj06M1aOrDMa5yauKsVrv50a+lGKmuwHn7KSCkDBJu7Kga
         C9SogiA4Hfy4FideY7RwKF9CL5xyqzsVuGi2CTCo3ZJdpHkiai4hGyt45B8uGCEgeMvJ
         yIWKeKNAtMZztNPhWqn8P9Umchf9jBlSLYUFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785188; x=1797389988;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=IIlmWlazi1n6rbp7IJtHsM4TnCEded6P+NLesfEd6KCI2p2zhNZKOxWc7KDgUOzKdm
         uaakDNCUDNjKTCaP6BIqYulbmn9xVCgXH2p2h0KSGCaGv+ziuTTCkVIoJUXgS75xFKFP
         UVVx2wnDw6I11mr/FYVE1279htWD2xsWqT7r7WkYwZyDWpNtuGJbCJhGYwVdsBeddwMj
         OcmYnSiKqyiyF7gh2gjmMYGr8YiufYWlz6+Rc7W+fz5HvXh3xEfhet22V4HPbeBD5zNI
         7MUAnsvrg3Hd/wpK/kuLeifHQsm+bH2rwPgVP/PTJUDWMZBekdX3xTTm9tdsvnMwKPUO
         g+uA==
X-Forwarded-Encrypted: i=1; AL+hErG2hu2WJYpftzlBVyw+s9tERyhBX3rxXfnHK0XqE89NNEZ8DePGRYB6P4jEEM+V3gfU46dlfY4w2ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhKal06O/R1o+ruP4/1W0X4yuGEmdhheN58NLIJ5mZclbjMsUR
	qmRs60LSt00f/GvzdtYjncNjKis46grzXUGZT+FqX27nCmETzJhSyRWV4bqI7LaeiVA=
X-Gm-Gg: AZFdTZeGMsrdGvcy+vLtpcvF6lDHIh/0PL3DVp62gVLfCLxn6o2znaZvdjPEzq8XsHE
	9psTUv7DLMbsD/Ru52f1ZiOzEGh6VUhFqxNvw7LXwTkY18qeX0J6tNKY4rXzjNCulcjdt14ANii
	/r5Lr6GcfIj2PDE0N2QdjIT0cc0RQZT3/VycuHCfS5dQpBEzxpTYUPWHJjovF2YYLeREHw0fmbX
	EXhFbvHAdTo4+oiDdHuvHjb9aVtHlxHJcq7xhJx+/D97+e97LmKdUNOvXCU4svwHlqBhTe1W83T
	jLiXY2rpZZiGkSdKe4wuvsoTxa9o7TRoPoh4+l2iT7/M6gC0pkWrKJUZ/n1EmBDPqDSx6QpGw0h
	+0JueWrbjEzZpZQtBcOikCehwhfKneSraHEiXROTcqOxTewyyzX8M1gY6K9nNjINHbPwOgxZDPW
	rclpV8P8oPAdyKtzjSjniwGKdXyjfHxb4vcLakZVDMWK4wdZmkw2F/nif4BaADCPlqy1/xMrK6x
	ZaqnrRfOGwmPx7Jo2Api0JOdjjCmNONVjHiMva8XoquQ3MWdgHl5hAHq1UIAIHK4xH2BO936vRl
	f1raDOr7Clp2ZK/m9QPmUifaOuWfZPusmjiceSOgLOAFVxvyrvYzuuAJxm9fLDupvEpLWWMRU8a
	watsKnYHVzQZ1QvBdHJ6aoRse6CYXu6hb2iqijWv/BGXaWo+W87jumxhtZJ74ybTR6SQ4vRtdrr
	oEMBtaBBYs4PyNoKm6zZD+N+I3o7IT+pUuY82BO1QdHavfU7xkDWjnPYIOsXC/GCYn59TAbpzAT
	tnUr9gc/JrbRNKgaag=
X-Received: by 2002:a05:690e:1389:b0:67d:ae4c:1124 with SMTP id 956f58d0204a3-6802d929a2amr617983d50.7.1796785187665;
        Tue, 08 Dec 2026 18:59:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm745046d50.1.2026.12.08.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:59:46 -0800 (PST)
Date: Tue, 08 Dec 2026 21:59:44 -0500
Message-ID: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

early_memtest() writes its patterns over the free ranges in memblock.
After a KHO kexec that isn't safe, because the memory that the previous
kernel preserved is not reserved in memblock until kho_memory_init(),
and the architectures that support KHO call early_memtest() from
setup_arch(), long before that. So with memtest= on the command line,
the preserved memory is overwritten before KHO has read any of it.

For example, on a 4G x86-64 guest, preserving a memfd through LUO and
then kexecing with memtest=1 gives:

    KHO: found kexec handover data.
    early_memtest: # of tests: 1
      0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
      [...]
      0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
    KHO: failed to get preserved memory map
    WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
    BUG: kernel NULL pointer dereference, address: 0000000000000000
    RIP: 0010:kho_bootmem_overlap+0x27/0x60
    Kernel panic - not syncing: Attempted to kill the idle task!

One doesn't have to ask for a memory test across a live update to get
here, since kexec --reuse-cmdline carries memtest= over from the running
kernel.

To fix this, let's skip the test on a KHO boot.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  3 +++
 mm/memtest.c                                    | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..7159a96b81ed 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4054,6 +4054,9 @@ Kernel parameters
 			fills the memory with this pattern, validates
 			memory contents and reserves bad memory
 			regions that are detected.
+			Memtest is skipped after a KHO kexec, because
+			it would overwrite the memory that the previous
+			kernel preserved.
 
 	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
 			Valid arguments: on, off
diff --git a/mm/memtest.c b/mm/memtest.c
index 520d41534cfa..1bdee49451bb 100644
--- a/mm/memtest.c
+++ b/mm/memtest.c
@@ -2,6 +2,7 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/kexec_handover.h>
 #include <linux/memblock.h>
 #include <linux/seq_file.h>
 
@@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
 	if (!memtest_pattern)
 		return;
 
+	/*
+	 * Memory that the previous kernel preserved is not reserved in memblock
+	 * until kho_memory_init(), so it is still in the free ranges here.
+	 */
+	if (is_kho_boot()) {
+		pr_warn("early_memtest: skipped on a KHO boot\n");
+		return;
+	}
+
 	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
 	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
 		idx = i % ARRAY_SIZE(patterns);

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1

