Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865367;
	b=W+YdbwVvhktq8/mBd5FugSdjvZI81D6lZ0BhMUELi8Pkyl2i1OpWj/rrmsL3BNMGoVs/
	 MNY1jI5xJ28rgihSozux8IpCpBpsiZU+HRnnmS8OtV65QOhx6AOIZwIBC/Nd3qkTv0NJj
	 UeT/ZTqGaT+oy+gpYao+dOHnlfkY08QFEWrjMPuq7GzcEgGwPbB3/zArOKBmy32/UuKFf
	 rb+eiqm9uoBTibBpOxsRthH/DKNXnoP7wQryDR4Yi1FzASGp0z7uBZInCJpkDSJal6yHW
	 rFRTflFC2+TfJF6bgypHZcXI8u5Or3yzLhfYLMpRKS5JotwuijlhQ0SDmkEPU6QFFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865367;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=svxoLErV8qZC5y1uM8q9k5DO+9g6J3//qe9LImG5pJA=;
	b=rMMvCO6+yYYgITmLVr9i0U1eXG1IhXl5LNwLjc9pNa/4yyQBKWXDPtGlMIb4VtGQjIXf
	 UbMBodCbnKPkjTHv+jG1r3Rvne4m9NP0aOHDvrLEohBn4OCzrfq/dv0TYQbRWxjiJrn3F
	 sqozbdquXBXpYOU5m/GyRiwcCsGE7Qztj/C0EbXEonP/Xgvc1CmRxZjX5h6TC6Cv1UIHa
	 2V43JSxvW4W+T6TVK+EZuRDGTDjaiIBjkb+jhYIy8CiqJ9j7fyXcHMUKB3zcH9kFLx8Ni
	 wRe7KElQQLRJyDBWIPD0MqmZttLod5S/yrN/pIk0j16vu13Wqx3qiCmfmhJbJLdCcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QrwGWMQr;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7146A606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 01:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7146A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QrwGWMQr
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id bKIDxXq75X1kwbSlMx4BMZ; Thu, 10 Dec 2026 01:16:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bSlMx7WgBkya2bSlMxpnOl; Thu, 10 Dec 2026 01:16:00 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b19fd50
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=KtC3Zy30AAAA:8 a=MvuuwTCpAAAA:8 a=y5q7jzj29aqVirfItI4A:9 a=QEXdDO2ut3YA:10
 a=ZiCp3jveahJobFVY1DVN:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=svxoLErV8qZC5y1uM8q9k5DO+9g6J3//qe9LImG5pJA=; b=QrwGWMQr7vS6
	X/6cqGglj8ibO5BVAm6huH87hns0536Y7BBhqu4WU9TPSGOdJ5o0zHbyFFYtFCeKcfjHoGazNmcT9
	OEA/QJBPyvrpuluQmBnSC8JHm/fWlwUbihEALe4xaowoDbUMcQWzSJml0El19g+0vVrhSddrX4fIO
	Of2cy9zt+oMJgsh3jaRrTPSi5czXl+LCRei5nS/JNK3eNOrJ1e8gDnjKQFHQt8WWg1fNx0Z+mVtmC
	V9e4lUI4Nqv4LBsVHj1hlnYaqH54Xg9pmhGm7CaMa2+3aTLjdrnO0DF5qEEf29VREHN0yY9sTx2fA
	Y/wR7pkOYW+/ztglgqhWkw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58906)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbSlL-00000004KpX-2dHD;
	Thu, 10 Dec 2026 06:45:59 +0530
Message-ID: <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
Date: Wed, 9 Dec 2026 17:15:57 -0800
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
Subject: Re: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
To: Debjit Ghosh <dghosh@juniper.net>, Rob Herring <robh@kernel.org>,
 Charles Hsu <ythsu0511@gmail.com>, linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-doc@vger.kernel.org,
 devicetree@vger.kernel.org, Debjit Ghosh <debjit.ghosh@hpe.com>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-3-dghosh@juniper.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261210004134.3463111-3-dghosh@juniper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbSlL-00000004KpX-2dHD
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:58906
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOG7S665m23tSBJ6SQQgyuvJ8+HNKXEBdVp/EwFpTZ0VjxmWSLkNuU0wbEKIYDnzofkf6yHhK9ObYdmnQl0NMlajSYGee6DCBmJCmeNdmyHQvi5ms8Wg
 +28aafyyjsbYIy8dVaSWsTbmWlHUEwYjSw5/zmwNiUSROvcuhnRxKM/AFs0fx/z4+k1owZZ5/zv/mO7ClUkzs6o25rUyFNAbQvyaQKi91WoefQDmFvfJ7Ml1

Hi Debjit,

On 12/9/26 16:41, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> MPS MPQ8645 is a fully integrated, high-frequency, synchronous buck
> converter and offers a very compact solution that achieves up to 30A of
> output current per phase. The 'P' variant is PMBus (1.3) complaint.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>

I have another patch pending for the same driver, adding support for MPQ8746.
It essentially claims (or at least suggests) that scaling of various limit
attributes for mpq8785 is wrong.

https://patchwork.kernel.org/project/linux-hwmon/patch/20261209033636.1481658-2-wenswang@yeah.net/

Assuming (hoping) you have datasheets, can you take a look ?

Thanks,
Guenter

> ---
> Changes in v2:
> - no change
> 
>   Documentation/hwmon/mpq8785.rst | 7 +++++++
>   drivers/hwmon/pmbus/Kconfig     | 5 +++--
>   drivers/hwmon/pmbus/mpq8785.c   | 6 +++++-
>   3 files changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/hwmon/mpq8785.rst b/Documentation/hwmon/mpq8785.rst
> index 198d5dfd7c30..cab1c005d578 100644
> --- a/Documentation/hwmon/mpq8785.rst
> +++ b/Documentation/hwmon/mpq8785.rst
> @@ -7,6 +7,7 @@ Supported chips:
>   
>     * MPS MPM3695 family
>     * MPS MPM82504
> +  * MPS MPQ8645P
>     * MPS MPQ8785
>   
>       Prefix: 'mpq8785'
> @@ -32,6 +33,12 @@ The device can also operate in parallel with the MPM3695-100 and additional
>   MPM82504 devices to provide a higher output current. The MPM82504 operates
>   at high efficiency across a wide load range.
>   
> +The MPQ8645P is a fully integrated, PMBus-compatible, high-frequency, synchronous
> +buck converter. The MPQ8645P offers a very compact solution that achieves up to
> +30A of output current per phase, with excellent load and line regulation over a
> +wide input supply range. The MPQ8645P operates at high efficiency over a wide
> +output current load range.
> +
>   The MPQ8785 is a fully integrated, PMBus-compatible, high-frequency, synchronous
>   buck converter. The MPQ8785 offers a very compact solution that achieves up to
>   40A output current per phase, with excellent load and line regulation over a
> diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
> index 0f160593a1b3..206afdc24cf2 100644
> --- a/drivers/hwmon/pmbus/Kconfig
> +++ b/drivers/hwmon/pmbus/Kconfig
> @@ -651,10 +651,11 @@ config SENSORS_MPQ82D00
>   	  be called mpq82d00.
>   
>   config SENSORS_MPQ8785
> -	tristate "MPS MPQ8785"
> +	tristate "MPS MPQ8785 and compatibles"
>   	help
>   	  If you say yes here you get hardware monitoring functionality support
> -	  for power management IC MPS MPQ8785.
> +	  for power management IC MPS MPM3695, MPM3695-25, MPM82504, MPQ8645P
> +	  and MPQ8785.
>   
>   	  This driver can also be built as a module. If so, the module will
>   	  be called mpq8785.
> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290..6fdeb1d1be60 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c
> @@ -12,12 +12,13 @@
>   
>   #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
>   
> -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8645p, mpq8785 };
>   
>   static u16 voltage_scale_loop_max_val[] = {
>   	[mpm3695] = GENMASK(9, 0),
>   	[mpm3695_25] = GENMASK(11, 0),
>   	[mpm82504] = GENMASK(9, 0),
> +	[mpq8645p] = GENMASK(9, 0),
>   	[mpq8785] = GENMASK(10, 0),
>   };
>   
> @@ -113,6 +114,7 @@ static const struct i2c_device_id mpq8785_id[] = {
>   	{ .name = "mpm3695", .driver_data = mpm3695 },
>   	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
>   	{ .name = "mpm82504", .driver_data = mpm82504 },
> +	{ .name = "mpq8645p", .driver_data = mpq8645p },
>   	{ .name = "mpq8785", .driver_data = mpq8785 },
>   	{ }
>   };
> @@ -122,6 +124,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
>   	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
>   	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
>   	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
> +	{ .compatible = "mps,mpq8645p", .data = (void *)mpq8645p },
>   	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
>   	{}
>   };
> @@ -148,6 +151,7 @@ static int mpq8785_probe(struct i2c_client *client)
>   	case mpm3695:
>   	case mpm3695_25:
>   	case mpm82504:
> +	case mpq8645p:
>   		info->format[PSC_VOLTAGE_OUT] = direct;
>   		info->m[PSC_VOLTAGE_OUT] = 8;
>   		info->b[PSC_VOLTAGE_OUT] = 0;

