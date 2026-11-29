Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912431;
	b=cr0fwOBpAf9N/pjfxR4R1njxXvm4AtVgX/jDH56c4TJtz9S8kH2QMxlxmtU9EbFSKQyI
	 xC3SWhNJAt/Q9xA3LImcm5+MRVIEzM44daaLpby4pPeIVmuv83RB/80HcOAC87EjUapRC
	 SE3NTjFUiHXucKMTKs6RT6+wR+BYtcg/MjHpg/gwZ3hEgkKdGQaIKxwHyqR3R3BO5BO+h
	 KSp90g1w6Iq8t94xK6L2OOuKNaaSo1FDg3OEM+Bf7SLkmSN4XmsJqvZhLG0ApdsjqBfCZ
	 VNBTogFVwTrkgFBWf5+lAKLU4NC2BNm6aR+AJY7EZj/JkqN5EQhKx2knEcjYv1/zFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912431;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=kiWvKzf741yKnVba+haDMgjpjnGE2jUPhf2WrV3ToNw=;
	b=FaDQThvOkME8NO23RqO9x4yf0lqRrwGqiUadV9XogR1IelGDmKrzE0Ou0adenCNjPQev
	 KoOklAeIs22tsixsQg1CUbi2NeUD4lazdbuEJWPitrLYbUi3f8JbVcfWIaZCtB7Uaf43q
	 q9pt6ITw6p+ai2Yr/PYuDaht6pvhFYgXqG4ey/O3RmejnZORvcWdN0JY4lbAF1AwecRAo
	 C08GCwaN43UtEojv/3EHTq4G387Fcf+Bru4BqYCxIv/V7L8Bl+1gQVNwL/pQTXssnTCa3
	 OFWHv3fKNhi2pL6pkl4PdQYZmz+xr34eBZTdYnWAXu8ZZ5zCo3/N6F7Ker9yvFtCs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PyAq4iRw;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4C4606A323
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 00:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4C4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PyAq4iRw
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id XKqKxjUtkOOJnXSrWxrLSy; Sun, 29 Nov 2026 00:33:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XSrVxoV3rxmi7XSrVx4lQo; Sun, 29 Nov 2026 00:33:49 +0000
X-Authority-Analysis: v=2.4 cv=KuFN2XWN c=1 sm=1 tr=0 ts=6b0b72ed
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10
 a=oBGSyr-UrL0_s_d6Or4A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kiWvKzf741yKnVba+haDMgjpjnGE2jUPhf2WrV3ToNw=; b=PyAq4iRwpGcvS967F1tzw83JWT
	ShRop57IUditdTx9PqTiEcdd2B6autLziCuLc6+V+/ovAn6iwQzVtnMBR89zrR79vDhmwGxCJDXbJ
	SHshKDkt7sv/m5yppy2LYtFjyEqHyC0PuMlGqoH8Lj3oMGu94aEPEMzwQkSt6kfVCY1/XwNcbraEh
	QdjPoQq5sROCisCbMIBJCxkrVsIFRGjI840MfezZYM4Y6fMAy+UPi+bFmP4JGO8ghf+54Se+s3EeA
	iXeK9ALlxTv7fnrXrYl6Tqajpg1LHaaMuIdL/pDmeV2b1qdifXr7ZgV4MhuC3JZBkdOPrinqRl/Fu
	8WAu7cAw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34068 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXSrV-000000030rL-0MOE;
	Sun, 29 Nov 2026 06:03:49 +0530
Date: Sat, 28 Nov 2026 16:33:48 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (nct6683) Document manual mode on unload and
 MSI-only fan curves
Message-ID: <cba0defc-b9bc-4cf5-8a5b-f7abbe9a8a32@roeck-us.net>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
 <20261128205511.177514-2-tomasz@bojanowski.me>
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
In-Reply-To: <20261128205511.177514-2-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXSrV-000000030rL-0MOE
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34068
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPE9lHUU4pY2rck8REItnoUFIDFfLE0B4sATuqt4+A9pSnNiBfyyztTBIUVHM4X93lHx8jLnW8lZrIOAm17LGFlw/N3Euef3M3TK90qRnlS7Ya4nf+e0
 AagedQ/c37RNf27qF6SivqfmEh73CS2wGa1PiWbV4TTIvMJiUYCwuDZVT7okNoPQzeOBo0VLlOjyDQF9QndryftvX3JyCFi79oracWbvYRLO2rcxeCAurb0B

On Sat, Nov 28, 2026 at 09:55:10PM +0100, Tomasz Bojanowski wrote:
> The fan control documentation has not kept up with two recent changes:
> 
> - Fan control was enabled on ASRock boards, which have pwmN_enable but
>   no fan curve attributes. The documentation still says that the curve
>   of each fan with a pwmN_enable attribute is reported.
> - Fans set to manual mode through the driver are now switched back to
>   automatic mode when the driver is unloaded. The documentation only
>   says that the curves are kept.
> 
> Update both.
> 
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
