Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090570;
	b=sBuOXYUJKTtHomYd9rHyJK0CtJDrVHAEQeKlIMjV9B8GCGAUSZXYYsnX9oQal0mXtR2+
	 eAK3vGdKNott2rFZGLzGCWX6bzx5CZUYFjlJJyiX60VZhL8tHbtVLuaQlqpMX2DHEObqW
	 ONYTjFQRBbedcgjaUj1b1CvAK3N0FmahTqVKSG0bKDpdmbq7LlnJP6pve0nXvfPnIci1v
	 mCdtNt2OiCpij8J/oUDZGgitvgFGIjtcVXCPe92CuJVzzohcY3Ad/WWZkHVqlq7DIBFrG
	 OK3cL2isYHE16yFCCaqv7HiTC1+ohGTQ/wJYp8BlxzsvfUhoCWITyBzoxlCo0SosJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090570;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QvoJpCUZ37tNeGOzrYwheSO/yQ561i4p5ueuCe9PVmg=;
	b=xJuFSWyh86pvDsf0V6gAYmWdTjIJmiuoJ8YI37XnHHc5Wp05ZWqLgo3XXFEMNP8fyuhT
	 AYVoE96d4iOaY6hcC+polTFMjyhQ966Z4Fme9Cd7K2TMH+KL1f1+o0zFOZKN62k2f+qT8
	 xNoDreHR//W2WnhKlS6FFXjoTPegi7Vc+stiSyupp/cHucLXOteNXS5A4+vixOH8alF6Q
	 FPbsVcHvnQxpLAxQ9xzeYR3G8z2gwVRPWkHuvzZEK0ZWkD0BF81xApFkZQ3Dot51mki48
	 LE7hzIk0uc9KQxb1UE8vsI8uwdCTcB4nvIWfDs0Daq0U/SkTWej+Pu/GVl5xqkLj2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mmb3yFiF;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5524606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5524606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mmb3yFiF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=za9TER7eZv2xs2dRTIZ8lQvgmMeS3JOES+aiWu7l8aA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797090567; v=1; x=1797695367;
 b=mmb3yFiFQJmmx1G+18bdKQ+xYQkVRT3CwhrFcSRt1sOeuXbMw+jHls1l/SmU1+6DEhh7Hmum
 DFFXTAsIts8sKxjwSNMKU+fq4cFWMdvY/itMWg/UViHsuOwVJhqRwr4J9eCIG2rtNYZhQBopXDZ
 6dgw6J79hEKMd68Z86EXghURTC4qYIarRaXUA8ShuhoCSVnl62BW/qLO17vOAZE97+NhcORJDBf
 4AfQPsM+530v9UCfC0HoReE1/aI6FOLAzDbXpUdCnoJWEfUSM2xmhgQmjsP3bLBUEUjWt5l/83W
 73ftVc08V50nHbAUEw8+8ZiYvmemfnuTXnkvSoQ9vupCA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ec2bb4b305ff649;
	Sat, 12 Dec 2026 15:49:27 +0000
X-Mizu-Trace-ID: 3ec2bb4b305ff649
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 23:49:20 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Shixiaoshi <shixiaoshi@shixiaoshi0417.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org
Subject: Re: [PATCH] docs/zh_CN: update parse-headers usage and example
Message-ID: <ax1tAMdVjB1TLT52@wyuan.org>
References: <20261205153211.12748-1-shixiaoshi@shixiaoshi0417.com>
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
In-Reply-To: <20261205153211.12748-1-shixiaoshi@shixiaoshi0417.com>


Hi,

On Sat, Dec 05, 2026 at 11:32:11PM +0800, Shixiaoshi wrote:
> The Chinese guide still points to a removed media Makefile and
> documents parse_headers.py and its obsolete --usage option.
> 
> Describe the kernel-include directive used by the documentation
> build and point to the CEC example. Update the script name and
> options to match tools/docs/parse-headers.py. Map the argument names to
> the existing Chinese terms and document the namespace rule.
> 
> Base these translation updates on the English guide at
> commit bb2e6adb4739 ("docs: parse-headers: Fix script name and
> stale Makefile reference").
> 
> ChatGPT identified the stale reference using refcheckdocs and drafted
> the translation and changelog against the upstream English guide.

You may want to tell your chatbot to read our specific guideline:

https://docs.kernel.org/translations/zh_CN/how-to.html

to see how we would like the changelog be like.

And appreciate the LLM disclosure, but please put them under '---'.

> Fixes: 8a298579cdfc ("scripts: sphinx-build-wrapper: get rid of uapi/media Makefile")

So you are updating our translations, right? If I'm not mistaken.
Then why we need a Fixes tag here, I wonder.

> Signed-off-by: Shixiaoshi <shixiaoshi@shixiaoshi0417.com>

I don't know whether your name will cause some issue.. Would you mind
change it for better identification?

Thanks.

> ---
>  .../zh_CN/doc-guide/parse-headers.rst         | 57 +++++++++----------
>  1 file changed, 28 insertions(+), 29 deletions(-)
