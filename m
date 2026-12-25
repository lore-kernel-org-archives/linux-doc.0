Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198514;
	b=Xxx+94/5TIZh44qmlbz08Ki3nTUS3OmBxyXwk9sWmrb2anGlhtK2uS+b192KlPqOVn0/
	 /odTE0usuLlByqSaQ0VfyUSPXS13Ykbw96VU2L7HeN5zqNQ3M0t0oIA5KkqOmrN4K9wC4
	 dJVc1t0iqNP0bkuw1naWJjBjjDn9nTwEtF86T7VmP9y3IuYSRx9A1bBJJKxL7eUUmYeeS
	 Iw5KMf5d89Ul8dovX9K8ptDsziGHEJMN5z/TrvH2pjlg0X8NgmCA9bab7l0WVLEO03M2M
	 Idg+AHz6LvThcJE3JzQYy7Mtbl5EthRuaEGxLGH2tMacZVMwkAyHuJeiqOqA3hVRxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198514;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=DwiyusWoTaFg9zigVdkYlj2E3lb7m7cCfO/r06CE1c0=;
	b=i/QpNgH0L2VVtlQIsmLTt3pStHgeihW88d5+77tonuNFXJN78kNuwbBuPMGf371ISzk1
	 SAFta2ghNiZRVG6nLztEwZe/yKPPi3G1a9ii5UAIqh4JGpz48pHi6QiolUVV1cDXnLN96
	 MgIWHLAyqzcONvzuW6yiDMV1APJbUtInyZwsY5qG02nU4ZRI9Jpg8dA2LvflxoiSWoSNe
	 Q7pN+lY8dILcLDtFRCQmL78ssrhSPDjniW6VW3sYm13MaTKKm7hsiya2iT9QZ7gOU6oBx
	 6Wov/fcZYr8OvRCFBxOogrCxMRrzVHkFhEUwdCTKTm6Y9DSaJOvdbjGR8jKVVU33ULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bqXylh3K;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6273D606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6273D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bqXylh3K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=DwiyusWoTaFg9zigVdkYlj2E3lb7m7cCfO/r06CE1c0=;
	b=bqXylh3K0E2gR98SgGKFnEpTmHJ6xJY/GS6F+0qTpId59Zm6/CuMn961u2ds5m
	qLk3H53f4LoQgyb4OJ/ZVSYu3wpovaHAVYwyDkQpdwDkp7BPmWdvHvECy92nbh/X
	r7AqhTKKlIRbsRZm2B3gAihLZovc5QGizsvCPPh2y4zDE=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnp2PTVC5rQDjJFQ--.15200S2;
	Fri, 25 Dec 2026 19:34:44 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Weijie Yuan <wy@wyuan.org>
Cc: Yikun Wei <YikunWei@126.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 1/4] docs/zh_CN: Add contribution maturity model translation
Date: Fri, 25 Dec 2026 19:34:43 +0800
Message-ID: <20261225113443.19-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayiy3b3K30XZov9B@wyuan.org>
References: <20261219053319.6-2-YikunWei@126.com> <ayiy3b3K30XZov9B@wyuan.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnp2PTVC5rQDjJFQ--.15200S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRpHq7DUUUU
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlBSwsmsuVNRZFAAA3K

From: Yikun Wei <YikunWei@126.com>

Hi Weijie,

Good catch: "conclusions" should be "结论", not "共识". Fixed in v7.

I did not carry the v6 Reviewed-by onto the changed 1/4 patch; please
re-confirm when you have a look at v7.

Thanks,
Yikun Wei

