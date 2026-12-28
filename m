Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480044;
	b=VKd2useV5LpUoidS1oz8VNZAIS7jF2dBr4SD30Q45drDZf53aQChw2N08PbfV4eVpiH1
	 qiyq4S/l2rP4RgfAqcnJVw52XYO25c+Dvdd6/0Jy1f9MnvwidOb8LfbfC4teFzy7HN3rH
	 GBtV2UP8KAR3RCEZvxg6qdnVWu7PBKkEd4WdW6A5sWrkci0tq5f9E2SV9WlQj+Qv83pD9
	 /Qe8dLYXDAxt5Cmn9Lxa0oCkKk97fAIYExfCYrNx7YKR+LWBwQos1752w5XlxpbTiAT50
	 ATHK9nrzRHBwQ+4hOpfMBKo8GCKMlIqT+ioFTa+byaoah6YemvnhPrjrGGxYSbqIOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480044;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QfbVYVzElPFlHwNmyK0L8J8dio5AFYsVetkmrGRqUd0=;
	b=kv7Dtrgj51+uCViJrLswFRgPXWKubBY80LGNoDuDIPjZ83xA4n/hk3Hy4afUDqabfEtl
	 jXgmbI//chaMEgElTZXrn1NDzTpGoIXdtSFY6wpqGvI2PM0QJPLWTOF51yY/N9DZdMaP+
	 dQ4z2xrtOQboqVSJYdRI+l5eUMicR5I8jzJjNmjH6h9ESUEQnbbA59oIw9MH+7H3whT1i
	 saB0N4LlWoriLSU4NXu/U30fHt67XxlP8OCRr30TjNoABDttBxD67PfhwD9Q8eqx1ENcj
	 3S3rRw0zBFQDExHLeLU+b2WxXPROmb5oQLD+AVFBu7gqQ19+zaXMnh6DnqXkVd8fwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lV3xW6BR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF304606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 17:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF304606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lV3xW6BR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=QfbVYVzElPFlHwNmyK0L8J8dio5AFYsVetkmrGRqUd0=; b=lV3xW6BRZwmgW3JXQOKino5RaQ
	yGmI4DQrQDXD/k+EnIX7HWDm9vKZVY05rF8e1/jJ+uryDeBaJcpGKXcsrpVNmtyQt6qDt4OnlA2ZY
	qn4XdLfRxhVmL9EYt2DlSTSvwH9bv6UugoUDr/oPjLyxxUu86nSrolIPFpoQA6ZCWREi6zkGa9urs
	SvJOr90kP+dlKV0pH8OKCINc/UUgdM6F2yQTbAsv30YIgRCAQLdduQfDX/7z0tGpu+55/V0t41rBQ
	81Xg4FlRXryYWSN8VJ5J34ePPo1qGobSUJDCOTdH+N5w+HZXxArwcRQ0JseX7TwFZLUvjEMgtq/kW
	SbK9DY2Q==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEoV-00000002gSJ-2poz;
	Mon, 28 Dec 2026 17:47:15 +0000
Message-ID: <e819e395-c9ed-46cd-a8aa-81edb2a7289b@infradead.org>
Date: Mon, 28 Dec 2026 09:47:14 -0800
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
Subject: Re: [PATCH] docs: perf: hisi-pmu: fix typos in HiSilicon PMU
 documentation
To: Mersad Shahidi <mercvd@icloud.com>, Yushan Wang
 <wangyushan12@huawei.com>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
References: <20261228172523.1083-1-mercvd@icloud.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261228172523.1083-1-mercvd@icloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/28/26 9:25 AM, Mersad Shahidi wrote:
> Fix four typographical errors in the HiSilicon PMU documentation:
> 
> "userspaces" -> "userspace"
> "compatiblility" -> "compatibility"
> "chose" -> "choose"
> "parameeter" -> "parameter"
> 
> No functional changes.
> 
> Signed-off-by: Mersad Shahidi <mercvd@icloud.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Thanks.

> ---
>  Documentation/admin-guide/perf/hisi-pmu.rst | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/admin-guide/perf/hisi-pmu.rst b/Documentation/admin-guide/perf/hisi-pmu.rst
> index 8cb4711c9..fa028635d 100644
> --- a/Documentation/admin-guide/perf/hisi-pmu.rst
> +++ b/Documentation/admin-guide/perf/hisi-pmu.rst
> @@ -38,7 +38,7 @@ SCCL ID #1.
>  The driver also provides a "cpumask" sysfs attribute, which shows the CPU core
>  ID used to count the uncore PMU event. An "associated_cpus" sysfs attribute is
>  also provided to show the CPUs associated with this PMU. The "cpumask" indicates
> -the CPUs to open the events, usually as a hint for userspaces tools like perf.
> +the CPUs to open the events, usually as a hint for userspace tools like perf.
>  It only contains one associated CPU from the "associated_cpus".
>  
>  Example usage of perf::
> @@ -67,11 +67,11 @@ specified as a bitmap::
>  This will only count the operations from core/thread 0 and 1 in this cluster.
>  
>  User should not use tt_core_deprecated to specify the core/thread filtering.
> -This option is provided for backward compatiblility and only support 8bit
> +This option is provided for backward compatibility and only support 8bit
>  which may not cover all the core/thread sharing L3C.
>  
> -2. Tracetag allow the user to chose to count only read, write or atomic
> -operations via the tt_req parameeter in perf. The default value counts all
> +2. Tracetag allow the user to choose to count only read, write or atomic
> +operations via the tt_req parameter in perf. The default value counts all
>  operations. tt_req is 3bits, 3'b100 represents read operations, 3'b101
>  represents write operations, 3'b110 represents atomic store operations and
>  3'b111 represents atomic non-store operations, other values are reserved::

-- 
~Randy
