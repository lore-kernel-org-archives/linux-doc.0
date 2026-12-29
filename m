Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565265;
	b=Hz2q1udIHxdgH+KIwXv2myzzvtNB44s7jXMRHhrFlFsV2Co4JoUftw14P0BjGsUGgr3v
	 4+BBKNhdF32tJio2qp37b98YcSHD3hnWvQTd3dFbfdTkCu6Ri6amJLec77gEfkr1XXHEY
	 tb1GrlApf1JRplGoh4A+9Z3pZ6Ft5p277w8sZWjw/srgrMZPOK+7L12QsBbDTZsvKUm3J
	 0NMFVfG9ny7ZppV3NKa6rkkwMKL2V82hMnh95+rN1dwL9/P1P5AzOawLjXVk8mlVrDVle
	 0KDaAo4GuTpm8BQYN7wU8qCOGY2Tkxg/HY6R/cJD1Y9rsLrYj9Y6gdZpGhsRJKAMCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
	b=Rg5phmW/kigjwDQ3Nr81oG/DAOPr0yHwVhAFbX9WDocBUaVynAu/VU/4zjl3JHPpQymN
	 IhNaVIFWdaOXrjTQOGRi/3+ls+nU/4IOU20Y4N3vzuCMJvMoHhDDdUJLdlnar4PTXcYlR
	 6OunpqLGDfkOlwpOh+TqU6aqQEOFPaSwmLZke+Qa60c+xK01BL/en6P1cox0wM9O41dbw
	 n0r/SKhxFXWc3hgOxNrguNOdP0qazpiCBiXQN/jWFlCUhx7/vHuyHMk/3xWCMzX5fN2PJ
	 MhtaIu9TJ1+OZEzD1XgPz92zQioWvbq9INnAl/GVcqX4z6ZXlJi/4ORyXlLdW766b+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096B6606A684
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096B6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hif1nXCx
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2141649a91.3
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565264; x=1799170064;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=WLGTx791kVUngpxMf881jyP5LnHqzLR3E1DdMZ8/iPKRuvsOt5/gkxo59ZRnijZTKK
         LWiUOaWxMgBi0aglSvGte5HrHL47XTz+7jDhiQIJFOcOfKpITA4WoO7sNkmQtqZBc+PR
         oBIsz9qpXpe9w6JPQ2xI2tEPvNk/igo0ejmfLL4eFqjobsIE4Q3VG1IAma9jFS2SEm2T
         4RFvXExN0V2dCdAeUqa2RIBhco43KA/Ep3t7MkXve1WXqK7N/J5stsRCI0B7Kxq2Ppca
         M6XqECtMq15HjNg+Zi/9KxwHKjw9t6OLkZhJPPHJhpkBcBFUAGnA7WWTU2DMAIQcNYsn
         +E3Q==
X-Forwarded-Encrypted: i=1; AL+hErGTNYXuDlLPE4QbqSc6gRawNINc8PqxzL7wtwyfMhriUG9E8+mjvJ11GM35thvoxNQC3K0kxZsOjEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEEBvXc59KIpM4y5fEAfBsWfhQftZxXzvLTet5FD8Kf1uEKtib
	UyyTRDNxDyTQpNhHO86Rp4kqhYmLU5gf3HbWKl0jTZz98226y4WO0W4WHRVR1WsOdxTnK0oSope
	jr6x4tvCO9G/IYChQFYSYfx/m7zstUgCIJG0ZVcGCz68qTn4Dlx8H/ldLAazc1yyYjSZu9DsS7E
	pe6g3WBY8zSt+CYkoTcTru+aLYBMMMKuK3KVD6s6qooj9J7CBOtR/traZgzCOY6fKe7PvUlPiHF
	Iy2oEb2nKOiOAFMOjJy
X-Gm-Gg: AZFdTZcPJ/mXAjOZOLKPBfjfz7oquUcH4/brThLghmHWlrS0ih19oKL83PPAlkdR/7B
	V+PGYaXxNNijTVz4hWEYKxPH0wMwEJhuw1MzIsOH3XJiwA8T6wAFLZ5zh3btGdQIJJIb7zI7LUc
	XA9e2yT7hSIvVgJ1KgMRdqY2qKFMU3g2LtGxOo5p5Wy4hZGgQvH7LmheWWNFsiDGN7TOuR+uaqS
	t61wLzPXnrbByUAVL/YY/KNo+sfA6n8NORdChnpXjzlACbzckhP4i5RqQfOgUILcbJ4blL8eH00
	6ZcfntqBAr3gQiO6deYGjTQZQ5eObNmdQWeM1ida8ZshGHE3YQthY7JcjtEBcDA/RKxN3Zq3vlA
	dm86Id4KPRBk8omJGFEOyPFdb5ewVP17Y8367vwuB078Q7wzP6JWcZe7IHH4J8LmpTFfDQx64y0
	d2khLeDuxcFXXRpHG/S0MWZR+iTT+GKauoGpsbCIGFK31yAUJs
X-Received: by 2002:a17:90a:6c89:b0:3bc:4d10:fbde with SMTP id 98e67ed59e1d1-3bc4d10fc3bmr5946939a91.5.1798565264249;
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc472005a8sm4649242a91.2.2026.12.29.09.27.43
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9174094eec.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565262; x=1799170062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=hif1nXCxIoXModHHc0kuc3IcxQvUV3c8UlRxTzuQ3CwlUlndQ1QgbrwNF/BWqWfdyw
         jgBapFofA2IvHgPcj+28Rz3m3XXpg/UpDPSRhkXKump0w024vhyy8Y3RRcwCH+lOAz1e
         zG5cYJKVBwmbaZBiDb0K29NTd7/Za3TzkIzjo=
X-Forwarded-Encrypted: i=1; AL+hErG7vhscAuTgI4VsSllxRo+qCaRtR2dzuVPvF9iZaem8uLwQkVG83dZ8SWt4f1F/C9ucWOT5RzRaGBo=@vger.kernel.org
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446877eec.28.1798565262233;
        Tue, 29 Dec 2026 09:27:42 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446821eec.28.1798565261491;
        Tue, 29 Dec 2026 09:27:41 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79041007eec.15.2026.12.29.09.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:40 -0800 (PST)
Message-ID: <a5443e01-c444-4437-ab02-729f94488006@broadcom.com>
Date: Tue, 29 Dec 2026 09:27:38 -0800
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
Subject: Re: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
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
 <20261224073316.285601-7-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the bus and device numbers to match data and
> add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

