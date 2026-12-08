Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690196;
	b=O7LAd0HGNpGKA9lVNXwCR8RoAyVpD1Vq5OvPghG5Mzsa2UK+UZIiaI1fSqc0TqjKOCu3
	 LouxffD9nCsZqaN0n/81ltoHLavfpZFfv6OMm/ToCaZh9o/3dFk19JA36IO0ShpsgFsS+
	 YZ7Mq1KMcuu9b96vfSD9BtOkcEN9KUNQ+DQQNBQpInkvA/o1ofXcRgRY2nwtT6Lw/r7+S
	 XY7yRBGsbIi1SzlDah5GukPefvqgdm3QXns05v22Yg7dhS2Rqp5oHvvPVob7Rik7lw/pI
	 VSfUnVvZZz7StxOwsSuB7BvfnYytAV3PSL0o8pMfZALJOOcnRcoNaTe1UxBTMS7sGfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
	b=qhqwOpDuXDy0eRLcFQJNbGum8YdfsLA2LvRLH1GzdRmJr8E2M7pKlj2NF6TjFH//Ya5k
	 pbSE69L+L0fWyaJq4uog0figEk4z/Xv2aBDElGUfEEnAjnWT3ZuU8aozniC+rmQz6WubM
	 m2p11CcOdftqAsEe0ov+/rNtFHos1Z/EsKfJ0scvVpc0TailNdq5JgGbpSB5t+MI7sAk+
	 D76LtpV2E0gw0025kxDQHzbz0t0IXNtfrXK0KnQ7T02+wrfV2edZDw6iSYhnnJqyPk3yP
	 s5fLvVe1r6kR+WzQemX34tFgD8AXPu9aYW/OSk1XyM07DtphDCtTS0dhPQJbXlkr92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EC1606A335
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 00:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82EC1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38431138772so5564714eec.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 16:36:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690195; x=1797294995;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=EAAu07e0hW1DewJlNVPqY/g78hJ31XmsWnKF6rnWYPiNA9mweVSaaO9YeqC/7o15T9
         rBOB40Dh/z2RDMWGQYBRV0dcxv1cnT8zPFWX61yzl3dlLuuDKruEnfrVitenvXPCBmSP
         umsE7PJOzMPdeoiZKGyRvgHFOD4w1QPdKPtwKAWuLnhpqkWH0qwd806DOqHHiwAY9dVU
         FS9mBDN/hg5bozwmbOoDAEJr85mZObebwAoKMrGuWIN3mAFaU6HpjzbUnMeIeR7MxfDC
         fD/Rfd99x+KQXisFhLKdwZpE66lLofCIrsoIARZu6KCmd2X/QvT5LunzvGexg2lQg+CI
         XjDQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ9jkcEQ77eavUMKBX+XzrJotfshPIbYKAPckkoMzldJeHqkaOga69tvBntFVVGnUeFB6qjgEL3xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SLbGuxChwS/slzfowt8Tr4tpgAxs+egm55NZviUbum5rM4P85
	GUvNzioBMWyewVJDPIMFqxqKx+lRGCMEKYT1KSuGGS7ULZ2LFB0SSw7wwEpZ4//mf2NkZvmaQxJ
	wHBoHDe5WtfQE/E+l7v2aRei3ASRtCy3o+HgrDm3BDs/Y5rm0yz3elOakHuFLB1NcFT4Q0decv6
	dQsyaXoBxRNrNpdVlbErZrGebnwQDvMUITVyl6NuocqDYLx36G4gy8EWy4HJhBE8NAGjcVgAeIx
	YZbp50BSWGYDjMPKCod
X-Gm-Gg: AZFdTZe0sA09CbICv9CdUntOCKstijqLIsboh8/nnAFIlTi7gSz2URlYXaWCj3crwRf
	jc1fBqTT8mwuXOLzrP4+ku4gEH/+p+hecZpiZs3x63dsaLpbMqAOZgBjADy4Sqxbcu88Uh9wEbi
	YAgh/JQnCpukjSFTHnadkPmU8Re4zngNAK29mkc1/g908CHQP7W024QooYhcF+OFmw1ROh5t0qD
	HrsXbei0R/5jbiFavL8qFwIY5VRAWjocHFEPu7fWziBt/lhGu4Iy3/f6UaSOADSp6zAzZg8XkZh
	coyxM7gu0tpJlJlt64I08ok9D+2GnsIVSJhESvRJPTb1Wgu/SJqiQyvUpLrnWCMfm8OEiwdI581
	bpGfoWwom/p3X1itekZ/Y2thvtBL4TsxlsRYWIVVOife0r4j9hcko3SKJVCKFqlqejvYabdN9Lq
	8+8KAPXPJnBa9rbVuP0smY0CqNdEPwhm9Yg6kcAIUv
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr13499166eec.41.1796690195221;
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875207ce05sm1832321eec.1.2026.12.07.16.36.34
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1090090b3a.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 16:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796690193; x=1797294993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=YCA4t+o4JnLCUms1skXNW37V53zlQ/b5g97X0/e6hZMkg3pu9PSY4Sqpwuj532vKwj
         A39X97WiFrFf7b8hXbyYQvwNOUgElJepkPupXMIWDyJ+G5w1tuqFKVAk1gpysL5v1R8Z
         54l9nq/OL3FwFh5G1n2mu/RXW4ukjAwFAtplk=
X-Forwarded-Encrypted: i=1; AL+hErEpL+HB6MiRwzMn8CJcFpsMGgmGBR9cb1el3NIvSG2SvSAFK2Mo9PZJP9xmf5PIwCXrEaC/9RbMOH0=@vger.kernel.org
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688278b3a.35.1796690193213;
        Mon, 07 Dec 2026 16:36:33 -0800 (PST)
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688249b3a.35.1796690192701;
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6859087b3a.12.2026.12.07.16.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Message-ID: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
Date: Mon, 7 Dec 2026 16:36:29 -0800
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
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Will Deacon <will@kernel.org>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Besar Wicaksono <bwicaksono@nvidia.com>,
 Ilkka Koskinen <ilkka@os.amperecomputing.com>,
 "moderated list:BROADCOM BCM5301X ARM ARCHITECTURE"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 "open list:ARM PMU PROFILING AND DEBUGGING"
 <linux-perf-users@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 10/30/26 10:11, Florian Fainelli wrote:
> Hi Will,
> 
> On 10/30/26 05:03, Will Deacon wrote:
>> Hi Florian,
>>
>> On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
>>> This patch series adds support for the BCM5301x PMUs which are AXI trace
>>> engines present in the chip.
>>
>> Do these replace/interact/support the series from Ian at:
>>
>> https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
>>
>> ?
> 
> This is a different piece of hardware, I was initially hoping we could 
> cover it using Ian's PMU driver for 2835/2711/2712 but it's really much 
> simpler and different on the BCM5301X SoCs. Thanks for checking though.

Will, anything I should be doing to get this moving forward? Thanks!
-- 
Florian
