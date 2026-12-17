Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478198;
	b=TiQoUVUG/mddgpLFpRXirKsAhQK3qzsQNCIOdEZCbJF5pMjjIOzZUIE7r7PSnHlD/YyL
	 rqELy5gjBVdLn/q03bm81MXqc+k0hGWy061H4lKz8fPSl8aiDlSKaLh/RKJAitNIkH6Br
	 RD/sYIFVPs0li03VTCLRE+7iRW7n3HxUf0CxDIXmbtmqvH4rEH7284K70vaIcsYWmj4vu
	 8oLo6TVoeNraD4+IYj+gnhj2QXjjEvJbZtwsMbH3qP0KUyoAey5vaErwTDY2y6wH9Hfzu
	 RrfZUt/ez4BCG5fc/+oCyrvmWCNOJPnxNEe3ySNIdQy7AoL6TpNUsopaBlBf44MYHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478198;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0+I2hSeqBQOTl5E1oAjMtQorCVy1JiJJPs4vcGWRRsk=;
	b=ING+n+QnwZ4Hx1O87stK1fWnBSnnr9qZi1uemcBl3J2L0ip3ytPojjDyoal6N5rN18ud
	 VEoHeMdJ8Pkro6gLTe2zQmBnlYeXCiXN8wrkZ6+VZLV9udiMxRa+S6MM+uJRhQsao9PbV
	 +4kp/gJzXnS6N71lT1dxPvWvoZ37Jkp7pEuC/gKlSo79uH8v1HQpsmVJmEcFa2PaAmn5Y
	 V0bWN8VmSpTmeXuvsptOQTriIBquaN2HL0OJQcOlrkapRMIkqeyompsOMqa8YzWZ84odN
	 AIYt9duYI9aWgMfhejFP6JBUpEIq8wmvKYOr8m1Odo/L1ucx4K7gvvMVTg8dmRik3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Tl6nQbxZ;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B97606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 03:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Tl6nQbxZ
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TzGeyV1L/Nj0VqXyB5QN5CSbkA1eUUHhTpNDfUYTn0k=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797478195; v=1; x=1798082995;
 b=Tl6nQbxZepc55m7057cJRRgBM/hoSGEXe75fqVJPiLuxYcBR3Qkuh/94vhOLHBD6yJbR2gUH
 PovD3tRHZUiENW8d9sTsCKl3YgrmwxJeeX/918NLmTI5OzVuR84ID8D0JyqezN/k9QQAaQoYBV8
 5feQV+GNswY7snpeHm/vW9ppqJltM06V9hx3hEIQT9+JLmaCZIfu3IkgNwAjjTMmrR1h5hzXAsr
 fI6ALEeyNRPvJCSdKc7hGiufadxNtgZU1+8lGOkKLPODQcI0nslXdtKPvkEavwwxPgVYQ+EGJKz
 RHq+gNTQEE3cq1ztXgoiAYAd01nJdXmY1nxENbw4KP5+Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eaaf05f902b47df6;
	Thu, 17 Dec 2026 03:29:55 +0000
X-Mizu-Trace-ID: eaaf05f902b47df6
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 11:29:47 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chao Liu <chao.liu@processmission.com>
Cc: Ronghan Yu <dDostalker@foxmail.com>, alexs@kernel.org,
	si.yanteng@linux.dev, dzm91@hust.edu.cn, corbet@lwn.net,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] docs/zh_CN: translate admin-guide/perf-security.rst
Message-ID: <ayNXK8uSBeNvIb0_@wyuan.org>
References: <tencent_332270864CCE67F063AF8027EEF5EAFE2D09@qq.com>
 <20261217025917.96759-1-chao.liu@processmission.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217025917.96759-1-chao.liu@processmission.com>

On Thu, Dec 17, 2026 at 10:59:11AM +0800, Chao Liu wrote:
> > --- /dev/null
> > +++ b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> > @@ -0,0 +1,299 @@
> > +.. SPDX-License-Identifier: GPL-2.0
> > +.. include:: ../disclaimer-zh_CN.rst
> > +
> > +:Original: Documentation/admin-guide/perf-security.rst
> > +
> Miss '翻译' filed, please add it.
> 
>    :翻译:
> 
>        Ronghan Yu <dDostalker@foxmail.com>

Hi,

This requirement has been removed, see commit 644fa4ac4115 (docs/zh_CN:
remove Translator field in header template, 2026-11-30), but hasn't been
upstreamed yet :).

https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67

Thanks.
