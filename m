Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565180;
	b=qlXSFXOQJtI1lANAeV1dM0h3HCjmu6kHCA/Dpni4PVJjBGfpRatX8OQtVzpqAu0JgP+X
	 exHtHt29woh/+XwiYwVV1SfLd1OwyJUSE9RrSJOiUlzRyyn1/1ibdpE/7zHSzSAR/kTKx
	 V2wSxf+Lyej8Sg2B74sarmUflgEYIvz7BIjsxkNVyG8fsZmRazTzoEhBYxrt9yyL+y7LT
	 7voQXn2h000MeOsm5hR82WT3bl7CiAFkr6AnzAaAMcgfYorayhvrVenhmsJoACojv0N8W
	 Q7DlBQkrAK+1E4XzaCYninds5c95+a6nYJe9aLNwZ3xWgqPc2gUYIdbR3lRWlzorbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565180;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
	b=UG6KYuUrukTfC5jsh83WQJhvmgmC85SkGkjhX+1IWRwnj/Z/mPx3JQFUcJDUwO4SRQ89
	 nE3uma7UoAxh7raoDzv6EU7al7wGebAeODh+6mltbw9TxWhMgicHAixmFQJGssZfc3Bio
	 ELyXNyzbdAC1T76pgK7DRDaJcxJSmcKOxaxVRxLS+ftRqg0vTjHNBs67uhhq5knysdCi1
	 kB1FXuo4+HvJ3OM6hRBg6j9QBDY0/Z6Z4WRpusSGd910sP6/9DGw4MzlFD4lbuiwwKrkN
	 FIWib2tgb0T/gZQA9dUykZp6BJFAOl564dGfGZVyBdGQI5mqU/pz5oHZBvj66NM5eJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QQbIuqT5;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A637E606A682
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A637E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QQbIuqT5
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1469349a91.2
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:26:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565179; x=1799169979;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=yyw9mSdppvdeoK1n+25udFlZTt8QVURXWVEfdeA2tn6dZnUeECKDeRC/ey9pd4NS4l
         ziR4OSj5KgQgVNHKj8tyXE7efm1iGApXlo1h6DSDaS/824NqDUGlnPUl3cpTKd7rlefJ
         B67BCwvFL/hea1SK+YxbOS+cDry0vfI/rHTp/wO8TMxLVuNY7KtEAJvv7sAYhde0esk/
         /yK/sFjzlFSkv13eKX8ZGrbAWmslTHKSweRBXuNx2YD1rNfVgB6W7rn1SBQL5tiaJ65L
         +YfHvcHrBhv+4k/pp8Kzb/reF2BapQjH8mL5MsbCTD9fThzYSbYYLp6xiYm8oVEFF4se
         0oiA==
X-Forwarded-Encrypted: i=1; AL+hErHYRsoWvuHO07BtSIbDYVIvz98ve3oVMD3LMKU8GBGkGJUl9I6usn18ZRxE8Y5ZIlEPzSK0ta/eEL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdMG8r/PNWGRwCpCN87xy9U2RpaCQADyZM8g3eKzL+yN9Q+FGF
	ynmNbpV2vTzd4Q7/LeAZRwk0B3qVdIDZtkmyxpXzsIri0iqi8H9QgOQFnFuwwrMIFoYMaGRDyrb
	etq6tJF3t4xRvC8xinzzngHjhthpdNPnCQzHGVF/NYGtgrHcILBMVRN+dyhNAO50dm7MRYEm4Vi
	GHQ05Px6cj22WidNZf+5g15zodp9E8XsVsapFep/De89EEvycGEZus5lCs6pSLE/NsWAH8WlJ8r
	BzK5mkaqdaFc1leTsVj
X-Gm-Gg: AZFdTZfD2mao/iHOMJqX1sWMCYfyNLelCLMWHMAehWxVA+ej2JdSacEi6hnlEcHXOdD
	rB7Uy9e4awueImCD6ksjA1Tnv6QwrhTI/1mGxGcQliezPskiggyf+YeCKpAL3w31LTJ/EPN5Y2j
	OBMR5PStDEvIewkjlUjCmt+7bX7j8a+lIK86schzu3B59sMaQ5hZI3fk9R5jYxcndfc88ltAe/h
	tjw22JAECiXodk4/hmX+HXq3OoxZg4SrUVnPjI4Xn5Wdi6Yd9K2PFspwkuS2SKLxTHyqk7Q84gQ
	w8/4n828h44CaetWc1v1Sc+Psq0NdtkKGcgWVBsB/EwEzvxuZPNvqJWy9fXify2XszVt91oTVUy
	GFKCr667zKlWV6HK+vGKxqozLYBBfKeFh5UJbmwHk70a7zFzBFHWm8Bt6bGepIvAUlQ9QoqzQC5
	Eh9Fd+UqILpqJeHkFugNJgbAdv9hmJtJhfaIVmrQjLQkJQBmK3wWY=
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr17616490a91.46.1798565178826;
        Tue, 29 Dec 2026 09:26:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8beb564sm22158618a91.2.2026.12.29.09.26.18
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370167eec.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565177; x=1799169977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=QQbIuqT52eM73YCqggbLpp29X0qpoZMxzT8jwIEWoEfpO2+oBPJrqJZ89+82+5Tigx
         UwtxlFFlEfk1bjxIlKxKirGUxrzcGco8QVSnU/toyJoCuOkY8MLJdppqpGSGsb5T/+OJ
         QUzuLVFNCV0hGCgQA7cbkgpF0eB7XTyHypQso=
X-Forwarded-Encrypted: i=1; AL+hErErZu7g9UkTQLqVIPBuSJAczly4vtEH1tJCdywzsZWRhDJN5O/7tMYU8HU1HF71j/dt1p5nW0ItZD8=@vger.kernel.org
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480529eec.30.1798565176866;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480473eec.30.1798565176187;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm37612044eec.18.2026.12.29.09.26.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:15 -0800 (PST)
Message-ID: <75ee23e2-52a9-4779-914e-2572c9b7890c@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:12 -0800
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
Subject: Re: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-4-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-4-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 uses the same zone control layout as the BCM6846.
> 
> Move the domain table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>   drivers/pmdomain/bcm/Kconfig      |  5 ++--
>   drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
>   2 files changed, 40 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
> index fb0c2baea156..66b92e875490 100644
> --- a/drivers/pmdomain/bcm/Kconfig
> +++ b/drivers/pmdomain/bcm/Kconfig
> @@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
>   	default MFD_BCMBCA_PMB
>   	select PM_GENERIC_DOMAINS
>   	help
> -	  Provide power domains for BCM6846 blocks through the shared PMC3
> -	  Power Management Bus regmap, including the XRDP packet processor.
> +	  Provide power domains for BCM6846 and BCM47622 blocks through the
> +	  shared PMC3 Power Management Bus regmap, including the XRDP packet
> +	  processor of BCM6846 and the SPU crypto engine of BCM47622.
>   
>   config BCM63XX_POWER
>   	bool "BCM63xx power domain driver"
> diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
> index 9a631b7b0360..d95a4a52b265 100644
> --- a/drivers/pmdomain/bcm/bcmbca-pmb.c
> +++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
> @@ -1,16 +1,18 @@
>   // SPDX-License-Identifier: GPL-2.0-only
> -/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
> +/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
>   
>   #include <linux/bits.h>
>   #include <linux/mfd/bcmbca-pmb.h>
>   #include <linux/module.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_domain.h>
> +#include <linux/property.h>
>   #include <linux/regmap.h>
>   
> +#include <dt-bindings/power/brcm,bcm47622-pmb.h>
>   #include <dt-bindings/power/brcm,bcm6846-pmb.h>
>   
> -/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
> +/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
>   #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
>   #define BCM6846_ZONE_DPG_EN		BIT(8)
>   #define BCM6846_ZONE_POWER_DOWN		BIT(9)
> @@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
>   	unsigned int flags;
>   };
>   
> +struct bcmbca_pmb_power_variant {
> +	const struct bcmbca_pmb_power_data *domains;
> +	unsigned int num_domains;
> +};
> +
>   struct bcmbca_pmb_power_domain {
>   	struct generic_pm_domain genpd;
>   	struct device *dev;
> @@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
>   	},
>   };
>   
> +static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
> +	.domains = bcm6846_domains,
> +	.num_domains = ARRAY_SIZE(bcm6846_domains),
> +};
> +
> +static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };

I would use designated initializer names here to make it easier to 
review and understand how this gets assigned. Moving forward as more 
blocks get possibly added, it will be more maintainable IMHO. With that:

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

