Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565333;
	b=5ktOEyg4lnoHtJGSLu1+3JLnEEkDCtT6aTj4x+M4MEk3Q6t45++5sljrO/XLHN02Yi5U
	 98DjTk++hU2x/yJzHuVP0TVQi2+PD7jdDBUFKP67OiHWKxyCLN3jlyXx1U09RMslGPcuv
	 kZTqGT2jgTdQJ0rrNqcvIBNaaaOIh7slnmNBctfVBs6owJ/lIC+pRjTbXLqxK+/3eXMAi
	 uQBvxlckK5AMI2EH8ydHDCKLF2vSLeEm961XDP/BMydy1+QH/NLQnHKu+/zTjbIjKBbg5
	 MBwPyrDzQmVhprKD6KN9iZlEePJfyuzs9ywnzNCDjhr0h4D4MJNOYMckp8+nMIGn9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=H1leqW/EzUYZdzZ9AHsVgG9+3G8QKBW1xKI5gC1LdNKYZSQqxVDR5BlrSsewJrTU9Km7
	 7dyYWF4d0txP97SJ1ID2D8IlWfaudMh0mitIJgWfGyDfU7QcXfEunxjFCKSJnSq7SoCPZ
	 mwqbokul2kn2ere5be7s2T37km6yPxF4BzyxuNM9JYbJXVuPX4ZCfUCa1f2eSC7aqSvtD
	 /gOQuhOa1nEk2N7ZOS8e7JxcW4wccde0ymRkUZFDK54Hs1lsY0A+Onc1eirLVyVM2ZIRL
	 z33QdHtnj4AQqyMNWsgoz2cPlqAHVDLBJWYdzCorwlMhOJUDGfuugirQli9yaFU5yLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96338606A685
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96338606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso3135510a91.3
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=DZDd79M8dSCDB/LJPFxrtDD839AAotPcG4AM09lctj+5V8+5w/eU+3T7xWTC5Jou0s
         BRbYpSuje0o29E75OxcatVeP41SjS8RGk9+3jPfNt9aPPS1dnjf+VN8VENef2yzGo3Vo
         2CrAZUUrAtkFyuKkjjJ81DxNFUUSVG+GQrU1N+F/yNq7LDty9dgoMD7xBw//S756RxDl
         K8h1F1O3kCfKlTnNPiBz2+Jjj3rh34qF2LDyh93uSGUN9iMSdO+8wbOnb8JBYsd4AEPM
         hosSK+zkxkRKFysGQjFoDaBe2k49IS7dzV5Hem/7jDO2sjRumfL644/7nuFtNS3Q2Esi
         3TQg==
X-Forwarded-Encrypted: i=1; AL+hErHmYh6BYzi7pd7jo4emZ4ICShDWzUOGIIqTGYq5GKyoYOGb0bBMBqr3kMg1tUQoIkjQh68YK6dRelQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOabQrSJYwZIvZpj73Y2U/zuNrDZucxjIZRYoXyA+gPPFstUh5
	wlvkn+5UHVmGGSCHPV4SN8hq8SFdGBC4/NgDz4NC0mAeKyZ8xuFvdsP4ZbFiSXvGxH0vqIMv2z0
	V2J3SFJJRbYru8aSqPbcohN0tpLmMfFavJ4fr1Rbswk/bUqzZyTAWoKe+5Tp0FyGG8hacsR1ZB4
	XVRIkiUkLXgQKtJidd2vu7ZqpxjhWrCPMirkdH0KpBYe5++Hh7mQRjg5Two92Nq7KYeLbAk8SoJ
	QsHtd9IARvR4YIpA5d0
X-Gm-Gg: AZFdTZeTNWkemu48YBKsVbFcKHPv5UEVc0FHt3YYNkXwnjhjSRcpcmEKy/A2jOD26tm
	UntEUE6t7eSyTZGepPWK3kHOFNotaRYRUm86t5zqEt4yMbQlQJy2oSeSCGwKVPXb4B8KcFhe7xe
	c4uCkioSbNdF7s2ga3LGWGN7VoMyyrrg+d2A1Et+9Ec+CWJZXC+3nLEqQkWZUyVMWF+GthDUXBe
	rORxNznSs4f2QC2R4S+TJ0p8Hbnr6IssiXmJdPjtwmLCvUzFeivEP5zoabF0GKx6HhLsS9O45lV
	qHVJ/7SbRSG29SM435ebM6c7zPtBPmZ9PIWu4akItj0zsdzzSArsvsSf7z6H9iX8tcXD9/m7wy+
	uTDEmVKRYpj2rX7aM6iVUMl1YiBzR2A1oSLxad5acWj1RK+H4LrnnTRl8Bn5BkCcICLxkqMMCEj
	/q4CWXd3U5dXtTH1oCCUIZnsCV7EhftMtG0YUmGe8aq7CH6kge
X-Received: by 2002:a17:90b:2807:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3bbbb0e7eb1mr16224731a91.15.1798565331963;
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm17249569a91.6.2026.12.29.09.28.51
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so495227eec.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=A7JTLsXkCdxLQy/PPYnbQuEo9osGjjF/Gp0gsKtFPQriCTMB0DQUZAdkZAubzQ2ghW
         7lkVigBYmYhCFzCq2DCNn2XIYdfcmZ3RN90+3/th1JAKpXpqqiH6KorAenCozE1H0Eoi
         5iNGv4lee+Y3i8zX4Kg1S0iyGsj8D2abi0FzI=
X-Forwarded-Encrypted: i=1; AL+hErGkwyEbiyoVvhNbY3k4Ts1NNebvApX0oLljLLZQka19PcuE0OhAfzz4hspgXmic7mP2ddLGXxyxZK4=@vger.kernel.org
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533774eec.10.1798565330009;
        Tue, 29 Dec 2026 09:28:50 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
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
 <20261224073316.285601-8-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

