Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168055;
	b=5HdMTn6obL6CB/ToEdeFKOrMDu06AwumhStWIz8ZVR5wwSE7IgPDiSBGxGINmalCxOUK
	 TupMHL+q3r+sPX2Az0aHM0/iQfCOnE3sY/XNsdFJpHmAFVw1yd+3MmC0toEj0k30ml5Vj
	 raB64ZUQqNS5ePY+KRgVHjTlWiH5YmzspfT2+mYaIm/+Rr4SFttKZta+TNKXnceysf8KN
	 HbbI5Vlf9wmHEAecAseODLSUcDxDFkIXp7CTsfBCr9bKfBqbqXW/WErb7SJQuITdwHzc6
	 bU5i/0v/u55DsdOSFDzfoYFZedSLadzw/DD7TKfphSF4D3hAxKvjUntShEoSdQQSfiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168055;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=KhLVuayPqElJkLzd6EhQ5nnpXMUjYmO0jMkHrCUCwp8=;
	b=roqxFto+Wh770ntnmdtofCbKy3988Z9CgfUsYsLOQPEXr7GaumBEYhX5/SFcaBHdKtzf
	 aFYU98UtLUmbZFqmOIXwyx3K23Pn3ZE5COOh6jJjinl+BJGqFYyHZeEHX9Oe1Hhghkdxx
	 PbYjCr0fIu5Yv4mgOYqFapf+vh2FrQ+QwsMBnjwTrRWw0S1ypgF74yg2VMioJr/xDu1br
	 eDbaibACrtt/L7MEUVJh1W5zQnC2n652YIq9Tfm8S9NFHap5kjXmqeqRR38yeCV41dqvj
	 /7rKMWYyZ5Do6VWhbniPs/fFckLHeA9LoMWEbBFiK40tXNj+XuG0/e/AaZ1MWikpshA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jvNbW3dt;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F14B606A32F
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 23:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F14B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jvNbW3dt
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id YTHWxb7T2VK9UYXMVx8Ao6; Tue, 01 Dec 2026 23:34:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXMUxycCS8cn4YXMUxNb83; Tue, 01 Dec 2026 23:34:15 +0000
X-Authority-Analysis: v=2.4 cv=Qrde3Uyd c=1 sm=1 tr=0 ts=6b0f5977
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VVlED5B4AAAA:8
 a=pGLkceISAAAA:8 a=_jlGtV7tAAAA:8 a=qVoiNCW14dbGUCm32G0A:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=KhLVuayPqElJkLzd6EhQ5nnpXMUjYmO0jMkHrCUCwp8=; b=jvNbW3dtEm6QON/3w0w4RXJs4f
	TGkkOEcLzWkcm9U+trMaFHLwPkdsJc9aPc9YuOj5elcd0a3PvK5/VtpnmVRxjKEjJgnhGbeRYz38l
	jjwcDYkyoxwpjX/YbGpZYUij0nZPbcZ4zR7CGMrHDbfxvKVfY4yLq2bEF1DO0uTFmr67atau/IBV/
	PwDB4oGKD5IaTJH+5F8fNpsiTA+da1bnumwZafgHJfhqI88ACEkSMDT8i56pGFbjVErlecTlPbFq6
	FJtfwPRpr9gdE//5lnP+w+o7S9ZmPZ5OFJ3Zq0gVex6N2pz+V6r7FqgZW54cQKZ9+jGSZ+NGwl8rz
	XWtjXKYw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41194 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXMS-000000032ks-3NC7;
	Wed, 02 Dec 2026 05:04:12 +0530
Date: Tue, 1 Dec 2026 15:34:11 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Sander Speetjens <sander.speetjens@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Message-ID: <509a19ea-9e78-4c5e-85ef-cbbaeb3b44aa@roeck-us.net>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
 <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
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
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXMS-000000032ks-3NC7
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:41194
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 25
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAyYz6ohOmVEgkwgpOs1yImdd8TFgFPKo0dZijc7IFqzokWIZm+WgHKxquCmD2bOaHLaOikCEt6Ivw6UJ3qEATUjAA/DOEvBDL3fvu03V752w+l3QMja
 ZPZOt36y01CUYX5gPbdXhR/MWGFosHIR81UxQIm70rHbzxcF00328cfWrhqvNM+YWd/NrK9hLst8xX/v94Paue+zjP4niAwotaERfLLl7xrPvhf7AGJhhJh3

On Tue, Dec 01, 2026 at 08:40:53PM +0100, Sander Speetjens wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Acked-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter
