Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215600;
	b=gohVFzbogEewbcasJgScX2gpM5RlBusrTkc7a6GMIoO55D063zedgnICu2baAuLRH5IW
	 6C6DfjrmsCrRmZlzcCZlAW7yyc32FSOXcojiQ+sI+fBYb3+bXrI6Ev4qdInjhARorUBrW
	 Cdmrl9j18Sj0x3Eae5/PoRbWOGlKawLIheJbNu4/dC77BlcXaKF668jw6QwsQeiXWFmXj
	 1b77vn5zvy0ali8Y/4kuufWdFy2OGvvlwLRwLi5+4jZx4Crtx36Y5U8VsltJYrmcr14zH
	 XJ3FsIfFh6g3XzFqQFGuPuejMe1CE6yitWmxKJ5dcsfGxq7vD60H0V5eEODy9QrLqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215600;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KH4c5NYF69AVCtW6Gjx9orpKDUcs19Hr7dgh4PGajvA=;
	b=Dl6UqAX7KC+7LLolH0pKAfVL8iCqoT4H0XqAQFzCVr7gTysUqTTlt09i4vckQjw+mzmw
	 XIdoLGr1DDyyEwXGWEENg0p5hDnhqJHvWrEgycQqZpI73xnNolqyf6z8Y9OkvUM0uFB9t
	 6g3NkokyXrce5iVhYQ8kr0sOgBuVYeF79zBFxQ7i5vpk07D0b4Yg+CtbcsSMFO/8xqSbq
	 cYuEzY0trSVVRMpdnPoBF6OcqkkuKJcRaJqzqWLQzIcJXomuZSiID7Kl7OjivQiTQiOeN
	 cnKs7CaC+0mB9bwoFBc6uZctrKnBrSPTw22FKLbU15OPDUfdkHtF2drUE6fTUQDg4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=uiuoAdPW;
	arc=none smtp.remote-ip=95.215.58.181
Received: from out-181.mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2FD606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 16:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=uiuoAdPW
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gOckgP4xMqROr9IVsAkqQSa/8deQH8VOeDVJMRPSswM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798215597; v=1; x=1798820397;
 b=uiuoAdPWJuf6X5dyYOWoTA3bDvO5KhmlJelnkcQcYX1BlynVZI4h2VkcKXlNKyOMIRMG5kz2
 reVFhuZdyHujWi3CEF4DK0AFpHUmNamgTg0A01hk1gAZ/CpyCLZZ9N7Ll97BaI9jKGoEWvsZbRx
 zo4AnbqO/yke7afYwmKYCZmSwZAs7u6U8dmxFwAZ9w0GC+9cYJ80m6N2HB84D7gWNYs2LdgYYGN
 ig7TJpmWDTzCC1dcVc9kCIsXSMADRR/6RcFiNkHHXsHyED57F8P4ZWB5NDwPOiTA5vsU+rqpRd0
 +cTSrSekYCCSaPOSGYpjMWkLLIDTH6WtBpktOd898/Gag==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 218db86d5d43d256;
	Fri, 25 Dec 2026 16:19:57 +0000
X-Mizu-Trace-ID: 218db86d5d43d256
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 00:19:54 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v7 2/4] docs/zh_CN: Add deprecated translation
Message-ID: <ay6XqlZJNt3vqsCC@wyuan.org>
References: <20261219053319.6-1-YikunWei@126.com>
 <20261225113426.6-1-YikunWei@126.com>
 <20261225113426.6-3-YikunWei@126.com>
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
In-Reply-To: <20261225113426.6-3-YikunWei@126.com>

On Fri, Dec 25, 2026 at 07:34:24PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate Documentation/process/deprecated.rst into Chinese.
> 
> Update translations/zh_CN/process/index.rst to reference the new
> translation and drop the item from the TODOLIST.
> 
> Update the translation through commit 079a028d6327 ("string: Remove strncpy() from the kernel")
> Signed-off-by: Yikun Wei <YikunWei@126.com>

There should be a blank line between "Update ..." and "Signed-off-by".
And don't forget to properly wrap the line "Update ...", I think our
script can handle it.

Thanks.

> ---
>  .../translations/zh_CN/process/deprecated.rst | 355 ++++++++++++++++++
>  .../translations/zh_CN/process/index.rst      |   6 +-
>  2 files changed, 360 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst
