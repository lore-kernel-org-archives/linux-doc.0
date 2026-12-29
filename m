Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565224;
	b=RrJdcJNP8cqW8tSBrSMmu8LYGWJ2KxsA+wEsC3IQ2UcpbcUdc0GYRwi63s2+KYigaRZ0
	 CUtXJZTMI9/xdgcHLyZz6rb/z3ZNpWz8CT9/x1V54AGBG2w4qct9NU3EM0mReXRxFygnf
	 orZjSv7mQRt3HEZTlbnT3u/j0ZZnfO5Cg/M40q7dsCSmKPHl0PTbc8zIU5lPWHv6a0OvX
	 zQVL1fLelJ7mswTipTd7xYt/Zux4DCCI/4aGJhZ4N12hk+5V77zsAQI+QtPPTqfv00n+v
	 OyH9Mo6Dwgkgv4SemUpH/N/SG9+LG8Bjcncje/FmEvGunE27DAJ3vBTBWaC9mkJu9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565224;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
	b=33ekjlMbtS6snZ1yyqZW7DVa3lU4ar1Zptqjg7cff6wx5oduZUn0UxmfV4LnA8v4olA1
	 ESstG1biqPTkX4WwVVd99+ubxJYH6Ntc7aDffawZXTW/+if1JMpAwj32TSd9wLpzH4hgF
	 VcCvXzQRs1QngzjeqyY+VBF65/MQ17Vl5K8ND1SySfxCF+qqNDG6bOKRktOSXbPc5nkvM
	 P9jzd1BXBQ35lpxA9cmZT0K9pXUCsv0PxR+uJWnRSjxzPMEX5qaEmJo3L1L4SdB4on3vI
	 os3I1AXbsNmBFctf0tD/JjedPvRmmXxDgGTy84RfVgCs1crHiZIg4xdbq8vMsHYHQsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="IfMfT/jH";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F73606A690
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F73606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IfMfT/jH
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso2885801a91.2
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:27:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565223; x=1799170023;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=PMccrue7o79CdGz+jUpH7GxNFkaTOepm54KLdTku99xoM2bqrEf6XZhlozAlaiWGku
         mtHkNVAHBwUGfI69/uAVvnkR0Iyk+6uVBSCjOBXu76bkO3QmVepyTjQT26ty1+AsUZIp
         HJYVhVMW90hQ5TYVVWrfUs5arLXJfNOH4SqlHkcSayR02iuE2wDuLSvShFUqUAJwW/lQ
         hQQb2LJg+cX+o1ZytI0WZELkfwIzHeHhLb4phmTGIef0Xh6XzpUhw15m/uer4oA8go5B
         S577qzY01BuREtgW7oX5IEz1dg8sDXOYng1L62QNcHPAxKj6psroUzBKc/+DWbcCVk2c
         /6Gw==
X-Forwarded-Encrypted: i=1; AL+hErFYQWfdwrpNTtDqu3IImSmek9+jEKh89Dia+fW5Pr+ZzGPRzcdawPXjrEWoGB1wWZD7m+2tcpHGrTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7pLz5wvGds3CNv7dymJ/1MME3GMfYpbCN5NWF+6mOGKvQbV8C
	RCA0i9RURu1QbqtsTrbBK0nT8/qPihe7qzDqjdS/SfrHatxGrtZp2sfIpkx7PgKGByDS1DmnkYh
	ZyJfVDu497h8cd+eYUp3oVDPQ10EMCUtIcdo6fAq3BR25rRzmV45XS9gRyaQpdbD1Ry27HEqDXM
	S+GHgQlnYmCLKL5Bf9C/r0b0BXjR0zYRVSs/orA/4uQ+d00nXvkTfA+SfotsaLdWSihR9b9gTg1
	BR2d+kRIJeA19E+Okcw
X-Gm-Gg: AZFdTZd6CVLuYijP2unmvUCv6x9ZyKM8/zRxav7TEO3/qRDY68nqKlpzzhjQmDO/Um4
	ou2scyqWp3ikKsrxUEycJjhjtj6V4BJmaeKHEVqw916uXsrVO5Np+60qvtklikxA+BMWy8VAT/k
	vdb0/Q/CB/9aiUkotc5yvi4RvgbWmpO1gDcJoqT6vQ2ynbZMRnJ5euFuX+3qdyMfT9mkRFLHLoI
	CpvQ4tqNBL47MofR5Ee4aoFBEFx/utYZ+7jhhZQ2A27MGUvIiJU/uUgHwNIUNdH9IbSBe9Xve++
	wymrhF36YDsfURgF5UiMIoGKEb7u8xRIO+soEEKAQ2nA0XoYCNZiM5KGUhfs4FMTNR6Hb6uxTKF
	sLcw5OQLXCnxFLG0qSJNDos6ASwYaW6qMp8MIEm6c3ZkLOTHTkVpy7TF/3wmWdqbGenchsrtEd3
	t3r334+8FObgXOgsdQd2thpXk9WvhYYz47hBfYJjgdOuIvXP9YcIU=
X-Received: by 2002:a17:90b:4d87:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3bbbb7d4e10mr16856206a91.43.1798565222926;
        Tue, 29 Dec 2026 09:27:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bba7124178sm7901950a91.3.2026.12.29.09.27.02
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so11594361eec.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565221; x=1799170021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=IfMfT/jHRkLcxV9mzjo5Ht5BCpn9oMCmoFhrlv8aXPPpovuXa2oI+i1pJSFlbLV7U3
         AGh+MPfIwvFL1deTshORdY3Lz4C4o35C9JPDDILhMk+57pBeKTjVg2PiW3GLQnw8g5cF
         uP8sREHOIsS4swF1flZdgy+dKPL0eup5ONEU0=
X-Forwarded-Encrypted: i=1; AL+hErEYI8UXxatKag+h/E4kZVcWWPg+ykSwAaLN0c28XZE002rW3FU6VxJCvB6YYYWgyQgwp/g5tQ5iop0=@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965900eec.8.1798565221195;
        Tue, 29 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965856eec.8.1798565220553;
        Tue, 29 Dec 2026 09:27:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm89665563c88.3.2026.12.29.09.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:59 -0800 (PST)
Message-ID: <6a398b0d-58ba-40af-ac43-e1a46348ccac@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:55 -0800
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
Subject: Re: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-6-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-6-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the clock table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

