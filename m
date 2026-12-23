Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042104;
	b=Zde8iJIwOWeVDmGVal3oCwED0i0upY6iyuZ0sIUA88S4MTAIHXqQFHEghH+B7LqfMzV3
	 a0TG2wVDdnzjr9EyvdnMpLUT2xxbNqS/qWwPamDG56b/D5sNfV+SK1Du/JTtky0SijU19
	 Uc94krQi28e+v8ZV7fhXIz16q24LOes5JiX6ms4aRXG9FzAdwB1YSuxCVKIjPieW3YMZH
	 bmetjl5y0KFMPstOK0pgbkAM7rSDCAbRGD6mko2/Zr3x3/r3YMIMYnZc3Wsu3Hf//uDaB
	 AF92AocBKg3+i4q+hJNJFAmNAMyAGe7SU2/m7MLrf4+2yklAItXNOam5QAKnyxnFW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042104;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=DwV2RDTxODvGr5CoIaN4BVX4AUFnYIjtMPaPCD1mxPY=;
	b=BxfIrHQff9OiglHafzO2Kot/12qGlRzlXB3IZNJW9jnswH8urnbrLFmZboKwl81awHAa
	 DEpI06eWtZ12G5Y53U7DmNpc65Yg0YpYS8VlylAUIX/FjTMv0i4ddmuJQo/b3yNyBuvdi
	 SxHhqmxcf7q5kkRkazNylAIF+GA9CNFivGrY9oHmmeD1DhcoRzs4RUEorxF35fwcagcMO
	 t/or4EM9XJBE+dv6m5Ae2ov0n+nz4/0OYBaEHyKGanIjlOiAH5zwEpyHYskZjm+idd55N
	 fP9sm+TMo18wDJF2A3AYQEx6sOilXGEDehwsgahqmC+T+5Jie5voDiKXNsBEhkpyy0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=h1VF5HJd;
	arc=none smtp.remote-ip=62.149.158.147
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDAE606A687
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 16:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDAE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=h1VF5HJd
Received: from [192.168.0.184] ([151.47.158.112])
	by Aruba SMTP with ESMTPSA
	id gOt3xeDp7hnl0gOt3xtnJf; Wed, 23 Dec 2026 17:08:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798042102; bh=GAcePEEvVRKmxgGJV62Kdwoi4vhCrrwzIpFU20cmaiQ=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=h1VF5HJdUeD8+b0CJ6qT3mBDUUaA7gnw5a6biOzZzhlV2eL64pzwQfezAcoi2Ro0L
	 QzdccLsgvbtcO+zD18K63GGl1K3UPPC5MDDNv+dUPqzRejOWrR837HqwqYWKPsJnas
	 bnH0PcVKe/zxyDK77t929xNIho+EYLG6GKvjFbb+mGCJNnmiPpV7IY4t4PROEPEWep
	 yHCAE5ISV6f/zTgX9GeeO2rXjGl+ZKODSDNIdX8Soe/E2azhEiEj+100xQhLAlppte
	 fpk3Ubeb7GD089blNe0UdYYhfV84ColYz0nYp/ULe5dBzrrzGRqVvRpA/dvUknudAq
	 apUVMP3X1PVwA==
Message-ID: <782ae839-7a4f-408c-9190-2a16d98f86cb@enneenne.com>
Date: Wed, 23 Dec 2026 17:08:20 +0100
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
Subject: Re: [PATCH 3/4] pps: generators: move TIO ownership to auxiliary
 parent
Content-Language: en-US
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-4-khai.wen.tan@linux.intel.com>
 <19d9f2fb-d957-4258-8dcc-b39fc485ebcb@enneenne.com>
 <28c7a4c6-c01e-4a67-9a57-bf8ad329c4ec@linux.intel.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <28c7a4c6-c01e-4a67-9a57-bf8ad329c4ec@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfEKydEFAMctpzTuCyTvMTvLm0XBR7lZMF7jV3nB7oBQ/TGqSWuzJkQRgtHMlcvdxlgSH7YETqYm0PNqbmt6UjWs5UctTLf1BrMcZeccIiX5aRMhd6/lH
 fXrpshd6LST3DZwkTxhxd+fnqLQtoh/RtvE7Yh0jp3MsYrU66faaIVo5OmYrKFwu7N5U8hS0LZRCzigN7isuWLZOecEYFLCb3fPQYyS3QOCczGq44myZ6+qf
 wWlvkYrLqryx/pD5C0I8l/WwgTqIUM29/5m3oOhciN3LFD+m586sWe4Pq6od5gS2BomdVXg8PeDSIk3Cog53ALtKnHceF2a2McSU8WDQa/91tZCXEhseAnGo
 6Xin+a6K2bXXITkokKmW5nyr4vKn9pnK1DOuhAX+QRUVfiYmsLfOp9zmkKFpUrKANkI+e+oESM+63LXe6/rFzp/RygDEbwgwjwfHPCEYmAIS6TZ9gXFt/mkI
 qjonthBq+ZQavtrGc9Ee7eIe/d9+R5TnB2INFg5A6GWOsc3vnHv7qvvet2+l73Ect/NVLOazZp8QKwBPXnKqEcd+EoOm58gBmeG/Plcgbnn9qYK6AM8fbEzR
 VzjPOCwq7FksPhKFPeDTkeQM

On 23/12/2026 09:43, KhaiWenTan wrote:
> Will be removing driver_manages_enabled and all direct accesses to pps_gen->enabled from the TIO driver, leaving the generator core as its sole owner.

Good. Can you do it in a separate patch before this one, maybe in the
fixes series since the race is already there today? So this patch holds
only the move.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
