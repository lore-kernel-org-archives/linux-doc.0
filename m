Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904409;
	b=cf5SVTqW6IyPeYpsIPOgBMXOIGVWtEpI8/F6NkZ5IFcULGH7X0v3mPdzKnmB99kTq2Lr
	 V9DNAc65QDOaKDtNG7GRR22Clu0fSfG5WBXk5KYCWled8dDTSXne2jaubQmvZeihvdL3e
	 ond3N7JuoHMMuhYYeg/QC4k573FBNM56fUeD34+Wt2jQ3C/k++FDeiS91ngwUWhdLAdnh
	 NcXff2UAGhNsz+QqnaIs0dmAbu+L4feoPTxqUJqHV4C3fWjImZmj4hqzgKaSbNierGi0k
	 6PEfNUMeF3zFFjitk2lFvn5dDXKaqiBlcCf4164OVLJi8owoCkzl7dlQksCA+Sb/5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
	b=ML8kS6hBPLqda/g8RCDg0aLG7LSF1G2pXnUylg6t1/ZqggEJr3NYXa970WPhFAgqv21b
	 NjKBIPZW+b3UXY0DuOBbmquresddYS1hY+ysndoRkgiTw7KrhV1HuXIZ+5DX63n26pj8Y
	 tsbYJJn1rjHhvggAft9hxnN4ZtwA7voilxl0QsEJVFioxBLJXmzZox4qIX4KuNiGHglHh
	 n/m6FHKzP4FU6/3n4voXsffl8u6sHMDfLf38w0V965SU2+YxjK2KH22svShuzsmepWppX
	 rbmOLgCz7JrVMLB3ae/anJ3SRU89+xlb5iTG0pMlS3lYFr9NZMrjRix1w4pFCv/c1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A97606A32D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so468523b3a.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904408; x=1797509208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=M8pDlIwJlB0eMEwJ5+uqpRqzqj3dGiEgPSVGZMPkt0ixNgYErBCHT91xLkpP5sf07v
         dxBG1xbDCElIE7pq5ICEjVniwTrueXu9RZVQpnrBBnaPgTvpYVce2Wiox2/+7lQ9On1Y
         QFgLLA+L6F7WW9C7XnY9hnJtLrcuEuUHqetePDaB4ee9NtIFZkZWPXjSvSGXabvEMUOi
         E4KuZqey2ZOke630ilnUF0TJW18kcm9aSbyDOFww4dh43rc5exnZxs7YeZElnk4W+ujY
         Knv50Qtx37BpX0NrU4PTGY4MceXXsyS7Uupatdv/21RJhtHAUy91tpTWbd1BqiNIMsBX
         vgow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904408; x=1797509208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=EVokH7aQex3l4jGi1uDSUcbFtbjIA7tRpK7KMNZL0/MIgKYvWOjnludenswXl7ZgOF
         rb8PGPEjwu4CreYT0CR02CjYIbdVArubspu2MeG2x4DR83/9IOGdvpBLLNlPkxY+lUYy
         LmgoInZvAn8oIjartZlMxC66gMS15IKgi20M2IwkZl0n3bmMXIruNjn5ujKy0UvPXMp0
         u/+V0cViBcPIjvXXyE5lFR5xDc8Cgubvk1nyjgq1DZ0GJxXGpi7dIqZSORGhb2MhH8Oc
         iHnqCmlElqpKL6Wzj0VFv0YrNfa2YF1sk+bX38nwws8YBdSRNbAY+mXZO1l1NB+UWGqt
         nvuQ==
X-Forwarded-Encrypted: i=1; AL+hErF3nV3L4zXkjjegono4J8BQIxzRmxEpCxd1EBoct3OQGJ0l2IyMcQvrcBcSWi0iaqoKCoP2wDkffmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeQh9wZjEQHKGOXcxIEeG3YhY4slYhgzUWQgJo+5gqsSndITmw
	ga+HahtRb4sUdcnl/uOtuFmKHUdTiZfMgQUrWtsew1zcaiWb9bwDpzBI
X-Gm-Gg: AZFdTZfdSI4vGdaOlct4NyOcmuv+EqMGvAx1M0brWwfnRC+1htPv8e9eGIti06ccHvB
	NTtAk6dbbUBhI1+4u5oMAA/s5ybyeOII6GNkTbFo8MZuFn9+0YpLkreGUgII+fTQAqfCMUHbUST
	aNy0VIrI6N/ttVDLD3mSzSztXRgfbECKMVMqSQjId7Gr0E6E7OB1ZKJsiqWW0vqIdpaOw3/ws6W
	lKzZB7yRcl49v/yBdITzueZVeIMzl781BCVm1AdpVzUZsj9Bt6n84MFbSODx2R8Cq9S2c70aAuC
	s3Wz57Z/LjKsEOb7KtME+H02iREJtmH/Sqs6IqDQ46BZ7KgZ3HcfprlhZnJmGJQXqBiK2D/h4Ph
	5EzvVcIaXDTtG4zbT2JwoY3uDdmezGw3zYkBRcL25uz5E7lijkSXYZINTaoCpaW3qFiTRqHGCg3
	9rtvmsJCC0ukg8UV+D2hzXtI9OA+DvV3t9enDmqzLxth3+Rd81wIyMY7kO4ShvPzaj2m1x/cIHj
	ORZoaqTsKGpjgPAzwbBC+zPAyQiOqVhUd0V7eDRqhSc1wRRg/A8KVkalnNn4jrUWtgQ5IoU9xgn
	4wlxrQS+JSfhYFtUooa5otMmRyyk6rJPRUQPLdQLNJVWM33aR7fZT02kDoTXQr++gegYDGzFIL/
	egLjZSozX+4iTKomKVBy3Bb3hfWLYPuSgy14g+eiW955Lp5gVr3cE
X-Received: by 2002:a05:6a00:2ea7:b0:8e3:8df6:2d86 with SMTP id d2e1a72fcca58-8e4fb4c04e0mr6372036b3a.6.1796904408129;
        Thu, 10 Dec 2026 04:06:48 -0800 (PST)
Received: from [192.168.10.194] (M014010134098.v4.enabler.ne.jp. [14.10.134.98])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1832968b3a.17.2026.12.10.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:06:47 -0800 (PST)
Message-ID: <acd10066-fc1c-4095-838d-f31f5b74eb9e@gmail.com>
Date: Thu, 10 Dec 2026 21:06:42 +0900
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
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
 <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Language: en-US
From: Yogo Yoneda <yogo.0917.sabu@gmail.com>
In-Reply-To: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Adrian,

thanks for the review.

On 03/12/2026 ..., Adrian Hunter wrote:
 >> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address 
equivalence. */
 >
 > What has it got to do with PCI?

Nothing, the comment was wrong. For v4 I've rewritten it to say only why
DMA is not used: I have not verified yet at which addresses the
controller sees system memory, so the driver uses PIO for now.

 >> +    .quirks2 = SDHCI_QUIRK2_NO_1_8_V,
 >
 > But you are already using "no-1-8-v" property

Right, sdhci_get_property() already turns that into
SDHCI_QUIRK2_NO_1_8_V. As whether the IO lines can do 1.8 V is a board
property, I've dropped the quirk from the driver and kept no-1-8-v in the
board devicetree.

Thanks,
Yuugo

On 2026/12/03 17:16, Adrian Hunter wrote:
> On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
>> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>>
>> Add a platform SDHCI host driver for the SiRF AT550 using programmed
>> I/O, as CPU-to-controller DMA address translation is not yet validated.
>>
>> Use sdhci_pltfm_init() with default platform ops and
>> sdhci_pltfm_remove(), leaving bus width, clock limits, and
>> card-discovery constraints to the device tree.
>>
>> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>> ---
>>   MAINTAINERS                    |  1 +
>>   drivers/mmc/host/Kconfig       | 10 +++++++++
>>   drivers/mmc/host/Makefile      |  2 ++
>>   drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>>   4 files changed, 63 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1164152dc..9d02a79a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>>   F:	drivers/clocksource/timer-at550.c
>>   F:	drivers/input/touchscreen/at550-ts.c
>>   F:	drivers/irqchip/irq-at550.c
>> +F:	drivers/mmc/host/sdhci-at550.c
>>   
>>   SIS 190 ETHERNET DRIVER
>>   M:	Francois Romieu <romieu@fr.zoreil.com>
>> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
>> index 79bfc425e..72e7c279a 100644
>> --- a/drivers/mmc/host/Kconfig
>> +++ b/drivers/mmc/host/Kconfig
>> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>>   	  module will be called litex_mmc.
>>   
>>   	  If unsure, say N.
>> +
>> +config MMC_SDHCI_AT550
>> +	tristate "SiRF AT550 SDHCI host"
>> +	depends on MMC_SDHCI_PLTFM && OF
>> +	help
>> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
>> +	  Firmware must configure the peripheral clock and pin multiplexing.
>> +	  DMA address translation is not supported by this initial driver.
>> +	  Card discovery and bus frequency are configured by the device tree.
>> +	  To build as a module, choose M; it will be called sdhci-at550.
>> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
>> index fd043afab..6f7b0dd14 100644
>> --- a/drivers/mmc/host/Makefile
>> +++ b/drivers/mmc/host/Makefile
>> @@ -115,3 +115,5 @@ endif
>>   
>>   obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>>   sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
>> +
>> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
>> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
>> new file mode 100644
>> index 000000000..c1f7399ad
>> --- /dev/null
>> +++ b/drivers/mmc/host/sdhci-at550.c
>> @@ -0,0 +1,50 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */
> What has it got to do with PCI?
>
>> +#include <linux/mmc/host.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +
>> +#include "sdhci-pltfm.h"
>> +
>> +static const struct sdhci_pltfm_data at550_sdhci_data = {
>> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
>> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,
> But you are already using "no-1-8-v" property
>
>> +};
>> +
>> +static int at550_sdhci_probe(struct platform_device *pdev)
>> +{
>> +	struct sdhci_host *host;
>> +	int ret;
>> +
>> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
>> +	if (IS_ERR(host))
>> +		return PTR_ERR(host);
>> +
>> +	ret = mmc_of_parse(host->mmc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	sdhci_get_property(pdev);
>> +
>> +	return sdhci_add_host(host);
>> +}
>> +
>> +static const struct of_device_id at550_sdhci_of_match[] = {
>> +	{ .compatible = "sirf,at550-sdhci" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
>> +
>> +static struct platform_driver at550_sdhci_driver = {
>> +	.probe = at550_sdhci_probe,
>> +	.remove = sdhci_pltfm_remove,
>> +	.driver = {
>> +		.name = "sdhci-at550",
>> +		.of_match_table = at550_sdhci_of_match,
>> +		.pm = &sdhci_pltfm_pmops,
>> +	},
>> +};
>> +module_platform_driver(at550_sdhci_driver);
>> +
>> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
>> +MODULE_LICENSE("GPL");
>>
