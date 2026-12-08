Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752616;
	b=ciVNTb1PEBTPsCEJXuadOeRT6vAqlhbLoKg/yBzHEfUE2cgCGUqH2kLDBadFegxhJCgi
	 xqL19fpUPrBoqCVDmuT8lYe1OmlyLj3m4oQVrOrz54ctdMMhnAw7YTh6vPQrRt3Q2SCVI
	 ZjEMLTbZJpx7oSaaG1wNEJHUORWDC8padDiif7SSHNVjguc9ScWvzAquZdJr3RISbq2as
	 ftQCKKygUQyPCDUDmktNOSd3oPSJvNJRyuCiVdmPscNQ4TtLg4W/UZiJdac1bDwqtKzgU
	 loGmkFlwgxzPIo5JYdYp8jylGHLx/i7xvdRVGgfiivLRH9S6y8VV8fmuc57ZOXsmFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752616;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=dY+qgJbS5d7jgFng+zhFgX+RGEvdFlqMZvXB3OrZ354=;
	b=VdtOYt6oC7OMtX2/LBjYJINC2H9C/PxxR56pmV+TJsIgUCZ49eZxbQQ+1yAVc62p/oT6
	 00DZwsvshn4dodJRkZlBYiKkmrH6hbXEe9n/sCZHtRT+Bx7x6eA5zVldvy3wQsieruxUJ
	 e2disIGDkrNdnvDelbbCIXzhbwPMHNMSfPEbfjqpzG6fMHhXvNb1aFtpV8OyPJRrJidyq
	 u+gy/+HnSXuMu7JOIrAzKZDFTSeFSeaiv8hOBg/fl6q7EG8pq5Ah493ALdh2DYq2EvJ+r
	 QFua56bG8lyG36lOHd1WDIaQ109Ee+staeLrtCF3h2m7GDVJS7xSbVyNd9mbCi5ljfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SQUnhXQ9;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823E0606A32D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 17:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SQUnhXQ9
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id atrXxUO4Syb4YazQuxwBOM; Tue, 08 Dec 2026 17:56:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azQtxudpjl0cZazQtx4GfG; Tue, 08 Dec 2026 17:56:56 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1844e8
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=MvuuwTCpAAAA:8
 a=SJhZ7QZYfMndrIsUd5UA:9 a=CjuIK1q_8ugA:10 a=rJZlOtsc8RcA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dY+qgJbS5d7jgFng+zhFgX+RGEvdFlqMZvXB3OrZ354=; b=SQUnhXQ9LXqBVY84VmLFJTel/L
	+RHQrJV+uqgvtYfOVZwTp7aK4XUZZ8xPgCTdyxjks9akDASdzVti5jYWZ4lcvBmW1AljPDn4jnMag
	6MLE0Qv9I05UyWpeO0zd1jzn+tAAIYmzEoW0Wis2VSD4Q1WmGU3DFBReJZQtSIUIil1/MWcGCSdD3
	WGBrlXOtyXyb424OU7qP8qYJueX1bU5v1N/lvnpuktWmrceHzm5SeW/PJMFdNLnfEVXwSqbQcH/Tj
	MBsdafLl2VgTbp/U3ZrnxjpKRPqm1tDfvNd4wSCpgyjLaR8hcnf/C9c6x8VUg1InfQscvXsTVDRpH
	s6oemM2A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44728 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazQt-00000001ACC-0X4W;
	Tue, 08 Dec 2026 23:26:55 +0530
Date: Tue, 8 Dec 2026 09:56:54 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: linux-hwmon@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, debjit.ghosh@hpe.com
Subject: Re: [PATCH v3 2/3] hwmon: (max20751): Add OF device ID table
Message-ID: <1892b9cf-a642-4a54-a866-13285f34f4e5@roeck-us.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
 <20261202012744.2802478-3-dghosh@juniper.net>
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
In-Reply-To: <20261202012744.2802478-3-dghosh@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazQt-00000001ACC-0X4W
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:44728
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 48
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP9wSpUSCVAWAiHs67QgQt0OP9lo4E5+9Ax2wo7PxN7ZBMMU3CbdrZAg0mMQKx4rDiH7bn6fhJD5JT7PuKNxykjFwVEEs8OddrCLMROBZtT0EpCnO5+2
 IQbVIKunn/OXvDfcDQDVqN7wYMwDI+YvWf+nGmTin4RL7xeoDY0vaSGyjtEo9NRGE7Xl3hZFulYGIA6bp1O/H1dwliy5RCTOQWnINJyrf70WdkjTm8uNBabm

On Tue, Dec 01, 2026 at 05:27:43PM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> Add OF device ID table and module alias information to instantiate
> devices through device tree entries.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>

Applied,

Thanks,
Guenter
