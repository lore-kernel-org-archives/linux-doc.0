Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043168;
	b=jSl9ZNuHx9JCSAHqJCkGcqbgOaGjHbnvZ2WWWjAX44NxFhGjsWBS2R1Ddtn7CoFjyyQ2
	 qYKLlda0Fg6HW11TpiawCFVquHp1+VyXP8r36TxjkHHbe/2Aux+5OLklkSCtmVmpuOGxN
	 8nHyc1deG3e+m16s6qL1Q+iJx2iXhWus6uhK7sB9sAB0CBZ+le4GQLBf20blLmAiEOzdI
	 2gSwMuGE4VXNZ1qM0IK3PiB+ZXJHvtYWeAoUaXmy2MMIA1Iz4il2qP2wo/e0c2hG2tcZ5
	 14s6UeSXv7Y2mXzc0tdCIRueeUPru3CGmx2TYmr53foiHf26ryLXXZ7MbxGj3gbWzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043168;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pq2lYi4U6pt2vl1rS2uolYspDBhl1EdlSQWMSEHwpUo=;
	b=CJTIoZpT6gAaQZhPTCX9b7nqoSs8cDMLlIfd2Gi6RVgGppVLM2d8HOnDsbssQa1VmNUK
	 OefxlUNk4ayq9ILPJPoW+VmB609hTod9dU3cDcIhixFOUci1R6a+y7RjJygexZoBlzgnk
	 Z6pPwcjh8a9IsJqyRo+Hb+yvFMH1ptiIiHUD++B/x6MMKRlrDUXZkq6/ADxYuPLQTOkG1
	 2gokwLypbGMZiIvVrG+MTlNAD9qFt+n8V0mxugghsjGy5Zt3zlmtnedfbmGMJ16L3TOM5
	 oAPFUZSWpLjXSsfZiK086buPfVA1rhqRjZF8jOsQIVCH8bBnruR0rMrLevr8TvybzdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="F7q0Ee/c";
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4A0606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F7q0Ee/c
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LX2w85Ulu1DfO1mXRjASV5h/8SFM8VaTSub5yQyjmdQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796043165; v=1; x=1796647965;
 b=F7q0Ee/cOcu82dFJUy+Jg7oz64i5AFxDI9bj42DA4QmQTvRyFmlOOk7UgZwCaem8l4eoRRr+
 k4UHcAowx80PiVbOQNKDjdrvofNucoi67DmmHVDifmYyLIc8pZkqMUthuXeMR+0ye+JnsvGlbBP
 wVp5pnEUEisy1dzMg1NGaVbk=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a23e36a2055bd6c;
	Mon, 30 Nov 2026 12:52:45 +0000
X-Mizu-Trace-ID: 4a23e36a2055bd6c
X-Migadu-Flow: FLOW_OUT
Message-ID: <5e726ea9-fa74-4317-ada4-b8e4e6ca7801@linux.dev>
Date: Mon, 30 Nov 2026 20:52:35 +0800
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
Subject: Re: [PATCH v3 0/2] Add RCU docs Chinese translation
To: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn, wy@wyuan.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 paulmck@kernel.org, linux-doc@vger.kernel.org, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
From: Bruce Song <xiongwei.song@linux.dev>
In-Reply-To: <20261126132802.6627-1-xiongwei.song@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Experts,

Could you please review v3? If everything is good for you, please 
consider merging this series.

Regards,
Xiongwei

On 11/26/2026 9:27 PM, xiongwei.song@linux.dev wrote:
> From: Xiongwei Song <xiongwei.song@linux.dev>
> 
> Changes in v3:
> 	- Some translation improvements.
> 	- Deleted unused label.
> 	- Fixed indentation warnings.
> 
> Changes in v2:
> 	- Fixed build warnings and errors for both RCU/index.rst and RCU/whatisRCU.rst.
> 	https://lore.kernel.org/all/20261118131636.5131-1-xiongwei.song@linux.dev/
> 
> v1:
> 	https://lore.kernel.org/linux-doc/20261113013054.5662-1-xiongwei.song@linux.dev/
> 
> The following 2 patches are adding RCU docs Chinese translation for the first
> time.
> 
> Currently, RCU is not listed in TODOList in subsystem-apis.rst. I propose
> adding it.
> 
> Thank you
> 
> Xiongwei Song (2):
>    docs/zh_CN: Add RCU/index.rst translation
>    docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation
> 
>   .../translations/zh_CN/RCU/index.rst          |   50 +
>   .../translations/zh_CN/RCU/whatisRCU.rst      | 1218 +++++++++++++++++
>   .../translations/zh_CN/subsystem-apis.rst     |    1 +
>   3 files changed, 1269 insertions(+)
>   create mode 100644 Documentation/translations/zh_CN/RCU/index.rst
>   create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst
> 

