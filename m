Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565203;
	b=T/CO50mPDgma0UxZl68BmAevi9NqsNePSEyZGd7A+o+GliETREM0pvi2uP11MFU+0/RM
	 qC+v0rg1TrOUCgbc7+TWah8ArMzSBNw5BTEvZDZLQHRcs4Z4hCUFeb5Ll/ky+48em8gDo
	 FgfIK46CEn1rv/gcXKsGVROiv32NNIZdFJxry9YN92UkHi/R5sx7n5LcARJSf0oIWpJuF
	 +r61I8QZKc46GrSsijJAWD/gU8yI1ZrAxb3KGyLMa4mmEgf1VLItzGKm0piMkzSQPmui9
	 Qh41EdO0ZHyDlC/ia2h+JifiFxZMfwyCR8dYcLPA3I7pOm4r7yKT8Ltm+9VmIgDUmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
	b=TFSArNaQnP8ryDxuSFzgFL7k23xVx2NbUe6yYl8kJ/lHDuFoufE0+cQ4LK/jDEOFO10/
	 Z/DWAZ6pvDhanPgp4j0iaRqEJY1kKx7KY0iNw+WpmGmp9hruop8JsO1lqQGOpMvWTIr8x
	 uinnvavT9Sq+jWsB4T7mPt3TnO9U6dVC4K829KIrSySkk8dSEXkpexh1KA+A+7y/M35Rj
	 mFunqrnRlgC3gadPfUXDPG328Vp2gfexQGubIXZiHkXV93UAfAQ6Tze09xkMXCtlR4B5w
	 KFvHISvFaR3j2EewF2bwONpKY95mTwerrcH5QngvLw4uA36CcSBzKQdjdtRy6T67QPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F0606A699
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68F0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2537324a91.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=FaBgJauir5Qr1+fm6HloZuP0yYoMEIeiYIy1PnFJpF5278QzCWtcWbqG+InOSXIGjt
         +9pNPsk45UuY1XUHVQznAbg3bUU4t5TuapXHsQzbcQux08Ub7pz1j/Xt6H2hX6nM1IVA
         d2GocsGM2zzB+7FfG13lo+nbta4QaLze2x3uqRE3gnNuFho8R7Z5EeZ9EyHRiWbvRL+8
         4GgDGhP3jvF88b3WuTM529d2OeDOLrdlk8tGYV3FDHDB4JmH2XiPDmoWck2PtCVio4tF
         CQp/YWGO6+0lcpPgrRvDIbcNWzfA6fCdWtGEKCv83SP/ggcb9jDJJqKUsC8mgVxQgWVy
         XNQQ==
X-Forwarded-Encrypted: i=1; AL+hErFCeFhZHAoo0ID+T4kkPcBHaG1y/MMKtcIpi8eJlj+0qmRYQ4G0YNbOhD26VW/FicdGMiOOezzwWSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb+njFi3fcq7JskUeRtglJs+OhpN7d3nWnwnd6/S2Muv3hwzGW
	yH1YuMijFgBA0ghEEBXDcUb4wTJPV2hkhe2FP6m/5cmBMPnx9p4ls8ip79rugHCm03QzFZioko6
	Hz0kY7hYGDfJw1anMZRs/Y/+hNgF1cwzwrDlxOlq8bAzeeqAfMsoSb/nLFzTKRjShO0GaI8vdtl
	FyRcIZN+m9MIgGw5Rm2fK6AVoKDnHj9RJuNq46EFT26TAKbgMIa/ELMvu9Wpl6En0ldmeeGDehs
	VWULZwhL3k65NV+xsFy
X-Gm-Gg: AZFdTZehqBE0EkdH/4vtEEkdpw7/eD50sVTLZdGIwUWLschmSgymiW55oaqpKHCmdqx
	Q/WS3mSNRl6Pxu4BxxVTk8jqw49JVIkwvj+cDQWD27bDiawy4cHuwqLbvW8QBY3Q4MlmryIUhHm
	DRnwLAtKKVJh7T5ydf/mvxh1WrgrZiCW9xnjYI8Cc6v2P6twMPVxG0HkQN5qHS/D90xwUDc3Vut
	Nk+KFwWX5dCmQLaHDYRhJp+pjnQZP9cQc9J+eTGr1qnnIpJbIZSZVyzxx9iBVV9Bads8Xa7hbDP
	nX082gy3hJ5jjY0lJDokXGk+zwkOqKJ2zjwkH5eArJIsSXI+3gCLTUwDkIgwZ39rk6B7uv7OXUn
	bX499nRzSJ5/Gw7tA38eMfx1HfQrbdfqwTi58JmbV15brXj1j8dKQY8dek3kibmkoXdtKSy1e39
	oOTP3KdBTxdxHyzDT4uIAlrYTP5zBtF+MEQdx2mimX/9+3c+iT
X-Received: by 2002:a17:90a:38a5:b0:3bb:c083:e817 with SMTP id 98e67ed59e1d1-3bbc083eae3mr13708145a91.50.1798565198921;
        Tue, 29 Dec 2026 09:26:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbed7689f8sm14476169a91.2.2026.12.29.09.26.38
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370603eec.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=ECR9N0ImyDvO0b/NJchnm1dv0cYwVx8DId5ecOdZsDQclD5JF79cDrbgOF8nKA6qZi
         h5CdLEFGGrCl9Iwk+xt6pKPW4StOc8TXHA+GN8EB05K/32ORaMtmS9CgTkpzlENeLbAl
         5M8KC9MHVucXENRyp9KGx2Tw8bp9HD3fWlue0=
X-Forwarded-Encrypted: i=1; AL+hErH/A0pcpJmNZOIhxp3MoEr5w6KwB55UWEF+mz9IpS1O/08dnrU3B4Ep7pDxbYxO6qKwcJ5yPb+VgTk=@vger.kernel.org
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378787eec.0.1798565197329;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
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
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-5-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

