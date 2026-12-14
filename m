Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272853;
	b=WqMapyuBiY2w/kzM3CjIk+Hiiy7UpzAhxKCuCKV3VurvT9WTKCs5nFUh7FkmH3K1SL85
	 5gN/EuqEQVA+oZY/0FytyA+yehY7SwmV8GANDcNEX5bQeOIFMwobvwN/zdfFIgG0ShMb9
	 Mnbi9g4k0j0ZYmeK/o8C3iGOLAyTBfCrei71FYCDiecNLpwKEwpjYcZNVkf/IlWA7HfOH
	 RBkmTZ8nEob9q/DyFKtbaSetyVs3AAKHZsyMyvOiaTcQA9rQqYj3/zWOdx8FGjs4sUdxL
	 sei/Ds/JiF6hU9592FyVywUg0KLUlMCJLsAn7ZOCPUe6yxfYv9KYYRcAnPUNJrpLCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272853;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
	b=Y9H3rqdrTKg/nTCBsMJs9CX5w8nhXUgxRSzQ8eq/QZY5TEG3BqQ/R4eDLbpgMZsB330j
	 Us08GjdYOXmT/OwMP+3Ex+RdsnFrJ3D79MkRBg4tbbi+I8szWBCryrQj5raQoUXe6mxOf
	 29XZT+nuZUKU5qM2DHgqIxjXEdePaBrolmY9HLQqq71pr1+Y7XBqtDOiT57Nlq2vD9Pta
	 Z1wxJDiXHD8GSVOTnXos8y77mRLdXatG+ie8c/4SB/CM1dd3g3SGFEnqofA2lqU474LcL
	 wHDXa+E+VGKuRmRd2jIZrx1kdqwrRvCNm6R7MdH6txkr5XdCoolJeVnj6PyVAcBZMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01BC606A322
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 18:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1762526a91.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272852; x=1797877652;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=naLn8XFOrrJIGiJvpG8n+RejxOaIJllPSTU1LwgAQbuwLvorMPLYUpEJIMXQHAoE8k
         o3uSeZSC+z/YgPBHPlTUmjFxVNfSHcR+pGzoiJWlZ4N95/trtbwaOOdoYDy0QXAIsFzU
         /bxyJP5O6calOX1wCQ8Xhys7NCKuCvGC1U8GaJIo8585HYBTwLX89yKgCYnYjFgZ70at
         BXdQIcPFtIhqRyrsVBhC9vkEvjqCJutEpjqUMaikP8/sh6vr5jTFHAnGWab7h9CjOcEg
         +Or2ZDBiMmD3NfYmccrdejDqXkQ5C9n+44jRqecmJJ8h+Whv3mQZbQJ2zUvlH5cJhO0i
         iQRg==
X-Forwarded-Encrypted: i=1; AL+hErGKS1MRQfsdkPn+Lzp9p1rX/NAoTh7xkkL9XNypikot3i1wR9v0UTKgibTFipFddAY5AZBR9LBvhr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiIE3i4jfSYDhgJI97gWHybvHDmMSSwTWD38ViaqBkerrtsyB6
	6eL4hsMNR8our1rqG5+8nrpmwTA+3jFzk6IM4Y9e098Sv+zEaFh7DTI58Wu1A1RAQXaMXnjxE5s
	2eKy4JsBXn3u2m+RJpib2kWV/9zHA6qPsbStsPtTx57YXNjvITgWGA+QUrovBmEdmLXXWXIMRHQ
	zWMfbcaWuL4YeVFYgFWj2jxcyFJ+pt2r/R3p0GYsI4dEzfBMOJrBd3J3u/K2zaHLnRhXvHGug8t
	cFpSde345SF5K1M6fWb
X-Gm-Gg: AZFdTZcEkwzuKYd5ATFb1nfS2nYY6nWLopfd9r569rEUl4LPRURperPk14OBFWm3rWb
	1/awSHm659AmeBlaaWi/7JqqlPrcT4lQDPwrYFuJ1T13h3WNxIO2QUZgI0/8Gng+d9nTSwbBmut
	uib8TFe2B8JA2e8GdZjjJ/KobaRDYXXKloQhkajsUow4jZcE1QN0C51EPKuRkHk2hh0/Xf/ksiH
	p4Zt/54g5q6NLDb0P5kf57XeaFZZ8wNlR4opnFk4vaDfHKKV7RyMWc87heqPvZZh66tM+PRUYMf
	on5lGqet9VgcwtYZlLL5HOC/HBxwkZBCc0eLN+kYVNOOhwORCZP5D2uIR7Cz7YRQEHeOYQkSN22
	brNY9Gy5HrYn+SX0tOvWKto/lSokjweMx8Q0irzmoLb4VjRYkF2r0f+fRkEvX5QlVBFb72Fx/kc
	RQ/0xv8UIHCeIXyg1b2TKAf7JuCpsWAWO8AI6axg==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr5585458a91.30.1797272852283;
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b4d9fb8sm270564a91.0.2026.12.14.10.27.31
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso1983592a12.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272850; x=1797877650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=WuBqoX4h5u48YDJs0fXuB4Zb96NoVgd4VQLEtYm5inP2+Sv/YF+g1su2gEayc7OL+h
         1FZRlSHhTfhzsinff314ndIl8j3fUsryvEvmkeIKSoJSNPzgwPjP44WMhG7SZT+kVmV9
         37CARLFLq3ATc8qClwAong5XkmEvftpaWXk2g=
X-Forwarded-Encrypted: i=1; AL+hErGD64s4MHgz1aU+mI3GKJvH2XAkwL/Cw9w6BqfB2JmMgtyjE/gstRuqgDoKymrMg4MMS9hTx9zZOo4=@vger.kernel.org
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358453637.24.1797272850450;
        Mon, 14 Dec 2026 10:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358423637.24.1797272849954;
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd907sm4336407a12.9.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Message-ID: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
Date: Mon, 14 Dec 2026 10:27:26 -0800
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
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Ian Rogers <irogers@google.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: Dom Cobley <popcornmix@gmail.com>,
 Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261109080126.417161-1-irogers@google.com>
 <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi Ian,

On 12/13/26 17:38, Ian Rogers wrote:
> On Mon, Nov 9, 2026 at 12:01 AM Ian Rogers <irogers@google.com> wrote:
>>
>> Motivation & Background
>> =======================
>> Currently, Linux lacks a standard perf-API compatible driver for the
>> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
>> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
>> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
>> integration with standard Linux perf tooling (`perf stat`, `perf list`,
>> etc.).
> 
> Hi,
> 
> Friendly ping on this v19 series after five weeks:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/
> 
> Current status:
> - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> - All three patches passed Sashiko review with no issues.
> - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
>    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
>    and another contributor independently reproduced the v18 multiplexing
>    timer starvation on BCM2712 D0 and verified the v19 fix restores the
>    100 ms polling cadence:
>    https://github.com/raspberrypi/linux/pull/7671
> 
> One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> message limit), though it is archived on linux-perf-users/devicetree:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@google.com/

I am intending to give this a try on the Pi 4 and will let you know how 
it goes. Would appreciate if you could also submit the DTS patches at 
some point?
-- 
Florian
