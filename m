Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508073;
	b=E0urVo93sH+fHUvHjffK4tiHb0+U6x6LDwSOLobK+fddfqZACjplp0nME4w0zg8Qe42D
	 Va+NQa7+HzOC1mJ1P+pdfs6UlDTbp/TfWITI0eLBvwpHDoVIyyjBP4zEIUZK+PRsuAaP8
	 LnHSDosFAia584iEcDJ+JLAUOWZhmH1dsJGDUoHs7jA4cSQej8zUOdjDMwgOPb4dJyGLP
	 Wm0brOcPFqYwVXthn21DKDKH6cUUgacRlV4IvalzlHIgzku6KkQt6akgZHJrfXwVpTY6+
	 zRiaNn4ShHCpn9oOpQmDGE1T6/wXQd4yGaSUvD6/PNnSpFJwvjZkgKq8HkwJd+y3rUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508073;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=RIUugSBsdRRu6O1b6x2P7XlyisDj9sLWjQhW2zNK24E=;
	b=3M0CqkLtLTBlpUnWKnMAQkSqX7CtUREaI1Tin9zRa0CFySww3p2RnMYQhtTHMGsx87ze
	 tGqArvajFbMkXZTLuMTMjmd9RbbVgXwQ+9zEts2vdaHEi6UPkgVeZzUqSWJfKoXs439o7
	 wB5rOrHeNgzI/8CoD3F/BPc2Z1WW27fw4X2WPWt8DUrFISOOa7Q6s5ohf98CxlXW0NmG4
	 lz0ClFKPN0GAEId+ck2c9XkE9LHUzGvrZOOcFs4aGDxynmyOTk4iU0y5VvqgcwZfbWGNT
	 U3m+TDu7ydxZgxxDL5cbifN5F6AvHBph1y7kgNJjP+x4llC8xanZkQNVeB6XGajD2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rpsTJ6ci;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1DB606A683
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 01:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rpsTJ6ci
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RIUugSBsdRRu6O1b6x2P7XlyisDj9sLWjQhW2zNK24E=;
	b=rpsTJ6cicvQjFk8U9Ad+493aNwPLbFEOIj0jq1phi8+0CLAS2jvzLUSSFVCUrNHRF3+iaSRDk
	t1FtVk8VJHOeKI1u7YOVdLyeVNqRQ5pJf0yu99k2/xvm8nvFPceQZ+WZrMTvdCcuZ6t8NaQxTWz
	jJ6GAd+C77XTKCRdVa89Ecs=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jywgg4hXfzRhrV;
	Tue, 29 Dec 2026 09:32:47 +0800 (CST)
Received: from whupemo500002.china.huawei.com (unknown [7.152.185.250])
	by mail.maildlp.com (Postfix) with ESMTPS id 365C34057F;
	Tue, 29 Dec 2026 09:34:28 +0800 (CST)
Received: from [10.67.120.139] (10.67.120.139) by
 whupemo500002.china.huawei.com (7.152.185.250) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 09:34:27 +0800
Message-ID: <511f8c4a-3ffa-48a1-aa34-e0f1a88e02cd@huawei.com>
Date: Tue, 29 Dec 2026 09:34:26 +0800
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
To: Mersad Shahidi <mercvd@icloud.com>
CC: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, <linux-doc@vger.kernel.org>, Jonathan Corbet
	<corbet@lwn.net>, Will Deacon <will@kernel.org>, Mark Rutland
	<mark.rutland@arm.com>
References: <20261228172523.1083-1-mercvd@icloud.com>
Content-Language: en-US
From: Yushan Wang <wangyushan12@huawei.com>
In-Reply-To: <20261228172523.1083-1-mercvd@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemo500002.china.huawei.com (7.152.185.250)

On 12/29/2026 1:25 AM, Mersad Shahidi wrote:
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

[+cc Will, Mark]

Thanks for the fix.

> ---
>  Documentation/admin-guide/perf/hisi-pmu.rst | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/Documentation/admin-guide/perf/hisi-pmu.rst b/Documentation/admin-guide/perf/hisi-pmu.rst
> index 8cb4711c9..fa028635d 100644
> --- a/Documentation/admin-guide/perf/hisi-pmu.rst
> +++ b/Documentation/admin-guide/perf/hisi-pmu.rst
> @@ -38,7 +38,7 @@ SCCL ID #1.
>  The driver also provides a "cpumask" sysfs attribute, which shows the CPU core
>  ID used to count the uncore PMU event. An "associated_cpus" sysfs attribute is
>  also provided to show the CPUs associated with this PMU. The "cpumask" indicates
> -the CPUs to open the events, usually as a hint for userspaces tools like perf.
> +the CPUs to open the events, usually as a hint for userspace tools like perf.
>  It only contains one associated CPU from the "associated_cpus".
>
>  Example usage of perf::
> @@ -67,11 +67,11 @@ specified as a bitmap::
>  This will only count the operations from core/thread 0 and 1 in this cluster.
>
>  User should not use tt_core_deprecated to specify the core/thread filtering.
> -This option is provided for backward compatiblility and only support 8bit
> +This option is provided for backward compatibility and only support 8bit
>  which may not cover all the core/thread sharing L3C.
>
> -2. Tracetag allow the user to chose to count only read, write or atomic
> -operations via the tt_req parameeter in perf. The default value counts all
> +2. Tracetag allow the user to choose to count only read, write or atomic
> +operations via the tt_req parameter in perf. The default value counts all

nit: Tracetag allows

With this fixed or not,

Reviewed-by: Yushan Wang <wangyushan12@huawei.com>

>  operations. tt_req is 3bits, 3'b100 represents read operations, 3'b101
>  represents write operations, 3'b110 represents atomic store operations and
>  3'b111 represents atomic non-store operations, other values are reserved::

