Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999656;
	b=YszSSKxHunqsyPWubbU7OECboVyQUSGYuF4Cbwo3pq9sGvQODDLoOaVdYl7pFxECUIid
	 We3Dy9a6w0XJRAXq9xsUg+5huTDm6cqNaYCNWLiWsignjKb8WFwe7LXY9jFt8ewUaxJPA
	 K/dFM2WltfvPeOSj6mGLso8AijYDXGupAC0O0bFn8C+XW5lnRghQPyySiyi+4UPHHfzWP
	 ImkJWR9GeKnJK3V1qfrdM57B4Ng9TwCECwovVIn7Hm4BNzylqugZ5Ql3PLP7cn1M3t85J
	 Bf4/8OC8FNXv+50v+hReD75wZNUTueSDF4sXhtfTQZvp8+0AiawbQ1p6dRrehZIspPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999656;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wj2lIVehHDKC+UsFCfwios5/z3EOqI+OVV+f9j107hs=;
	b=TuJ2yo53Z+t7F7ERbXkEWlGGdE47boJVx7t1dp2N9m9lIWJCVhTmqaAK6Na6zdB8+gCa
	 y7XxiM7JCeAf3VtNhIQwCQTpWCERfEETvGcpKkEkNhbZ0PAHCHvMlUEXIHG1CEsrt0nRl
	 GwQvK3WHyZTzYOHrTbx5asNGTZqYCIAY9dthqDFPfKVX4c2eYKrz5z6aIDMis5ePqr4L/
	 H8lb7CjZ713c+OL3JIlbT8DC+IpkUgsnnv4D2jd0eokEmtxl/XxKMXwuDsZ3Yj6YE26zc
	 yA8haDk1IawbjUrKE3lojhSuW281MXvR5hyxyD22PubiSUoFiPG45nI42hiajJNw89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsEW2kcW;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3634606A339
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 14:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3634606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsEW2kcW
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id bxVwxsWphAR1ic1hPx5n8L; Fri, 11 Dec 2026 14:34:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1hOxFDkzuGcDc1hPxGFMV; Fri, 11 Dec 2026 14:34:15 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1c09e7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=iHwBjlyiAAAA:8 a=0uyGxbwpAAAA:8 a=sIgbUyGC70J14WPuaUAA:9 a=CjuIK1q_8ugA:10
 a=FqKxDHr5ALgA:10 a=uNSKXYNwxGiU6LD0JREI:22 a=hZY3xirRavLfAPdBY7Wt:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wj2lIVehHDKC+UsFCfwios5/z3EOqI+OVV+f9j107hs=; b=XsEW2kcWKK1NdVrj5Bj05pz/74
	y7n6dTUHTiswjZ8omAhF+UBdGZMS8EnDPOpcFsxVr+t9uAkg/qFN7PtBUQUVK8An5/+9TpfxHPndz
	Nals2IEPicdUE19UrehPnnZ/PIb1ilXOKik56sdytc/dbiIQvzhw0t4iELWEnmTt53N8wQxSAvLX4
	8mYlsfPxEg0Mg7wUiJfEA0WXFvQ2XB/JC9nAmKCuHnPAfvUyh0Tglc35ZdAoFFmpog2cdH3YSTsig
	ME+9yRwkgbBiWB8IrKFK2EveXVF5sa8/tQpQ9hLJoSLqpLh3rbJSaUSKTCwH1lZeLTAtj8IEZD5Ta
	fO7QLGDw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52776 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1hO-00000001c7q-2RI0;
	Fri, 11 Dec 2026 20:04:14 +0530
Date: Fri, 11 Dec 2026 06:34:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Cryolitia PukNgae <cryolitia@uniontech.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Antheas Kapenekakis <lkml@antheas.dev>,
	Alexei Solcanu <alexei.solcanu@pm.me>,
	Pei Xiao <xiaopei01@kylinos.cn>,
	Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH 2/2] Documentation: hwmon: (gpd-fan) Update Duo and Win 5
 documentation
Message-ID: <ee48f671-4c7a-4dcf-ac41-af573f8341bf@roeck-us.net>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
 <20261210-gpd-v1-2-299f1027eeec@uniontech.com>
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
In-Reply-To: <20261210-gpd-v1-2-299f1027eeec@uniontech.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1hO-00000001c7q-2RI0
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52776
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 81
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAQ2luiSkQdz9ITxU9pVkwWUlvFTKTmcH97P98HvXMI9dp0ggykLtW3Y+BiYVVMuQAYqWpS5gDLDaaWj5c3IdzPRwV2TEOzT3Whx8j6SjArDUUdLaKfA
 ONWkJqyyWCR4wD0EiI/hSFFxv8p8aX/tH44glF2haH0AT3mgR6u+xdUHwobDIvL14f/zpuLV7wpeaTc+N18TiEcUGzNh494CrOSeDi8WNYWq8lF7p4p3hdwC

On Thu, Dec 10, 2026 at 03:18:42PM +0800, Cryolitia PukNgae wrote:
> From: Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> Document the duo board quirk instead of win_mini for the GPD Duo.
> Add the GPD Win 5 to the supported devices and the duo quirk, which
> it shares with the GPD Duo.
> 
> Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
> Closes: https://github.com/Cryolitia/gpd-fan-driver/issues/27
> Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>

Applied.

Thanks,
Guenter
