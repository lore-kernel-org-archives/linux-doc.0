Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432315;
	b=SmODzN8/r5EfjyeWWn5Rv9x6CcH8kZzvevXc+njyT7FmjyjdUwijBWGPaRCUnwWjWgG3
	 BaBSxnChRpFZFSjNKHeF9Ek1StCXSwPaw5GRAROqAMcJ/9dy5B4MdcNxMSATemzYE+I6j
	 s1rRWTOhARHMtPTQ81DFRpEpMCSXstlPf0I/wto2xn4ZuojYS+gJl1qI68rozhZfFrszg
	 wHFeLmg8qIhOj2WXGxYcpX6rDSoRBvvR/gKyRQLp0rO6vhai/QMHJpO8W045S64ycQ7Q7
	 Kk6UYhwNqUW6GaLlxPkUY/44LincLvxBew9czguRV0k6q+QqoiQhJsMeeBiFbXWbTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432315;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=f+ujVeJPLZxXUN1Hcvumb6VVT3ahI/kIXXqqkYosx+Q=;
	b=eFrEr3ZMyiUmWSaXGfREjWENCvRFB6QdvN6g9Wf4T5aXC78+X7JNrQOksf/g4A72KmrD
	 c4VSLTO1AAd8vdM/52eJ99G/0FomDCJrWtQdkWfgUhRebd9Yxu/G4DJiYnUudRZbk6VEa
	 N3QmM/SHLVRNgy3/ORCofQHA4XO3eebIp7U3gN9iqWsJ3lsTe7xUQZU9VKO3W/MQx6E+i
	 yVVCSHNgymGZD9Sw6cGLbDUnB/uNlFlYncz4ZGSu7TA5oLPIX1RpDO+BONBZPPXhX7qdv
	 sn6d+baLo62Kx8bwhiGKxDcuJth8/OkyRJEb8MEII0fp4FUCIVF0NiNOzBIfSc1l+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mv0p9vXS;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78955606A324
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78955606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mv0p9vXS
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id ddNExuYg3V16IdqFmxxOzb; Wed, 16 Dec 2026 14:45:14 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqFlx1VisXduOdqFlxWydv; Wed, 16 Dec 2026 14:45:14 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b22a3fa
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=pcjSzRLX2rPaG8ZAFyAA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=f+ujVeJPLZxXUN1Hcvumb6VVT3ahI/kIXXqqkYosx+Q=; b=mv0p9vXS6OQj4az9Q86ILm0Bmu
	issbfDB6AIPfj1YQMWdAQXs01tKIGt5nBGtMSrFzXpaBehqp8j/UX/sEy48tsm4HWcvMs3w0ZgHad
	Q31tPR9NP3682wwRIm+63ly+PKiGIhiMkbRaXfpD65PaRO+JglXO+Q8v1z+UAZZNHR1RB94H2o9up
	XnW9jm23lna6Xpt9jKrZaabQLk07jQ+E1rvlWC2KCrcH9fQNyxsjwGFs3XzHbPGb9xpxIoIxarpdn
	FyBrlHP2y4bNwSfd3JeV9U8TibIGF+lj/6UXHBQoFunvq3oNgaCIz/djkMFdB1qTM8SJLgsqP73ZC
	2uGMnvaw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51580 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqFk-00000002VXt-1Iis;
	Wed, 16 Dec 2026 20:15:12 +0530
Date: Wed, 16 Dec 2026 06:45:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (nct6683) Add fan control for MSI boards with
 NCT6687D
Message-ID: <bc42e8c9-d0e1-40f7-87b2-fa896b1ad7c9@roeck-us.net>
References: <20261216142923.438942-1-killallthehumans@gmail.com>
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
In-Reply-To: <20261216142923.438942-1-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqFk-00000002VXt-1Iis
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51580
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO96vIjOtRb2/SXpdmC0vQIyxvZxsR/ESwLNrbea6L7YNBbQANfcPVQSU6hFLjIeuS0sIypwh8m2JdNpiY8GMA8i4K/hYR6SFT2o1WeF3esEEYXU8F5l
 THgL4EMk+WhvqoL8bDeNOHP28boXRFr0VSsaEu44uSLcTdR2NTRzt9pdesMltOex3FtVHtuNo6USXYy44db1a7uNOqVUzyvs2uZDPDZaQSSw3+fmsaOWIeew

On Wed, Dec 16, 2026 at 02:29:23PM +0000, Darren Horrocks wrote:
> MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
> their fans and duty cycles through nct6683, but the duty cycles are
> read-only. These boards control fans 1-8 through the same registers that
> the driver already uses for the CPU and pump fans of the NCT6687D-R: the
> manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
> the configuration phase handshake through 0xa01 and 0xcf8.
> 
> The out-of-tree nct6687 driver has controlled the fans of these boards
> through these registers for several years.
> 
> Enable fan control on the fan outputs of these boards, so that
> pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
> already documented for the NCT6687D-R: pwmN is only writable in manual
> mode, and fans set to manual mode through the driver return to automatic
> mode when it is unloaded and to manual mode on resume.
> 
> Based on the register usage of the out-of-tree nct6687 driver.
> 
> Link: https://github.com/Fred78290/nct6687d
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

Applied.

Thanks,
Guenter
