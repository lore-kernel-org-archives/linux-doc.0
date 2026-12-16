Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434420;
	b=MW7BJg40T1Lpc/VXBVzxe9F9IOn5QWK+VI7WtN3J1rv5fTIIMGzOlK7tNKCOgazlQ8so
	 TbYZE2FL4P3d59icaNmzUjAvoZi1NDwjljVcWd3Vcc7U3XiB8GuGCtRdsrtk1zo7sHJAE
	 DyIcbcLvx862Lem3+N+GO8VtYo/dDabDNS+sa3e5EzYz1GnbDhJxurYyidfylSR8cM0QY
	 ECtH0xqtmff3H8BbXkA+bZPwudt1Ai63rip1B6fnYEteunyoEVRT3sqHJXmNsFaTYQWGs
	 K73B1ycRdUtiVyHglcJLk+RCmQ8OxDTzvWFQWikvgjgNQ72RNCQW4q8xr0cjyyiXtvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434420;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=mvx6wKgGh7yyNIrwiQm1PeldfQl9gyfSLm8s4DYZXBc=;
	b=P2WbVFIiBNbBAiGPJ7HxQrl/Qh9+EyVsouA1KeiUBLbicG3XNEQpXy5fogzqeYfcm7N7
	 1qwEPU/Wf0eS+rrkw6YvEd1MZ7h75RqV0plpS2u7GV6enYAtDRoG3Ry5KnxwFdbEI+4gv
	 RAOeh/IYOdBE1Gu9e3pb/WFQfBXvS0u0VYc2jXTvI3PrDZ5LWMgGTH8u+wxpGek1K+Mr4
	 CUEX1e648Wqb/KJtnYPnFbp3nGS9/5mFxeMPPB/pGrE0KzzV0y7edU6v7ICcbGTH0s/5K
	 FY2HhvSOfDo1WWvomO/TRP9299XU6k1boqrKQ76EDta879TgRdUZpDXox8si9CNUEJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FihCm1Nw;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3A4606A337
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 15:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3A4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FihCm1Nw
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id dnfwxAjU7X1kwdqnjxtcvn; Wed, 16 Dec 2026 15:20:19 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqnhxDLJgl0cZdqnhx3sgO; Wed, 16 Dec 2026 15:20:17 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b22ac33
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=xjy-vxT0GJZpDGTil4kA:9 a=CjuIK1q_8ugA:10 a=TvTJqdcANYtsRzA46cdi:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=mvx6wKgGh7yyNIrwiQm1PeldfQl9gyfSLm8s4DYZXBc=; b=FihCm1NwOXxO4Z1Fph2/5EtLTy
	yNRvaZQwH4Cup1G2Lz5alAvQh3rRxRg0nFaYmW04N4Fgh5Nx0qrmDZ1mvkbjJCsxVScs1PmRjOdA/
	cXviAspQrtH5rZUmNqnHbsVBPTHFRYyts1i+7ah8EA2g42EwPu+nEmkzOH8iP1EWK35kb5bq+zw6N
	kAZoJcTg3dvdjAlafJtwQFRQwo3QxomXGzCPnPKBJltY262TBuue7V66nBSnSg3jRUkda731U5Kig
	vVtcT0VmgWBOfHpVnzZUlMpDY9NAhc7bgD1A0ABOTtOIHT7jmrbAmHXy5KZKnGS/PP0hqcV7Hw4mN
	Qxm66czw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36354 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqnf-00000002pCG-41Yj;
	Wed, 16 Dec 2026 20:50:16 +0530
Date: Wed, 16 Dec 2026 07:20:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Sourajyoti Basak <wiz28@protonmail.com>
Cc: Sergio Melas <sergiomelas@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (yogafan) Drop nonexistent second fan on IdeaPad
 3 15ALC6 Ub
Message-ID: <1cc7241f-959c-445a-9890-d76f0480e277@roeck-us.net>
References: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqnf-00000002pCG-41Yj
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36354
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 22
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJucKRwRb1HBEFYgZURKeM4rkCxtVUHt5D0phOIuh5uJ26HWBEfpz+gzq/hmmfxX5EVDSd02iUAdA9opFjg0T0JPD4K56h4Mj80wv83x5JzemvHE6irH
 uftTF29o+XnTXbwZEPbpRMSwiG5D/o8bNEY7m/R+yK1hNZGShLhijxHbjTPjG0YZGuaodg1uxGGsiZOsLO5ChWbvLaFa9RzZq8iwb+Py5mm7ScgrmBRWl3/E

On Mon, Dec 14, 2026 at 10:46:46AM +0530, Sourajyoti Basak wrote:
> From: Sourajyoti Basak <wiz28@protonmail.com>
> 
> The Lenovo IdeaPad 3 15ALC6 Ub (82KU) entry is configured with two fans,
> read from the FANS and FA2S EC fields. The machine has only one, so the
> driver exposes a fan2_input that always reads 0.
> 
> Lenovo's part replacement guide for type 82KU lists a single system fan.
> Under CPU load, fan1 rose from 1900 to 3200 RPM while fan2 stayed at 0.
> 
> Use the single fan configuration, which reads only FANS, and update the
> documentation table to match.
> 
> Tested on my IdeaPad 3 15ALC6 Ub with hwmon-next (7.4-rc6): only fan1 is
> exposed.
> 
> An AI assistant (Claude) helped draft this commit message.
> 
> Fixes: b1c986faa7a9 ("hwmon: (yogafan) Add support for new Lenovo models")
> Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>

I was hoping for a confirmation from Sergio, but today is the last day
for me to accept patches for 7.4 (and for the upcoming commit window),
so I am going to apply this patch now.

Thanks,
Guenter
