Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929671;
	b=v4i06KV1PjQYxxBFt3OjsNzNt0eMDGn7wg4+8ELxTBimgjvnX2951WcdLCPw9wHsnTZx
	 o7MAOeWlJwKl7GsQZoDB7pJUMwjDDn1ZYBvgawNToZpeD2P1KbdiyKS1VuDLsIO8CzDzL
	 nAgFgLSx3E85ltO29T46RFLUKO4TR/ZxmYf+grA/+qEy/q05AZgLn/j0ffc+RIQO+2X+f
	 Vor9l9knDgVP4zyb6fB5FnWwiyGRRvpuNl0wS9BErNxGwCjZ0W/VDTMGGyl6W+wElTqyD
	 VE0hzbSBv4cBeEf325fmdbiz73ERqPht638/ULFCjSWhXfIMt35RhRk+rVsLL4ekD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
	b=1QLG4nkkUM5pJV6xqnIdt0Qy01+8UI9ENuQpJnrf5MiAFzASleWP8qhc2FRfDQjIqYBt
	 gjlZemkX8qVJPF7ZkWT6+6eldfyux7Mm5xzug8jCySVWCTMQxM0gW311Nf6JW8IxjHvAx
	 O3cKMIOVPJIuuNdS0pQEfhNpZKykIIe3VW6mxge8iUW9TrgRXvBV9TZyvVOnnN92ooQ+/
	 qMUskUlgOOMKpsPf+iT2ozRSC90uHXmBim0Q36vPrKmcF1ysoTvu6XfxLI+wh+hc2QNef
	 QhIlkYfaD9UYg6EdF2gmUn0RZHD1/XBKCVrLlaQ56+H4lhtBa8Q0JPXDtyRJX4AA00A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40213606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40213606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db763cec7so9386353d50.1
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 21:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929670; x=1796534470; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=sKSEpmuoSFsWKDtGmE/XcZCkv5yxPVs2BlVr8sYHY6CQHB4NQTId9Fnza0zbwAom5z
         8exhETtUsY8rzRvxANJIDaNVs/qVQEv/s9WbFjveIWWXh/qfacGlImoKCcS+q9jahZnv
         4Z/gTB+VZvmeCzlGl0d5dYS6PL5r7MvYn+zaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929670; x=1796534470;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=gb4uWmp4Fvw28HKZBmfEx2rJ+Xymn/yS8KY798812Ej83J5MnZzgsN3yn/dAIocgXJ
         FMH9R0PD0VAmgS+SLAONnrfmYdPw0hfFI6nVD6szyIJZb2ehiV+YJ63wyENHefjVF6wP
         a4XZSaF1VFrwv3yrmsQxL/m0HGWyNCHW7RoG8tg6Km0dBllsOsmr+DyQRaQFct/xQboL
         MW+8AtNx0QYxuV4t9Wm5rjqH+rmc3NYEoWEaLt/RlgJFmoDaM+AmhlI3dItNX753BF9N
         /Jev+/draws3Lyk4Mkgu+lE23iNj69m/qHTcOMl5O+OCZZPymfbCpoY2XNa5cpAEWedG
         TInA==
X-Forwarded-Encrypted: i=1; AL+hErFyy9LSUiGIb+Zk0UybzX3f5VA+LC0ONUZnKPHOfJWqFsa+DrlXLO87kIr/0p8JG4S5QHNz1rWM+gA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iBltr7PGdKy3ozRF3mkAHg+62KX7mVogaHzRDa3qKvjcD/5F+
	73sScwlcbVBoneFgeoPKugWcbIQDiYnsCfesQ8N/iEFCw4xQhaOA4QOlbRl5SFzfgaI=
X-Gm-Gg: AZFdTZeBv8P0eTOxE+FLzREPHcnRI+l0bO8YPFKWFg4D5MBACSV6WQ9q6jSW5pSPC5k
	q8YIX9TtUDVBIxiM8CXqyMExOdtjpsqDOhklBQrCN77uvn2IXiA//jXIwaViNiGUu664WArRmu6
	VXmf1U/8bfxal7tcWgOxwdRDGW1CmDGflsQf62LPJ+zUrgObvJr4KpmCmg2M/0kZw64JZbvEwPC
	Z8W/GG6PAYU8siCEp1iMZFkbkfHXv8qwk34tMfwP6338PzCP8+JD6cJ1nKt2CenDFQBND7qiJMj
	xIAYCPtOdpgfylPHgl8ccBNV/2EpfJf89k2HSgbWgNeNhYvD3oVD8ifnxPW4MgSPaDjFI5VCs52
	rDoLzGbU6bQhzM+mFqku/QTrihXfIDld8wcEv2FcSKZPVLyIclgwUbgUs+egIfxcpXkIqCIeOOl
	Ht7ItncBnohnYnOX7o07r9PBQQ92vK05uZUlyl9rZhcXIGPiQ3+4lmlm4KJ/q+UNzkBxlcqJdh8
	f4TxNPZL1s71CugEYshHsJ+JPgAwNFY+0+j8zvsjvsP62+90uMiqB0/XHsqBZ7pzxKK2ez7zbK8
	oDfa6T+92vlFm5BsQUZ40igOECOm3clLeBaRQINft2f8+XsXsJJjSWIxzANItW4NlFd9jVQIID8
	9rzfZKLq+DILyiEiggyA+l1nWRf6TLob4VU0kZcFKXEURzi/XrrzUD27jcJAieWSRXvT6BUFBi2
	7Cpa+bieLwdjkdF71svgM77qJxEabw41cNjXMN+hNizSgndqhA0K4kfcDF083euvX8m9gyfKp03
	snpK5MA63MA/uU1s+eQjrg=
X-Received: by 2002:a05:690e:4503:10b0:67d:a0e0:1c8 with SMTP id 956f58d0204a3-67df4425b61mr7314888d50.40.1795929670176;
        Sat, 28 Nov 2026 21:21:10 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13609703d50.18.2026.11.28.21.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:09 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
Message-ID: <awu2Qux1XD5TsFp_@chrisdown.name>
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

Hi Marco,

Marco Elver writes:
>One thing that users may want is an "all off" option, similar to
>mitigations=off, should they wish to get max performance back with a
>single option. So you could consider slab_hardening=off. But at that
>point it may be more consistent to drop slab_buckets= and
>kmalloc_partition= in favor of arguments to slab_hardening=, such as
>slab_hardening=nobuckets,partition. This would mirror mitigations=,
>and should cater to the usecase of slab_hardening=off to get max
>performance with a single option.

That makes sense. In that case, in v4, I will have slab_buckets= and
kmalloc_partition= go away, and slab_hardening= will take "on", "off", and
[no]buckets and [no]partition as a comma separated list.

>But I would not add options such as 'light', 'full'.

Agreed.

Thanks!

Chris
