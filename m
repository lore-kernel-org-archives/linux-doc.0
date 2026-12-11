Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971062;
	b=YZ7w4hnDmZDWLMCESrUW7gC7E+/kfUO/48ZVBdjyE0a9TZcya9lxM+h1so6t+fSX7Nv4
	 Djq2QnHg2lE/wmWnZJtRYz7YJX/RSyRZZgdO+kG3AzrWqrsNtWPzGs7GbUxr16d+jV0Kb
	 hl5LvF1RqjCTAXJpGnY6bjhd8fk07f/7SHGnWDmC/85CDb6EfLz3vkb9SLyMzhBza0Kr8
	 OXtPB5Ym5cILPx1B+0OwWiHpnVCIqQU+dxTSN5NJQrVwERwy5FKSy9MnpivaNAEzQQSps
	 2vUD3O8mkADSpt8KOqs/ttFUN25O1cQwat5xOyP+uC/8FuKsq9+pX4NhwjnAo43WC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
	b=jkFK7X64yButGXhHHW6ogpTYsQVj1gLP525jusJ/DsfonGUBVQE/XDDgKv8EaUKB9XSg
	 tNtiX/d4XsMyJoF9eeLNQyqpGiIAIwG92h7TYAOPYXKQV4cFPt8M1PlOvr802qpdC723y
	 YcZ68dqIkbMNmk0ffuaiXru6RGop2PghzNoI6wxC+vySXEr7dcEO+9qaYrbq3CRgaz9Z2
	 0yR0HoGPDJaC3nDhn7dDOBfnCo8yeoUohcOs+G13cmnX4dnEGqjxjzuWT8PATvp3pYEmX
	 BCE/GrTJcO/ZDcydahT4L5llZtSmZaMHZZ0Xr+igcGWyP3C53KaCSGxFMjfQXntAMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T57xIIjg;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCC5606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T57xIIjg
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db763cec7so516787d50.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 22:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971061; x=1797575861; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=T57xIIjg+AWxpKpIrp6SVgZHzdxcHoJVs0ZOv4X0r5Qk+Q3JPYsEjiNLThHFVFmP+y
         GUJLAOyOx+L8+wYSQaKTQY17IXQjovOvRBEexvzEqQRujsaDlTbHbbCSpXs3NxDTQaG0
         qmdUvwxSGGRJyNKVwAUIsn8oyiOaSDsK7UVBg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971061; x=1797575861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=FPfML3RqF1H61Ry/J49OtZSybWkiwTY+da87a7DuHxv+eEvFXEqVEtxfcnQEFRJ7W8
         vQCGZ8tqfdizgYN+PZ32gpxJxIiV0u+8nyhovQb0eYHmCVKGVz6pjXstHLLp6Nr1r5RL
         NzmFZ3rht8u5698jOQ/Yxln5jk4Z52hOe3OWIz2VQoTuSNIj+gguYkXWNhnj1e9gvylc
         4EHj6i6tV/Tw3ow6PN11s/XoHk0NqWh6653VRZ+DP1UpQq5zER/u/oVqTvaas22JWdnS
         PO1wCd2W8KYNsqhBIs/GlnR0rK2wLGh6tpCzZ1EQWVf8z2WjIf+cSM+Q/r0K3RCO3npJ
         AVMw==
X-Forwarded-Encrypted: i=1; AL+hErETmXGrZQwFqPQFvhL8DRl4Ixkm3vWbzf+qji0o0hk7c9Xo9wf84nYYYmyx+ZseyqOIbWpSsfmtHcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d5O3Rspq3+V04MU92lGlfOYYAfhzCxlsrpPIB9JtCpx0B8BBa
	l/5hmwxxiHQC8Wc9kIs6liv6r3QGZ3rB3VmXQe2/KVbCfzmVYNGUvFJOVnDV2+MICvc=
X-Gm-Gg: AZFdTZfgxgQdUkAEw/gxxhrxEpJaj7QKvUGIJ2MRMA+8mL9TTteokYZoIlaAiNwkTDW
	+2g7iDFeFAsdb756fKcWWq+JwoJR+/iJvVzNFoJh8N4g1pZCMzNuMfKBAZM85xc02B3qeq1sIV7
	Vw26i7oLCmFvxTNfHUa2/aU2Oq/lBzUeaP6RLJSdtotFJud/FfPaGzL+1PbqaFjOshcEgYoPT5u
	CJ72MiSh1InJ34MkAL2SR98IbgZIG+nyvoK3K7MJpPqYTlX+HIsLVhLfpQzckcOuCMN4YcM77YA
	mHBstsKSNF4FHgGVIkuiydXO+c2rHx1eVRsewtsaof1KgOuevnDF+PqIZ03and5t7+NjQLXKCeu
	WZXeeQVe+WuLS+oEu2EpQoBROdTC4gQksV+BlD+ucZdNTf7+wUZXdNQfT5LdanBHkRVi26kSfS0
	gRZlUoH9ip2iEYEU8hvZVGAjv/9wsf241n7C9UeUvCUsjxz7sNHUUIBcPdTP2C1W5PItID4Tzqy
	p5xe3QN+0AJTdHyVFHtEqf+NXsCVijsCx+C9wjhkv9kQMZGNNGMfXLddLIA09Qrdys9DdU9i6aF
	QEbjN9oy5QjlscoMTawt2VbotlEQ0+R7Tr0aPsOx6p6+88q2bVx2WOZhnEbvFIBeO+WkJPJs+0s
	yVsWQ9m+in0ExHq4dGhgEUg1+p4SyRBbYLV62P1MJN+GGfwR6PzEudN5EVZ36FaeDdL5Nnoj6QG
	kcc4plFeAsd6gpA6ksU5eMLha9l2WMfDyNZRkkIOBQFM3B5XyM70cSVSnncNV2LWQAt6SPnQYUJ
	Xbcxi/MpTGNoOGUiPo=
X-Received: by 2002:a05:690e:47ca:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68050124cd3mr598980d50.112.1796971061573;
        Thu, 10 Dec 2026 22:37:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf3108sm6576397b3.35.2026.12.10.22.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:37:40 -0800 (PST)
Date: Fri, 11 Dec 2026 01:37:37 -0500
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Message-ID: <axuaMdk9dC_cDqoK@chrisdown.name>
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

Thanks, this makes the cost of enabling KHO much clearer.

Reviewed-by: Chris Down <chris@chrisdown.name>
