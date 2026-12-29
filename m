Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565111;
	b=SnDLV6mnFp6d8E8rZw6sOYKG+MNzDQg16k7ZVCmKgZ/3GsdLqq8S+li6A9s/jEOHxkHM
	 ADWCCV52r4UezQzQxd0WsZ9AQ4ldY2vV4/6TxpdJ3F8Qpi4MkzCoIH11kNs1qrBN0zSpV
	 LMDOV9ynj0b7jC6ojfjuZ6forsAI+yShsIAH+Z/sJSxEddQPmWpwSSDkqmaOCj/Cc4CCc
	 1WYDPExb8xz1ReK/1u0hQmLwM/v2nc05hc//qU0XzN5D5okddRBOa3q7CFH5mIksLXyCi
	 z3lSGfLB5C5tby4ES0Xvk/THOYwTFJOlyvztibz7RoCktA5140EqtHnID5DQKAGItiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565111;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
	b=LGfR6vK3imLYB3c9nOG3c1cgJ30SVZ/2Hl+rWxvKp3VUj6Pw+8wpRXFw9EhKAUgWKSkL
	 xlV6zcFW3cRnpMUEpckltBpfGgjFXtyT+6vWQ9fznHO2JglJoaiMtV92WWlkS2OCfKjUG
	 +djAJoIQLjRoCkHKUt8K0L5M8Cggs+RdZ/RnF4OFgLzZrzSeg4r/Clkj8w0t4JBYAWFTa
	 ybgWne3LkzyOd8ZVal+N9loD6GiowsqOtuCb/MtggLRKguLHAMmTjBCRuabcHEjuALCBZ
	 jp26q5vAA8hruf8NqWMw4hsz/UBwn9M1E03fJnarr4c+KVIInET8Rd3fdwmKnYPO7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C860E606A683
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C860E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CnHcb3gm
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-7324cbf4783so3856649eaf.2
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:25:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565110; x=1799169910;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=zovHTvBvqOzBdETOaOechLBpjFXsj0p5fOeYqJAVq4mlV6Sz0NBx9uzot+iyl5aYeo
         xezTZ7Eu4cLtfEzIfwYKE3VwYccVe9Fm54Y7yA6nmDPuaE8MqiZ6dtNjth/FAyNyVOfl
         plIzuwrKW6DAsJIEOaf9+ajajP7H9/6RyxlmFQJuokJSHntRamj0EcNaIkXVn+cVfdty
         nFk61Hmv9UoFUHKGWU6M3nTGPLN2rN9iTPqHlLoUiwNX288KlKZrxh7X4sDbBQEhnd3h
         bXNFL6lvTNfUITys54rGfh/u0UIQti/PQfsUnfsgMExT9gcw+6LxaFKEmL2IjWcGrG1+
         CHoA==
X-Forwarded-Encrypted: i=1; AL+hErErkNd8eCCx22Y6sVmuRjGHyKZTP5QSkbXsiEaYNYVuczAABHCk91FfEJ+XEd0eoCCTFT5LuaZobGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3FxPfKa3qEd3Lb1VdbfEfTMr4reFru6CQ2PIolSlWB6VlGKL0
	wi3LQI30jC8gTW+3Bm9JgFCYHk2xI2vbalBvKTjqFKnt0JBxyuv0H2QevK0LLbIQwj38Bt0QGT7
	IsvAU2XaTwx4eZjMERtVIvxayF9lucIa1PPtzFUyCEpQMnU68OELLJiv9+hd5rincw8wH8Onmgl
	eU27OhL/IrGQgteymn0g1s2vZKFpas87i9TXKIGa3duiN1XYJMjgGEGgcbmN5OCe5lbJLqQszJa
	mzd8XSTb2rvBFA7Yj15
X-Gm-Gg: AZFdTZdx2/X6mtcKsbVGZgRoMD6AA5eusfdLPzVpF2wrGPwePQlkY0i5y8N0qoKXVzj
	Qv/4rtlpQpGGOqHaCRo0jbZf7bpnEAg1cakLsrB74H45DEfgD8E8Ia0v4je/e4G+K+TK3YbkpPR
	gmVWCpgUMl4ISjLa4TZI4NS7+Tae3c7OSglC5/xIkX0VT7HJWUuGaKL6gyVyjqkvPxpnYIHm0KD
	+q7HJHAOH5ZKGq05h8p0Be4oTIFHwv4uAm8fs95dws+Uoy4jePiWzkTYWMxCYuXVynjF8Vjxmuu
	ZdXCick6DP3PkMbeT+KzJHPZ/ISaga28OkGK27qKwQYPmrTM1dwaS99ZyAlE0p275NF8abbLxLp
	S56GEuSXLUBd1gJpjtg60rV01HiE4MoUpOsbuhF5rTD3Nme2KJCS7JUjztr6e3iWSiije6ukRiv
	BtqiiOCQ9aKW/w6Z4RazcHTbLL2Il4iHQZAZwQRgnjbhClCN4Q
X-Received: by 2002:a05:6820:2d49:b0:71b:1324:ce3 with SMTP id 006d021491bc7-73abcd62946mr18080210eaf.12.1798565109658;
        Tue, 29 Dec 2026 09:25:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e68c929c4sm725196eaf.32.2026.12.29.09.25.08
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso9103459eec.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=CnHcb3gmyb4en3FzexK47km+Ff2r8pBP+4qcTx1FBrnUxSDDtPoE0Z+RzFiLEwfBpw
         aX6h6j4bzX9I2c/i5UZ7cmCzAi6Yo2oNDUWWlycc+SyFTfNvmtNhEF+JRSF2ZqXqxMWm
         7MVQcO+AhN/14/0ZLE2rSYdgbvuSiSn1EUGTU=
X-Forwarded-Encrypted: i=1; AL+hErHbl7soX5QBcBhAqJHoRJApkXWo/epUUXms5gMmG0YVbuNOhr1cPsk8wRNGBI8pSLVfToEbQjOmhO0=@vger.kernel.org
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424187eec.0.1798565107071;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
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
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-3-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

