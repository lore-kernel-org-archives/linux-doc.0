Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571647;
	b=YMHrRzrh4DBngYCDNEbA3zXMsJ/OT3C8Epda1Vz/efjZUi8A/jqaREl+pW8snVIaxB+S
	 gJivFMOv7s+hFY5dVUGEP6nQngUUMuyn+uAKXY8N8ZvpROHd3oO8b9rJh3D5fPLMMMq+p
	 BUR5esXKf7LM2zOGVPVoMwDa/hDwdrJPeys4C7PskzMUSNcyXoSyFxgAUsf+IFRehQQdu
	 RqW6l73x8Fb4G9fPEJsbVIcw9URblAp/9zzX9Z33X7K4FueOStr7XgTQZ6pzqZ0iY8kow
	 CSjR73/u0kNYa4M95v6/tjPqMvSR/3GiY0QClDADgLv9GFaUcN3CnixXtMH1+EprNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571647;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
	b=5PP76hzFHW1gonz0n5z8fn7KzcAVmSdtwh9/Mfm/mVvSS63WoQYzTORKHVv1RnEVW34u
	 C0CJRj3ndHR1LnIKydi7uN4d17O1ke3KcpnhKrmiPOMsQReNbnFhlQTFp/Oi/GYdiiD7Q
	 HQst/nEJN6FQvp2MBCZHHlfq1EyUpeJNNw76+0rLD/L6/flTPL4kcQK3ie5nRpSR9s16Y
	 eEi+wpVYEF/T0mohL79meFGOBbBLsUodWaX6YoFIcnFwz6LuXiP4NvQaqy9pqMRxBgLu2
	 TNOfzVnjiKLhyYrJ9NvQ+9ICzmTU4OwPvI/D8TwNtj5Q0vzPUGkyrxJa8ipObPZY+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=apJpMNff;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF2C606A335
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 19:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=apJpMNff
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-55eafee7931so92883311cf.3
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 11:14:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571646; x=1799176446;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=oBj4NKDfgyChv0WSQfAxLmy6OntvZleMO/XbtIvD4NdJxXBRMcZ49iCepMucVOxb5W
         rDvWY/SqMAPVfxMhqQJ3jzvM21wk2SRAu63chC7DVq+UCHwz1ehkCzj2jQR5dqZ7aVuv
         vYedBjIvPRZzoCF/oW8Mu6g7QMbMgg6Cb/sRBmiykNopqSs3vDSa8HotLVw8RM4xgHvf
         QnE5g4BTQiAkVGcFBF/E98vKhZtpS4w3nFakm8U7VmsIbOslE5ki99447rXqRQECD4zH
         7GkvQ0MXqyAp3FYVnp3aJoTzw22+jPgcU5zjGPpP/Cfrcn2IezUsN++kYLVpeIeD9kl2
         aYFA==
X-Forwarded-Encrypted: i=1; AL+hErFAYc/JV3FPPFTrd/cSorY+Pk0txfwegjvtFCtlvqb94tTwbRetEgAy7IqVcN0fAp04vTrVsL7jxOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxJsj8DHCVbCPkUyxJgqx7v9Ycx5HN8gYE8FBslvZZ/tVygNE5
	bAka43Ab3SwoXsTbu7qggm6DRw7XoV8woVOLUwoooWTmbqGTF1wnzIaDq4iEhGLXGNoCjwhkOaH
	nNkZpoi2+ZRPfecWxoFfR7RrnmQ1MWfTQR3lE+mK4f4wvxvV7tosjW9fQDhqSfJcQGbyu5oaoF4
	bJIdFlr+iA0uKhBkpkrypXGPRHm8L51GhaRlZGAQaPljQeQHP5GFP/RgTiQ/eAB2RIBiQRNd8UA
	CaJ1AEw+4jsbPGZi21D
X-Gm-Gg: AZFdTZcT+pQJYJ8e7dUw3rmlZOtbVZJrGW96iMxlR/wcf18ufz1+j0BBsMdayfe5rzt
	dGFNM1hxQrArKloMEQTUnLo5w4x3z3YnAXxc+YULRHHg91MvVf57C3Tndpr5BGs3jT200l+FoXw
	zfgxrCQefyjeCO8N2EhqoswyVSooXNUQERhnpz6UKUYEIG0WlYIYosjMdMqlLy9Fmrg7bKfdtw+
	kGUNDtemK0q/uWtCdFMK+PTlySL0QZ0IY0z1hnr0wa0J6l95wenpLCLCLkhX1KxWnv7CV+qM926
	y0zWDHexIXVvVOVMgxj40ivyTh9Sbvn/j9wWjPOy/c8bVmg6MddPHPC4E9BYb8MsUWB1gD18Ano
	ZU57UcOlqXV3yHqA5+7S9i3klMBDvpmL7Ar2XmLb0tu9m0OZo91zyehcvAHW4g+Y+DKPKvA+ec3
	5zvbK+8Ue4W6KdhV3/DyLOTDeVdTG+hvPVsx0KhrKIHE8dn3GPAXWDGg==
X-Received: by 2002:a05:622a:8d0e:b0:560:73ed:280b with SMTP id d75a77b69052e-5608f4c3539mr319065981cf.16.1798571645601;
        Tue, 29 Dec 2026 11:14:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a659eeasm4564301cf.14.2026.12.29.11.14.05
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so3049182c88.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798571644; x=1799176444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=apJpMNffMM27qwKxLDIO+zoUL2WLUDyx/q7CLI11YzEsc9w/o898CDcuhhPeduZrmo
         KOr5xN1urLL0NjrrYgx3J2nOHc4dVjrGVPxutYhI5T/sLJgAEEfi42NRBHkAaZdzWdiG
         Z9EqTsAOjJXU70b1cN0V0L+znVWocpjruHK84=
X-Forwarded-Encrypted: i=1; AL+hErGFCPN00F2okH/sOLWzk/cA/4vAAk0maodDzt4YvJp3fEf2vW8X1UUCDH+FAbWjKH7rgXyis650/Yc=@vger.kernel.org
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547628c88.16.1798571644366;
        Tue, 29 Dec 2026 11:14:04 -0800 (PST)
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547602c88.16.1798571643661;
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm92265987c88.14.2026.12.29.11.14.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Message-ID: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
Date: Tue, 29 Dec 2026 11:13:59 -0800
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
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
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
In-Reply-To: <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 11/19/2026 11:02 AM, Sander Speetjens wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>

if we want to get this change through the hwmon tree, otherwise I am 
happy to take patch #1 through the Broadcom tree.
-- 
Florian

