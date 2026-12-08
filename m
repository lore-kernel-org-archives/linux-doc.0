Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752724;
	b=IQisFRaNWL+dp673rAPRK6RxKJwqC4t3RwjPBkdmgHzVTft2xTVo6qC3mH3jUFzUVDT5
	 vw0WQE7G88fk3v9VvERXBnWhtOhpSpkjuL78um6A8TmfI79RX4X8qdOOVjaHZTBclKMwc
	 jdv6N17v8AkemTP/Y0jRhGkcoJKEowodgfoWLqJXFi/JY20Ym5jciYSHWybrx2qQlidgy
	 3yxi1kH4gLEdJtLG0R99pcwE4KZm8ZOxEIp9c4/ZRmgc7tzHShho4YScXo0mKP87DxCr3
	 8EkauckkK3O4P+EpW0Ovp+hgxrLPrpbCxWaPdKTM3cxyN1lEUqWntO9x5G9cc3+kx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752724;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=vFy24OcdYYXND712E/LFVSQFgmt9vM/7bS4PLPLVwyU=;
	b=g2EuE43yf7gUtcCxdZEG1uvejcMflwR0FgKGm789baWCSE3oFfMpoPxjeYd2pkVipV0N
	 7icUl4dYDXaWlMKyjIe8V2N8DZUBVVdnuhJIaXP5XDfCquGJWe/rVGrU9eUA7EXK1R8Gd
	 YvLNIWyU+g+hSokRJ3/FZcA4LE88n5DNB7qBzkgBH9aSr52epnMAaABxYUbfZxraH0QNE
	 wRVYlXfNeRxx5abebmiOZDDRZYp3umWa19yzMnkEuH0++hqRcBOfjXfm7ulYdNh044J7u
	 JoAG6qTWjtwFd67yAAFhZU7MvrFL2bDEjrebqzKXkm9O5LI3yZ66+W1Me7KRTqlMwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rld7Q1Ed;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAB660A2630
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 17:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAB660A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rld7Q1Ed
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id atrXxUO4Qyb4YazSexwCNK; Tue, 08 Dec 2026 17:58:44 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azSdxuhHMl0cZazSex4JmM; Tue, 08 Dec 2026 17:58:44 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b184554
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=l0hiEBf7AAAA:8
 a=3OfnbWqpRXkE7MXKp-4A:9 a=CjuIK1q_8ugA:10 a=ynCB8LqupOr-u-Kv-6Up:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vFy24OcdYYXND712E/LFVSQFgmt9vM/7bS4PLPLVwyU=; b=Rld7Q1EdpMS4k2NLy7CiQ28sxl
	yBtPOfh2Fv7Ngw7jHLjVMlF/USQy3LwLWSoeiWk+y3kpM+6Atq6k3e++Ds09l47sYW61YMhhbYRHS
	dk9Gu49ofUTzKMqjFYKe11I+6Llc9s14f1+RM/u+LsLbsvowzNuFZdeSTke1iJRx8t4NUCih/A+Lk
	NDK5mmSHe/+cyMkAVkUYvi4GUSfJjTnoe/p3OL5pnWC0ZTaV+RTN4I6gRgd3CecEHedtjwiOY6t1G
	xGIWOz0iV/pEjUMf/tn0UG+tr7C8SSzKZpT37w5cVQOg0Nydk180Uh3PCTsCTQ7eaJmLHT1ia+OOq
	htjNN2sg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41196 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazSG-00000001BBR-3OGB;
	Tue, 08 Dec 2026 23:28:20 +0530
Date: Tue, 8 Dec 2026 09:58:19 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: cy_huang@richtek.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Sanman Pradhan <psanman@juniper.net>,
	Ashish Yadav <ashish.yadav@infineon.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Colin Huang <u8813345@gmail.com>, Vincent Jardin <vjardin@free.fr>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Ziming Zhu <ziming.zhu@silergycorp.com>,
	Carlos Jones Jr <carlosjr.jones@analog.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Charles Hsu <hsu.yungteng@gmail.com>,
	Brian Chiang <chiang.brian@inventec.com>, oliver_tai@richtek.com,
	lucas_tsai@richtek.com, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek
 RTQ2886B
Message-ID: <59892ac6-298c-41f4-aef0-ceb11fa3f676@roeck-us.net>
References: <cover.1796191594.git.cy_huang@richtek.com>
 <54aeb8c233f43c695394f38327c07dd8af462932.1796191596.git.cy_huang@richtek.com>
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
In-Reply-To: <54aeb8c233f43c695394f38327c07dd8af462932.1796191596.git.cy_huang@richtek.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazSG-00000001BBR-3OGB
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:41196
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 84
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBaMiHzImCrz1bbitHI2Jx6gYBelCpVJ5JKy+1D8f1BhfGNNmeUwjt++DgCCvHVeNhrTkC+vfwIhM0MlMGSg96iZqiLEg5tKjD97gcSM8iF0N3s5VrgY
 1LvsB1utDFTslbSW1KkmCqH6BGPGba7nIax3Mwl349wJQnhLQQMV2VxIEY8aCjRDFNNHDuqmpgfWfM58tXu4LzrjnajwlfOB5oMMSoDifm3uICXIQFJMj0bo

On Wed, Dec 02, 2026 at 02:13:06PM +0800, cy_huang@richtek.com wrote:
> From: ChiYuan Huang <cy_huang@richtek.com>
> 
> Add a PMBus driver for the Richtek RTQ2886B single-output
> synchronous buck regulator.
> 
> The RTQ2880B and RTQ2882B are register-compatible derivatives of
> the RTQ2886B and are supported by the same driver.
> 
> Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>

Applied.

Thanks,
Guenter
