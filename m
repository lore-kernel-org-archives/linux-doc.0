Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131005;
	b=fV6qMbLgfQK5yDFSZ0uNJ5WN+SIZ1Hr4DaBvLBGStCn02P+UGSUHgf+B/ug1a3YK+DWo
	 ab7DAZL26JeBo+GkHHpNJUmahLm4KOM/SfxN1aiC+a037E/yGSFa9CRvCaXful8OYEorm
	 dEyBHgkgtGjzxCwpF0i9LEDD9Uk/y33pNWNWgKYMJ7cOzRFEe7ZCNzRPAL2vQeVYkGf6h
	 GDrRGShoIFqopdOj9lE20St67hUNZ8jiHkdpwZgof3zghKpjhJL4KUC/G0v+Ohspmc0Y4
	 e4ppWV31wEbBRqzWgl/C2qs4T/MdqgD2wietLxzmkMOmtQjvnuKVyQjfZ3Pt2EVYAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
	b=0HSHQomvks5yPUKdTLBVrFVLbNXIvY4tV0NQYWGaBmjfNsVN0A7Vk1sl0E/bvV+NJbwf
	 wD1M+tzO8lmj8SYmFWKQ3NKjAFEp1ds2tYh0RObv9PnGpuDzli+olPZl316oI20rvphWc
	 TyFNDYqs35BQQ0itjVRlXNCRqrtkxzHb7Vu6gNx4ao4dQeyTUKhr6019xCSfEhqSbAoLz
	 mvZlNOZtyHyM9NddAKxFnRArqU/jgaI+Alu7Xz3VWNQZrzftfgvaW1wW16uG9lssoecaa
	 /kZu8CtjU4AoRQjpUiEEdwxRIgZxRiarlPxZ3P3NWFZbdx3NQ8Io1FxDhxxDsj97tFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="gBx/laSN";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94C0606A31F
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gBx/laSN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so21886615e9.2
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798131003; x=1798735803; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=gBx/laSNGImS/l0JMLm2V1qWxuFHnS+42qChXXjNw0FmLNM3ULH3BnxAAZUZCg8LNW
         NGYzUm2d6mRvpluuNkp6y43TVaHQY8xyLmOAdEsGytWlHxKgN9wcD4RhtyJpbNX4rCw7
         ZqJ9gJSIK7d+GBQXN8RdgizCiVXtEUWE9fzfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131003; x=1798735803;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=d65TWzkArKVV//m3ist03j33kcZiwzpnRFLEajHeNHB8C80u+LTmqu6xb1iNENNMkG
         IFL5nMXK9jbghK8JNOkJ538Nlc1hGpHNtL/JtxgEVe8uimaeBNxW1Ru9aOTwCzMwU9YX
         pOyCiNTUxedAwaOP4TRGPPXOuA4eDx0Z3P8f19UPNwf+V5rtSAv1K/n1UdxF8FAPKhyE
         bkK1EwzFbApbPQYeHocf7dkwacSmpOd3Bdzq7MKVVKObsvlVhEz1eIEaoRriF+S3ErGd
         G5oeEy8+17PF7SsAtw0qUNb79I/0wi5JPbr4scOg0hEULu3ObOLGNblxSB5gdX4JgXeY
         Ff7g==
X-Forwarded-Encrypted: i=1; AL+hErG23hOt7hYx+bim718XVf/A0lMd80supYwa3MVbzZEDW4x6XD/DVhSLyZo1CAh8Ye9WKhBgyMb4J4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uETrIRfXBIDDP8xc+Kz07nbVsthPcROhfDbTFq1J2/RGh1gm0d9
	9+jf3ymNtzpY6Iuz0uObXIPu3q+RLaw8BtGZHWo4rUXNNEcn0zwMhpkCaoFvhRaXasU=
X-Gm-Gg: AZFdTZfNLPQ2JLyZGBQYA4mw2krY/NrBFVB3lp88OrLm/DGR8VwtnV8aLLft+XNFbV1
	oHHxSl6/P3P/hIZc145yqx3ddAy++3rvBgn9WR+IsHkYdXRdi4fX9qotPVqN4zFYkdkH9UsQKbe
	DImqgsLfrbty58d1CyFXmGtb2FOZq1Wv+dXhJiLXN3qcrUfiptz7yY/wwXbttjTKhKiJhlufCPf
	ue2wc/6RnpPTr5AlHoCC36Vp29f8e23ioz+QNQ2TCmvtuN1xKnEiyE10OlCrWlFXgucZIHZCDVS
	jeBlllizYiKOCNHgMwln7+G38fZwvs+1JFBBGhGPqkRT8bHQvua3zcNALVX2gzyZz/YUfoJYD/R
	19nc9qptnfjjbB0buW91wtHnhAABOraBJlLPwZtLT5yfI7kT71MVpSD1vNiclfznfMPhQkJMKll
	+ALO/EA9RXagEtM/cCIQd7IXeC94WeASllBN6FxGG1xe2H7+KE2Zb7hvWAzrcGlEhfZ+mfR5dqY
	fY1AtxpFSANvYj52nTyjLR1W+dX3OcAmLrCqPUmmwvWUQCE6ppnZCKyb6I/ejGaxf9RM1brcGCi
	D6w2Fhr5KU/9dDscC+Mk/Jd7KfEr+Yj9VU61R6a8YI1sLGcxoKy/Upnbu0Q94fwDDRu+qKNwMbS
	6xRlnj0jC7tPnAHw9ctr4kvtd3DDnhywnzAU6Z1m+C00CbSvnMstB36YW0KABaIR9rbLT0ERChn
	7cTj1ng0mnSrJkR13JGTJHrQxIySIUS0z2+N6iMVUjnoU2gRrew4GX5njhnO+ayvB0UeffPt+M+
	eh2hk8TVqlz
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr167994205e9.34.1798131002176;
        Thu, 24 Dec 2026 08:50:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm289294025e9.10.2026.12.24.08.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:50:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:49:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay1NNuagU6l4kpw3@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <ay0M5s-LZdaBjXSP@kernel.org>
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
In-Reply-To: <ay0M5s-LZdaBjXSP@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>Nit: in this patch the struct name reads a bit off :)
>And even after the next patch actually adds stats, it's still somewhat
>misleading because it mixes state and stats.

Fair point :-) I'll rename it to struct luo_incoming in v4, so the users
become luo_incoming.state, luo_incoming.files.failed and so on.

Happy holidays!

Chris
