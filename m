Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798280711;
	b=25falbWIU8Wq7RCxHencqfAciRhaVzTUF7Ad8/9e4tXMlzCwseb8gy6R4JX/ubi7PGYz
	 TqItx8932pVNiFRgejUJIbjhFck8KGyVBnOORx9b6SA5IhD0H9Lr6j6Mssaxe7hZTm92x
	 uZHBkpPy+QMu1oswYIren1d1nUQixoAn1BxjbvfcHXLSkBFOu7dj3cTYaHnRQaDyJkApo
	 tf1O8zM9oHT4DGZ/6/TN5bj6EfdwemM1DIG4ojjR4PXUXtnoiMYXx1847SJTl2u7DOMyM
	 Kr3aSu8u0oXUPZjng5EQi2N+jniFVjzo1brOzQXi9foKb4msEtph13aQLOO4TJadPTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280711;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DMARC-Filter:Received:
	 DKIM-Filter:DKIM-Signature:MIME-Version:Date:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=W3HlC+HRA64QHwnTQp6r/ok1Irm009yCApQBM0RHRQU=;
	b=naj+JpF08OXQ0Zb9S0qj8wMIxZV6oOkxC1ybW6g4AFjs6+2fYgdSXnMyBASxAqTJMwfG
	 f6rwcTCMMR2fb9I2mdfdM0p6kubvB0mEOPNHfrAPmUF6HCfoRItg5THUO15UAqFQ6oHpY
	 wm8IGmXLI2mKYx6AfBtm12bk8lRgjE2OEiK3xhl3GWWTrfZ0FoctOo5uRxh8hz9gbuurK
	 u3xGBNKs3Y06HpmrKjaqqw+KXaNaOZAkoISZFBuiRR1l/xw/ZibWpjP6t0grTCo8PaSlU
	 qliyemUYHdADQGs8VC2m8n8pxQFQJEvDnlzw2qOqsnpBgt6FWrGs46BnMYXSyVQT7tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redadmin.org;
	spf=pass smtp.mailfrom=redadmin.org;
	dkim=pass header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=GATvymT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
Received: from www.redadmin.org (bc043154.ppp.asahi-net.or.jp [222.228.43.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7A0606A31A
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 10:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=redadmin.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redadmin.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=GATvymT9
Received: from localhost (localhost [127.0.0.1])
	by www.redadmin.org (Postfix) with ESMTP id 0B457109F2540;
	Sat, 26 Dec 2026 19:25:01 +0900 (JST)
X-Virus-Scanned: amavis at redadmin.org
Received: from www.redadmin.org ([127.0.0.1])
 by localhost (redadmin.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vz8_0MzcLpAD; Sat, 26 Dec 2026 19:24:57 +0900 (JST)
Authentication-Results: www.redadmin.org; arc=none smtp.remote-ip=192.168.11.50
DMARC-Filter: OpenDMARC Filter v1.4.2 www.redadmin.org 24A9A109F288E
ARC-Seal: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256; cv=none;
	t=1798280697;
	b=gCOwTPa0Bui6lAA43JkTVtuOsOxLZ3D4A3gEbSWxf4r7FGKNrldhbpSoMHa/Rop6PA40
	 QkrAZH67nLlqhwWXOHhttmcdFbWezpsVT8/eYAW5sKSrZ+MH/fH+nmh6tqBIrOgUkAIVf
	 HxH7zknL8XHyu5F32guqGavIXGyz3hOuzI=
ARC-Message-Signature: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280697;
	h=DKIM-Filter:DKIM-Signature:MIME-Version:Date:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=W3HlC+HRA64QHwnTQp6r/ok1Irm009yCApQBM0RHRQU=;
	b=dz6ZGqqFCv0ksZ05XpFz8FqwEBupgUcAuKJ4P8fbGH4TVy/71jP+/aoao7fkN/2NMGCz
	 flSz9Spz+4+fIFov4wFAvvuqCA4SpdpeZkkCU8eFvER6zsjEcAaSbIlPGTHTDBRTtnncw
	 tclJfplsvT9LkCCh8dUWZd3ZP51l1ZmgMA=
ARC-Authentication-Results: i=1; www.redadmin.org; 
	arc=none smtp.remote-ip=192.168.11.50
Received: from webmail.redadmin.org (redadmin.org [192.168.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-384) server-digest SHA384)
	(Client did not present a certificate)
	(Authenticated sender: weibu@redadmin.org)
	by www.redadmin.org (Postfix) with ESMTPSA id 24A9A109F288E;
	Sat, 26 Dec 2026 19:24:57 +0900 (JST)
DKIM-Filter: OpenDKIM Filter v2.11.0 www.redadmin.org 24A9A109F288E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redadmin.org;
	s=20231208space; t=1798280697;
	bh=W3HlC+HRA64QHwnTQp6r/ok1Irm009yCApQBM0RHRQU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=GATvymT92ZN7MjjtcwWvT3m/pw7obEfzPA6YPyGMOCcHnCblqvXwsKN2w1wlvCbN+
	 BYt50/WkIHMTV5fOXQeZTbMCACojc1mvbyNdQAvxpOqqWmOIaw1ZkGgO4rVo1UAKon
	 QmJ2OSCxl9hTnu3Tz0uWq8oz9ehi7zVKptPlxxfY=
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 19:24:57 +0900
From: weibu@redadmin.org
To: Akira Yokosawa <akiyks@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs/ja_JP: translate submitting-patches.rst (base
 tree)
In-Reply-To: <ac69a928-d551-4ed2-8e03-daedcd82b1f5@gmail.com>
References: <20261204122459.372971-1-weibu@redadmin.org>
 <20261207091933.321041-1-weibu@redadmin.org>
 <ac69a928-d551-4ed2-8e03-daedcd82b1f5@gmail.com>
Message-ID: <a61b7b01e883fbc735b825cce7f97050@redadmin.org>
X-Sender: weibu@redadmin.org
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit

Hi Jonathan,

Just a gentle follow-up on this patch, which received a Reviewed-by from 
Akira on December 8.

I noticed that it was not included in the docs-7.5 pull request.

Could you let me know if any further changes are needed?

There is no rush, especially during the holiday season.

Thank you for your time.

Best regards,
Akiyoshi Kurita

2026-12-08 20:52 に Akira Yokosawa さんは書きました:
> Hi,
> 
> On Mon,  7 Dec 2026 18:19:33 +0900, Akiyoshi Kurita wrote:
>> Translate the sections on explicit In-Reply-To headers
>> and providing base tree information into Japanese.
>> 
>> Preserve the original command examples and reStructuredText markup.
>> 
>> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
>> ---
>> Changes in v2:
>> - Reword the base commit/branch explanation as suggested
>>   by Akira Yokosawa.
>> - Clarify the description of automated CI processes.
>> - Update git checkout examples to git switch, following
>>   upstream commit aec75188eb36.
>> 
> 
> Reviewed-by: Akira Yokosawa <akiyks@gmail.com>
> 
> Thanks!
> Akira
> 
>>  .../ja_JP/process/submitting-patches.rst      | 84 
>> +++++++++++++++++++
>>  1 file changed, 84 insertions(+)
>> 
> [...]
