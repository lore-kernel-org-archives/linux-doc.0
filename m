Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565089;
	b=Tz1YKr3N1AXhMqiTMVNvhZwouw2Icex5SMvM6weie+Ov3RzkPE5d/9BDlW/GdDTZNeSq
	 zHW8nyjRXJYBMywYFyGTywk422mg73xRwTxcRcMQvR669ITlj997QI+tZeXOmtyT3J1qw
	 wf4iQqJeAvWwl4As6KV4ojmhSSaLJh43Y8z+VwB0Jo422ckkkP0Hnyx+aWHfnQV8lLl9F
	 yoW2+HUcyfG0+01lg5AiV9nYWGwZuTnnfNahavDonNdwr9pVTuCitO0WvcpxDmU72sEI8
	 2W3CJRV7cnBNVXq3SDIueaLuBrkPE437L6TZaoFdTOZrmMe7NsY1iLQdvw74NasfjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565089;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
	b=vs2Zv5rf28V/OnwuHOaDRVP9vIieFxLNRKL39rrNZuf0M60Goz85QtULU1O5qZIO2zJV
	 AzasfACIE6jD6IGKBxbrOF8Sasdf5v7KmOiaPYWNWWNwQEtYvELIKkgl74aG8jPim3GKd
	 yMLwmlkD/OeftUtuytqWw+6OwLY7GLuUXxkj2arT8yYw8R225uDLiAirbeobCM6A7Ym9M
	 pTw7tNAKSwnPyqqI3NUbVl5RH1QXztivsywVz/I8jSvhB/1U+JI0nZFnqTU5l3bVPkPba
	 Q5bed6BotBPUOsQQ3qWuwMeyb/DrsCJmAOJlwsL7EOMNGXeD+HLL2Pw/2kdX3w0IOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FOSgi8eb;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BFF606A686
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BFF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FOSgi8eb
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f59f770a06so36333945ad.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565089; x=1799169889;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=whg7ovcFU98UFUJ6kWGt3ClzV1Du1uwlU1CVRS8z/kQqyC8qefcIh9LhqBNCjdPEPl
         Ks1pVt4ZEYkR7j7shlhreyUCkdKdfY3JKxKRaWbWBcBqu2Q9GM8lW4oOIvpXAmfjp1TC
         dtcwkUD4XMPlfhHL3j12htsHZgbDFMU6wpqir7EHSv2fBmCtzhOZzQxT4L/MgXIveTOF
         hAa5ryeVmSs30G9RXLxthrLqpL6LyIuf5e+rJz/kKdzk0NTwJdyL7mh66wObEUjdZIWI
         nGMqsz2Nd8Igc/GplaiYjJiqCIQ0KsfBLP6wIcbgfXlzI4ttgqQvEkrLgM4V7ud/Rm25
         YhKg==
X-Forwarded-Encrypted: i=1; AL+hErFD9ubIn2sIG4Ju/wvWmOwwb6tbxJH69ll8UxBo+PQxQZs+AzBWJL9Q8bX+D4mbDOlNPXx1y9iVJYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnDrMoNK7pPluU0iPY7yIeZg8rVvsxuY3F8T7xObEmsoXEtfOf
	LNd3iU5AVfxjFMjsYvxhZuuIPxrK+77iP3387KI4LV7F2MoHEvzWT7E4c3n49kZzVK5pA3fQ/59
	puc/dc4f2l7Gb3nKtZ/bs/3R7Ntdk3vAHWxzxQp7G9xMKwpll0KavvuNrTQWPODidJMteVjDBhf
	8k/TqoK4W39HdhKVGBu+PO+cginxy9i0394Xnlf7M15gVt/iOnkoo0N5oiGoaL2ICJcCoob0VW+
	eT3oPWrUctb6gn080Sw
X-Gm-Gg: AZFdTZdE0tBXBYpOcVbAZiCTa96UqGaVS6/dmTWNqaCpRROMLWBJM9JQcFbD/tM1JSU
	tDs57uwCG/ofxgue81mzPo7umGxqZh5Q03PRKZaziCyF542WHy6TQ5vSV6k+6ib6J58zLy1ByfO
	q+1JxaURndrnd5Q9StGKq7nAHEb+jUCWmlv3OTJoK3SE0FtbgjDmpPNsVMgvJJCi8YFbRZOCzn9
	BzHeMFoazKZAreQE5L0ISKi/0sfWmswKwzrvhOPlCeNhtl//3hqAWUepxUNpOhRDZu3t2NiC6KO
	4ZEZVMMPhBqdiocq7ZgF1NbJ3exWmyC0ihq8+Bc9hxZWimWgbA51xsqJngbREqfuuqelQ0Kf2Qn
	pfq95X3sOmvrMRv4vS00H88P3rCI6bq7M/dxqc9xTA79ks7znJv/ZlNDdY91z63uRb4v+b1GNYs
	2mAXzbmBIG+2lz8q36O0m7SfmNFExjbHmMncspGlvHKDpPok9l6SpjIQ==
X-Received: by 2002:a17:902:e545:b0:2f7:4a19:f48e with SMTP id d9443c01a7336-2f77215fcd0mr187189195ad.56.1798565088599;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a2084a6sm12192085ad.33.2026.12.29.09.24.48
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so11591095eec.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565087; x=1799169887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=FOSgi8eblo0lTncpCqavd3AvcOeFnKjoz+oG0Iuzc+XjFPy5f6Yz23ZC+g1KRFaInd
         O6BELHMcdXL7TXR4pkM2xvGZwDVQCXcZXirHXT7oGiUsNIsqSd4I7FZDzqa7vtu8Tz6h
         XQDq8TTFwE/bxT35MPJhYvgnOW4yojQJg/+oE=
X-Forwarded-Encrypted: i=1; AL+hErG8L1edGa56oPfkS2whGr+MwY8Rdzn9z5M4jp/rzVYTvq+GzYmwz63x8y1cBjjFE4+owwHU+OnLqus=@vger.kernel.org
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032241c88.0.1798565086714;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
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
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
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
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

