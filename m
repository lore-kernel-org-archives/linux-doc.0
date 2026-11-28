Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909719;
	b=0JwkWEg8Roc+EK27sDXbiaJor5WKvDwpocUtgh/+xKJSZUNvzlf4i6Er6Siu+uTu9cAs
	 29u7jt/Xsye61ODzHt9a1Sf0I/tFB6pQiusATiHL+8DHOxvZITSG/xVeEkxCcTfYsK+ZL
	 dA+m5Rh1WHtUXZzaEbD75J4Pzn0hm6PX1QUapdaHN1Df1THJOJBQ0FvCrzIdrv9zEeSqp
	 XHIRLjH7RPpcMGRFksPri6zcso9FbirkZorFKMj8id5e0TAFUvcqIeJwFcPi/MoDdrdYp
	 K3muxbICIVzoEVO6RkMJzEZ7q6B6g1Haoia7MaJdBvdIag34qGhnYdLto0MjWHOhCDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909719;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1OwvkB31rmXEiOonGzAemtunluKbXJCAqa0g+tqqeGw=;
	b=2Ip+s6C38xi4XS+3VDyBJB7bKr3tbG65UQOU6r43TEnuF1TY+liTq79mcP/v/0dR6jwj
	 IJkyuBxKwd4r22pz+Bh2Ta6xds39DxHELn3HAXB9EoEuoEvI1aN/SK1pYCWpSewTDKRZf
	 +N72R/8a6dGKHNHC2DRg+C3wNp8uLDacOPP2zfJuanWv2SuwpDvSeSpQ0EWzPDDKt30+/
	 5PWm8yr4Zs1bzdbhgQTTc9S6vxEZFn60ax415sgsWbOFj3JFf2cfgdx+W0+SNfLO733W9
	 Y3uDSnoZFbvGjY40Qpygg7782t52iDmWcv/mZ1oHPICISvsGAcVZVJXQbVM9p+uMuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlaVxWA+;
	arc=none smtp.remote-ip=91.218.175.87
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38A8606A31C
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 23:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D38A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlaVxWA+
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IsABO9cB7CDmakkbD603MbYEGYzPHHPVfoGJ0vnuc4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909716; v=1; x=1796514516;
 b=MlaVxWA+SAIbsCkLG6jKcAWcCTrsABNFGYfaFfNR9Y/bMtGJ21o2wSL2c94iwwId4lwXU2O7
 KD19TKPr0VTCxr5B9dtruS8ngazmlTR18SzGtP3Lz5LCPz32v/wjAoiEoRrNemk8CN5+fV1co0b
 vgyMzal4jhR9w0nkUlMI1KVc=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 13bd1fac657e62f4;
	Sat, 28 Nov 2026 23:48:36 +0000
X-Mizu-Trace-ID: 13bd1fac657e62f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <294cde31-ffc6-4845-8746-5f5418d8b696@linux.dev>
Date: Sun, 29 Nov 2026 07:48:29 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/27] Docs/admin-guide/mm/damon/usage: update for
 user_report report support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-27-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-27-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON usage document for the newly added user_report type data
> attribute report support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
