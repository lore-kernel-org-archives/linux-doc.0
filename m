Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925337;
	b=OkpYOvTfRxqwyxMtjpz2+vdiv82ltMXUEYykya0sSbkbm2ltc3MPltIP/lEWGtWBR8JH
	 z+5qb4lcStcXxVOskFp3Cr/AphULqryx+d9jgHCl99trGbpn3XfJdjs6OCPX1zMGB63Qb
	 b2wCuLiCZD15RZXxhAa8+1im+2nJ99DvTTU2SsIzA8Ow5UxoodgaYSH9zIYeakSE7b+av
	 iwLhjwZbqlPLrW50gfwj4PopSacuUnIb5trJAzV2m/m9aCeVJiVx4hGCarNHbPBr0fBoF
	 ScuV5vGX9XtiCBr8pzBmFq4lcoRo3RHmPCwYoqfUdmz/RhxdkxLPzCRnJIu9Pbxk2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925337;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qOUU2cID/9kRtctRxN/sARRODFEbm1HYsmQXMyzRDq0=;
	b=lksn1+rn4wOSQynfG5mw/Zw4Lzpbc7oiTyyTehNHShxUwEimhgiyceRah+I4roFOUW/Z
	 EyUk4HBf6Pxv+k2wekM7nRkwKFHoDlFv/52aG7SvZ7lOnUk6HnGfVl06M1Qd9+aqeMbzI
	 CHKnPHFFJupDZJcv3in4kEXLAwW/f4EogcQIV+0w4bC+ONvXqX6m8ymRTIMSdBn5Em9bN
	 cpi87HJ0eoyEaSk3gV00eT8ly3NR7rcAkko0cUvkcfPgJaCKKn64DsfVQpPGizf96zPkq
	 EjTAGFcJtUyxXrhEdgsUR9YKiZNSJX0DISdi6lejKCUhyZpocsU8tlyEufQ96kJScUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FdUyjRDD;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB10606A334
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 07:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB10606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FdUyjRDD
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fg11HtELASlqSRA0YUK4u1akMRmHYpHmNL7XbMhGv1w=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797925334; v=1; x=1798530134;
 b=FdUyjRDD+vLn7FNGrV9B76ItDYmL0ZHhsE3OpDzd+NFb1iO9MOAPFrJRfVbnPh5S/m2Wi16K
 9SkDQJRZYta17uZ0wH8nDvxo4ihj9gPfOaLxlfS7MQk8rUI084fyw86RKjR3+68nAsWqbSPxgqu
 kiXFT5LeLt99zYotM6Gm/Im9CBAOgk0tsTB1u/x78a4IkCiQEObeHxml2ydYOSzPCfAgqcMlxDC
 DLETXxuE7+c1u5+K2zblS0x6qIfITFMMmUSht2a/MqOXHZ8ynad9HXSuze1qzl4VMIOQj9onS4s
 9zlKOqHBOHHmn7yb9MlKhAnCDv8GsL6nVL0jRQ0L8NTTg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9a6dd863e0638234;
	Tue, 22 Dec 2026 07:42:14 +0000
X-Mizu-Trace-ID: 9a6dd863e0638234
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 15:42:11 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	chao.liu@processmission.com
Subject: Re: [PATCH v2 4/4] docs/zh_CN: translate trusted and encrypted keys
 documentation
Message-ID: <ayop013CeasKjI0Y@wyuan.org>
References: <ayk-nOo96DqwGRWn@wyuan.org>
 <tencent_979EDD73A493E1A6DCDF30A7704E9A553409@qq.com>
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
In-Reply-To: <tencent_979EDD73A493E1A6DCDF30A7704E9A553409@qq.com>

On Tue, Dec 22, 2026 at 10:00:13AM +0800, Yi Dongquan wrote:
>  .../zh_CN/security/keys/index.rst             |   8 +-
>  .../zh_CN/security/keys/trusted-encrypted.rst | 561 ++++++++++++++++++
>  2 files changed, 564 insertions(+), 5 deletions(-)
>  create mode 100644 Documentation/translations/zh_CN/security/keys/trusted-encrypted.rst

Sphinx complains:

Documentation/security/keys/trusted-encrypted:616:
./security/keys/trusted-keys/trusted_dcp.c:3: WARNING: Duplicate C
declaration, also defined at
translations/zh_CN/security/keys/trusted-encrypted:3.

