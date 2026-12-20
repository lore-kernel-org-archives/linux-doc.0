Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802882;
	b=wshqNlcM/8gPGqFynxYVZn7OI4fTzzbmJCgXVGBh31t8EtTcR35N35aV2/f2XmUswr1y
	 Mpu9SFDDoxzYQSjL0qUhNSpQKn/1B0eMQOWZEz3OewIN4sHo8tZ5dOhcxrP4rNUe9GMCk
	 rRQuDvrfmX0zseTzrRCs9DGU72BHELwew8sQl1xU0228XSKJnxFIDIxPO4BtwQTrF7/zI
	 x8FklvGTGX5Q9DNQtllVPIrjfVOPq68tH0Qrawi5OWyv8UoDSouCg4t8oXfsklFLNST/H
	 e/AhiVC04a4CcMQZH0oQdVExzKQB01lTEAYaWfUrHhNIKD8/e53aIC36wM1st0h6UKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
	b=2JGPle0DsFoalGm3N0obUPX/GKQEMJu1zZoJGZ15k38K6l4z3FLwgM/j1F3AkeH2O+fJ
	 xoY6YYkD8GtCWuuvWQn3FdABGlSO6SbkJFxzySjTAxuPJ4dtHLQu1Eu5Rx1/81l2vOf9+
	 jMJ6bPwU85OEMD+DG+FTTzVUHGkAPhhcPDZATlIHjCCGQ6Dxn/aNj1kiDrxHIz5NLA9qx
	 vLDD9qv8MHyIfjnv1SNcPAIwfpkQyZ3rkBRJFkDPpSyBsF2jtYGAwAs06CXkE1npXmIcJ
	 Fis17sMHVEvY2tHcOhbYg3EXJIG0JU4cnKTJXhGS1pfS+ve24sqVrEiLnSsVbgahGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78D9606A33F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78D9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1539640f8f.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802880; x=1798407680; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=seCsL8eidlTnPIo+/KKbzFvgSfZQhshhWhHNAUwhp98ID5LMlqX79VwNdVElPjEyQl
         AEce+Vk94/LGf4abvHZ1bvAEkWLU4VVB3e8HIs+9AZ0o1TlpkaGRYDx2se2phuJxJTxV
         sZKlIkxptsmv33vcf5t7CHMBN5P+HqyJMa78g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802880; x=1798407680;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=KGOp/xM3Seu1/K4/a4HRTvtl/9FQkD7j3iUYxqnjr6+dFbjv+6g5LBE3CR0A/yHk67
         NjcQeRrSb3FISF11/llW8+nZFSW3Yfu9TJc/eA3Wocs36RPJT9g69jTXPfUQeIBUcHR8
         b+rslupNEkCnb8vOoiZJb34XYp/pRvc/nlvx3+tYILZSvTy/8SmF5HrxGPtz3sINLcz/
         6bLGHbzZCkm7AZkFRDf+1iF98SQ2BlQvMontOGztHwLfEoQKUALL00UnIvHhY+IhieO/
         Jhm3Zlou3ucZiSBLunsaz1s+qlN8rjwxO7wUMA+xo+/FnHK7GL3JSAKOQhaRbNx+UeYd
         Xmmw==
X-Forwarded-Encrypted: i=1; AL+hErFVoT8wSBPovXnahLrgR1NQ2C7NTjjxXKJuyDCSJe28eo9MOrNOc2ak/z0sEzny4wLz5qkG1Mti2SM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtNyOtib1itfWIzmG9J+buV7AvylbtTbzExWgmR8whiMaQrWSn
	gZon+lyXdmZy3feL/LT+haPe3ppzkAoc/gCKhNpQ5rQCNbc18OZlrYXztDBSPZHWpsc=
X-Gm-Gg: AZFdTZff02WD+G4XemT0g2mMPu6+Unha3S+UVo0urFbr1X9Z4qHWeus8RK3kWyWWnUx
	LTVGWSCLCgvYCEqkugNQUfgsvpPtdV++N4zwGhzzJLDNl8xx3afYteujh/+Y2kNWu8RdF2+0K+O
	28ibUETyf/NhUddhDzJLZC13wh/0QsoE08JGBvIfOyXqTxUxV0cOKAlCdNayeFQ4guoRh3408ey
	6Jq1sd/PfywaFFK7Jm4kIF9CrwkOafj1238qMZm5+5Ouun9o75GtX4QyhisHz0vLI2W4hRi6swh
	iCWTAFBHqIbuyZ7Iq9OjLgaP4+g3ymZc36nzzFEjazN1jBIG4mwM0y7cEFd/1TI0d3ZNDj4G5rQ
	Fm7hnul9wJjF/y56bCpxTqr5DO0U1ueRnbafNotly8gHLCHsOIXmaa0QR5w1WvUGgad77rqpYlS
	PNm1g9kqxVEoRrJ8Uspt7BdeOo2gJVzZN9HYe5FM5JB63jT+7S/aSn7DWG8ItQY8UjweCV0TM+T
	6LOtcx2lOrKGBscqRIcM6ckiyLNGxCE3E3XohTmyrbP1iZDC+RdjcH1mzsU6sByYKhZw0VEtBWg
	KR8l3w4MYUNQbE8CE0si5iuKf81aatPCqQzDTRw8j7/vv08sJwSRu7VOiSw5fozhtgbi0YNyaFg
	o14SVXvHBtn29h7LSyBwJIg0bN8K60lbMB5y46trNRyUHqDYbCjSX/2QmrUjpGmAbvwJkvQ3YK5
	UThrihPx4prGmj4FTO/g+zL4QUg4oWykNTatIT/rXd1wvuNSSR+V4CJ8kBefNNNFDhfj+FR8yi7
	34UnIUB+mmnQkKOW2C3c/85k7lf3zocJuIRoNf8TJk=
X-Received: by 2002:a05:6000:1842:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4eef7293e85mr8905828f8f.46.1797802880201;
        Sun, 20 Dec 2026 13:41:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm4709020f8f.37.2026.12.20.13.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:18 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

