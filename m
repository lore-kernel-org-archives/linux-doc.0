Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561233;
	b=MaE2H5ABt1gp+VEo1F9E8EcH1FgInb35kru79UztI0KJ28qKnVUuyQN/h8eAwHB9k2wd
	 pv6th0UfExG6hkitZOnwuNpM/y7THYOts5UJY6IlBA6WInq7/ghBFWK3su6497EbIYaOn
	 qBh6FB5XJX7kZSfMMcQTxwTC/mL96dDuMkWJlv8UwpzcjXI8VI3F5DhIalo43Q47OlEHx
	 ksE+XQdTd5eJLp3htSvwatuLoFhOqhOnunwROzh+2x4dZgNem2zCAtFttdbvBNUYta5xL
	 briU2l5f9N1ceplVxnYZWlBm1pToo4drc4mhOoAJLi641mzrLuW5p1LqWuQNh1z874w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=E48ugr2VUd4LmZinG/uhRPgC8AG8EslSq0GLP4FLR1aSAO7yR6Arv0ePVJxINcdSxwcz
	 nvjew5d8z2omiHQUDax94nz+YHs9szUUPSHvW4yJE/F/C5pVZH85OiFnvmLHruy0L1y4V
	 0Yzdu91rOZqfahCF6ohGB8YTuU6Elw6aQZgoFNgqMsh4I1bWDVj5mYOWazEqJUx+mVkRu
	 frDqvvEHvBxMvdGKlBZZHo/40XxTIZ9iQLmpg7Kkbcmr8ovaxC71qw9zVVBVQS1boAFuv
	 C2++PvL7YeWsX80Tu2i/NfDDcCqy0U+DnaQofCd8eKHsHYjQ3yLQ/v1te2CuhJ0gH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34EA606A69B
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34EA606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efce145bdbso3814205f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=ayAYh1go1p7Tki30NWlFUgZwRjA/mL335aIHpYpXCX5Z2ScsGqnrDdzryzpJl5m93k
         5g88RTmM3cdMjxDMcvUieq2jcGk81fVpsl5srLxzmMdw/X3+ByQj63F2WOD/NrInAEmu
         HFknIOfZYamZ4kn6b8Vge+S2Yiy3F46qkH9P8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=YDUCUOEbq4jCm7NXURUOkstXMWk8fgZhLGGBmroktAtQnFAPpZ08Vm+1ma3ebN2hrQ
         ggqalE4rZ5wV2ivcwqNkC8i/7Mr2uKRleBo6tKOInrT3BKee+5uv5V+iWWMTXMiqZ8YK
         FZJ7fSlXD35Z33pX7RC+2/0Bc8xBQLYkjFiUoQPJByr6E2m+2VwuFfa6PaaIIB/f8R+f
         eA7Q9i0NJXoVUHYpwVXBNuEr4j5+pDRMawE5n8Aw0LtykAW2UXumkyzU+et0ppOBoVWK
         kwwvcyFV6Mv+FEzIgKZ+CuhcohXIVN32UMK5ArHVWgmzEVr7YchVvRVIt1wTTICOQI9U
         SE6A==
X-Forwarded-Encrypted: i=1; AL+hErFTyUnsRizxQycsR1IWz50VaFOkLwgOsgQ1k4/FTJhXoGJNik5d1oqhCftBDzNIEnYPyA1RfPB8HEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxLMLLr/aAN2gHb8b7tlzC9/G5bNLEPAgrSkTZlPY1RGifL/a1
	eS/twaZFFxCzqDgQpIr5DmGMZrRicrk25kv/Qi+S+xwAumT7s2qpZZnIwxr62kmQYfE=
X-Gm-Gg: AZFdTZfXiilL59akx6IG74odEoylfeKtL8kiDC5pKS/Pv71+eMlm+imtlt/7BV7dRmH
	40iC5Iiic2dDrHedqa2B5J/TVYUzrQuBNU0Gg/+bdiYxcSiupCCvj+5CCXaAVW8r3bOuY6AkMqi
	utZr9AR+p8Xm4gbECs4hWjtX2oNbM0W64cNr8NpIX3HjJ6FImUe5fZ0cNOYKVo6PUz9Pe+PIChB
	QrUvZbQNqECIEShbbjDwWv4fFEK1idwAITl8s8piNT3lKbNNAShkopLpdd/9ABVplPJMA41AKKl
	MH2jQ5fM9XVrl61QMv5nAf4iS+bjkNpIldQTi9rLCxgFQKV9sFdFqBoaM+g1rEdxQeYiNju/GvS
	PZwj9v5oruzHVZcUEQalZs/zkFSK1WFit9rOT0ixDdQpMvI6F/6FV3IcEqRc953SgZ0CjAvkdqK
	Qj07cbWBS5uA6d2cKspt+8/3mMLLDyJOGEr8vKo8Bv2aZhRWSMAQaF7TLl7APBsUuY1X+teo2bJ
	aF5EvqNg4ZnDrysGwYfDZ7LI6Kz3H8Doo9qv6DRTRPGxoILLE6QrNC3y+D0LF5GaUp2JGT9yCF4
	WWP0j0ANmGPV0ooB8KfrxwtSWzjxa1RlynWRmKOfP28ZRAIiRB8hDhQWH7dRuFq0bRNoesju7Nv
	4BO11yjFdYVSV1xv9eHl3klAggo4MMMzV8TM1RQNkM9RimdbUrGgFzpZIKnO5bqmH74LOodUK3h
	7SVPpuBA0QZRZ23D5HzGzd2zUR38aICcI0/7L4B31zU434lo+Wd1UXNVy2C8gugdmMwEKMG44aV
	/h1t6xInq3X3A==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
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
2.98.0

