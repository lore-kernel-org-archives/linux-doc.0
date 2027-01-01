Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782968;
	b=XiuQBAJUUzBYJC4g5s0M/5G7cdd3ARVCQ84vSiYxzntCDieri08hYRlIfXmVovVIqrq7
	 gHtwLR5rPj/I8gVcEqTxsUaYrFH50cp19bFH0aEkBQ3+XJPqRiuWWqJ+XLdqpswxoIci1
	 zg5zFXorzzgBPQvAjlY++kcu0SrXLC3rPSV79Wc0d/IEn8hOKNLr+pxtO8/pB59XmWThq
	 FkLO70hRY5nFIMcXb8BTnj5zo4qHIaBrPMzjvtp7r/RVaPpKfKQs7tZiXzpsYl4QoAqqw
	 hHygS6SfeX+CY+yyyhY8xlZCV8e7RI9NVHVJG2T87CSNgktBGDuYbhTBjapXoXan2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=Txum4axn2jLbfXgegeXgARCIMlOxvsAnUv8P3z0vlJIfGe+7UYS5neFiemsMQu47299c
	 aYnccN2PC0fqp4P7lBranEXwzsE7AAtYiF7tYO4ESWgGZUjyR88nY/EC42b8e0EiBUf9o
	 XrY8Lkkumu2BCvW/+bwRtVsoK6XqEIrN0degKZ8cDkiJfpk1usNLGjA5nspW4tuRv/+TZ
	 g6HipWbKsykautmpGlc3qOlG9SkYOO+SI3ZFxxO20WeUDGOoJlFxNlBUd6oxruV/xCSeU
	 oE13cshVXBZzFvU5RuvvnKuKRbQBKvNkJ89hOdIVW41ogqWwVI0AtYPTHd9IT8YfUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC86606A68F
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 05:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC86606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so55014775e9.3
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=rAAnRY1k77/WIEIXny665+9J67HeyiJRzqQLLu3vCZHRAinISSXNX2/xS3kTSIiV9W
         yJkCSekWf/GPfNRtmafwBMP36mUeRM7GgRUDzn6IGDgkRurGP6qp2goqgcULO1V5eBax
         bRNvM0SyLlsX2PqkplcmLebnKC7kgAtgQu1Nk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=VWL2i3l9UaYrC32L7fqXT/3+7C21Qx/xDNxYU/GWPW/UgYRHaedaGh1/QTwSV83zJ9
         eRmsEMpOY59ob5me5aTaul+2W0sMVj7SDdQPQq1ralD8df1zuvLWBpIsY6RtOIsPpq7J
         uc7+fdJOYk39ikgEWMMXNqQKlp1qkVMLIAsRQc0qsWLS9Qfwz04LemtaNolvWzZkUh5/
         xj1zZHio5cAjR8vLyIdd1MvH2hTLNFbhwtN6mUclFJOjiWQtJYfg/DmDxnwvQ3g0A+Cv
         Lm5qD1lIkTu8GnmMge07lQgxkb/p/DEQxgWkobTX0tucIR3chCXwyHfptpx5jOXDcnhM
         NnGg==
X-Forwarded-Encrypted: i=1; AL+hErEUC6GNI7McwWhy09a0/iisANxBDHGZFq9u7XDDRi0GLcd4lVv2Us+bG31jEylTBa8R86HpjWl5yBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh6fAJyzuhUrtToUNfSNrRvhUyPEkiVjzagIt4cz8oY+seOFZj
	kWH0qNoTIMegXHzgLREOsGS6Jt8WoWwMfSzCzI6UBM9M2uZWh8Jdavj9oe1tyub9NpE=
X-Gm-Gg: AZFdTZehmkaxfXWQF86sPZOmK7uHL3qFgxYfj1kkuYMv+veKAmQpaoliHD8JFDcpuWx
	y76rNJEcwTz4buFQQYhlR+t/ZhpwgaLS98G1+fx4KXNrI3+gGjRr7iWGnhj/nQ3EipJVw+cxbjH
	RKSvFpaOFxz3rLexW7HDKEa65WQt3dgMMg+i/2EOV7NZWyia/1e8hasqhhGlIkw4Q8rNGK/2cZ4
	swtKtdH4kPLsx8+B0toGp7c2eUA9DZKki4iRvqYUuYhpJ0I9HZLVsNwFNf2YjRbejHxB88d7n79
	o2iihrJB6PcfjRq7My32GMGPzQocWjnKp68mmpaIBB2EXxqz8E1yBWBxFyueeO35+Gvd5BARtMG
	hTAdMSrsSP0RSwQ1krJbdtPCyXjMS9sZ+nUWZWu5Ohne7H8tsbRoCQ4XQc5Ya29Z9UMYSqcs2K1
	o4/pR3BGcxhgJ1PEPIlGvjdCGw+pCszjDJkp69pX1zjv3+ax6rGY33fz5hOc6nyO0GWVfkX2G+5
	AoQawe+esgM28lGgiN6VLnr4vp3aUHXXB5XTN1/wFsQoNrf9mAgBkffL0k4di3fMKrXnF5LJlYU
	T+9P7uYkAuIXniFEZ7nBtfh4KyS9uT7OYgod7kzhj2lL5cl/VT0hOiaZoSY+gewPer0Ljb7IKvB
	tKz1ajDqSkLt0PGeZymNakav6VbiODMR/phdENJcqCB4R9aT6yZHOuSGX7GhR9iBP8jw/4YqiK6
	oRexHaJLWUZAb2Df/f9tKYnws9+Y68LTXKrZqpIzguKGuPNOPIjLIhIHaSfzodtxZ0OJTdtEi+a
	6zBtVSvtFg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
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
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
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
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris
