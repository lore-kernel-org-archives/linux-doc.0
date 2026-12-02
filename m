Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226677;
	b=r4PbsoZPCq8PGhlZNykpDSyR1GYhlJkUekLGydD0NqIHz7sgTNggaQxrtM6cZ8zT+h9x
	 lUAzkAy4Bfsq8+TnLv1636n+0FqG9UnnMVOUZuzpguburzhMBCkBonEBkdJcdXuQQloAd
	 LnmdFaB4fPnFXIgY6Z4WuREyXH5w1f9TJeLHzBNkTtebBY3GNQYT0qD1C9mAgr79X6B8w
	 60fuIS8MZ7uEYV/d+yHrWGQ6GBNUv/pU44v2FpLIgMs0btgY3VfSWQQcAbLXINTelqOg2
	 ltQYsL1PxOtDjanwvmFg7STKzicERr8cy2go89f3p2CnN+JUUBSy8xYwVWC3oUq9QXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226677;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=k8dUSzMIUklewZhiWRLwt08Z8uRhxG8E1e+3Z7/V0Gc=;
	b=OA7TfgRgSrWtNs916HJXp46dspdMj1L0RTqddIfqjRgtx1bLEuMZes1K1hfdU21huuhl
	 gtJ1dz3kjsRXYmSi1muLb4xCxiFQhcMqIs6eEyhfooLhkOosof6O8U68WBJJsTzJSHIqM
	 d4TPBbTKUEKY8ef9A8gO9z86TtxeOnuaXNDwVCjVc9r5h9L1N91otIg5s2E6iDmP4/oEi
	 SMGzduXXAch5H9GeR3p3FuI58U4ujECZqj3ztrpNWeZcjQeFT7ujvgKGaV4ijSMdbI/HD
	 N6tRS2SBIFW5x9VXz7QFrXdU9P7P38Y/WxWaVZwLWrEX3bbszWsfQY76We9Do6RxhPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=KVamse8n;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05C3606A31A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 15:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=KVamse8n
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 22A644091D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796226670; bh=k8dUSzMIUklewZhiWRLwt08Z8uRhxG8E1e+3Z7/V0Gc=;
	h=From:To:Subject:In-Reply-To:References:Date:From;
	b=KVamse8nrJ6dTviESQDNcXBx3dSOE0Df7c2bYr7wykkxURogyjCkWZ81Nmxmf+g4w
	 Vv3RtVZYr8xIcjXVMtw+S05Y0IC7jiZqwx2CyJO7m64BtkgLt+BEXQIyV0PPkM+Np6
	 N90iXC/2Tb+x1+/Yaa03nN5yJSeiYOFzbUwaQArY4wCRCuiIsEo7QwIV60zpP6A2ud
	 d9XBVFkZE8A4JRHWiSD/vG5Ekc1NuURzyJ9+yV8ORskUDbmSlA0PbzTLMa6U8RFDGU
	 s7IYAkwhkS3ffv78yj8CXkBrIxJn+9WMDNY2hRzScrruiy2WUrUUUd0ceV1b4W0e9I
	 b5eOYSjLbU0Jw==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 22A644091D;
	Wed,  2 Dec 2026 15:51:10 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Jani Nikula <jani.nikula@intel.com>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] docs: conf.py: use master_doc instead of hardcoding index
In-Reply-To: <7bb61e5c719b74fa208e322694dd9336e938c473@intel.com>
References: <20261124163820.1587424-1-jani.nikula@intel.com>
 <7bb61e5c719b74fa208e322694dd9336e938c473@intel.com>
Date: Wed, 02 Dec 2026 08:51:09 -0700
Message-ID: <87jylrd6ky.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Jani Nikula <jani.nikula@intel.com> writes:

> On Tue, 24 Nov 2026, Jani Nikula <jani.nikula@intel.com> wrote:
>> The name of the root document is specified by the master_doc
>> configuration option. Use that instead of hardcoding "index" in conf.py.
>>
>> It would be preferrable to use root_doc, but that was only introduced in
>> Sphinx 4.0. While at it, add a FIXME comment next to master_doc about
>> it.
>>
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>
> Forgot to add Jon in recipients originally. Ping. :)

Indeed, I had missed it ... I hope to get to docs stuff this afternoon,
if all goes well.

Thanks,

jon
