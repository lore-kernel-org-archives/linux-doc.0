Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761232;
	b=Sh3s+DJAQdwRREtXBYhDW51OtrRGHZrID8NcIMXBjLSZ6nhVRDBHUetUXrqNu4yiLGzv
	 4f9dOSq6j1ftRsqNwn6G9dCtWERSw8ZdTECzVjChCK7FHas3HGgfUdpwtOgn+Ht7DC3z0
	 xHlEWCmiTOJUYXm78iWLeRvNcUxB3nNtFOYf85JBHetvTPBA/ZIUClwXlN5jUeDoK7dG3
	 OaHIdEM0I/jy32OZYgUgHvyFa5HCb+fFakk33UlX65ibL4nM0U7RVmCPNt/0r2dSxfza4
	 D5aKlmDfViXPU7DzMfJ+BQdoYHq0+dVR3KZJXo8sG6XkUeu28a3b8tPTgBg23nigeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761232;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wjJUcUpaajrjCaUiyqwPD6iMP+5wYIo5whezXwnQ+18=;
	b=Srlr9SO2LcMjo6G9ku56ygHFwfL6P7YYwUhlb0hd5+fjZG1n/wthvxviVfrVR7pFBgmn
	 JsFxYkiqvfgNB8wzA6Ud9QTRlYVbX3RsKJ0T0HdmT8DSirI3MH7bxMQ/qdLWtgbreZimC
	 +YcsKkewk5JRfuoxXWyLcpzVXipQKOcUSJPct/SKM/7x28UCH0NOYHXOf3FMEbio7BsYY
	 cJF8DOIymatTsPuP0XzcCKfd31O8E38SnygH5ajcJ4K/eLWqtfNa3x4wJ5NxqPcOzcxv4
	 3KFkT14QVbUzheS2nWQiAbKFgRMJKFuE3mI5BsB3u+QGVJdnwb5yL7w88Qxevbivj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NoL2Gz6k;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C551606A333
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 20:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C551606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NoL2Gz6k
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id ab1lxKHE2X1kwb1frxsABL; Tue, 08 Dec 2026 20:20:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b1frxz50Tl0cZb1frx8JI3; Tue, 08 Dec 2026 20:20:31 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b18668f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=QyXUC8HyAAAA:8
 a=XYAwZIGsAAAA:8 a=14L44FV4XUyITxMYKN8A:9 a=CjuIK1q_8ugA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wjJUcUpaajrjCaUiyqwPD6iMP+5wYIo5whezXwnQ+18=; b=NoL2Gz6kEHLMnNx8BFUGZMHq9V
	IUo22U8T8/C4i0VNPGXjnDNoSxvB1g7bc5/1Ren40wvvGGufluLKXvBl7xs9hH44VD90YlVWLetCf
	5ei9gKLKoibn0pNV1d+o+8pCC5wAUtwamGivcHWRy/v4Tu6aHsinXWK+yZDYwY4HuimUuJleHP92Q
	jvEKjt+5slkmZhKqpMY+xmncAx/e5b3n8vYHBYLARGELrl0F5h5wSV/+9xo059wUYmGe8PK6v3VPd
	G7YOxa30l0xJGxp/oUeQD5BU//mysCOKbLD/UrW2CpV04TnQ34Fa+hvZAQEmmywNBpe6cBB7+5IYB
	qeFlqEWA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51640 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb1fp-00000002NME-3hLx;
	Wed, 09 Dec 2026 01:50:29 +0530
Date: Tue, 8 Dec 2026 12:20:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Cosmo Chou <chou.cosmo@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Message-ID: <957febef-5f13-4905-ae09-62974328b950@roeck-us.net>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
 <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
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
In-Reply-To: <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb1fp-00000002NME-3hLx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51640
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEHN4M6lSOnv4C0q1Ok844FhGD0T1Kj++OVKnYVum+caR0jzx86K/ysa/7PuIx2Luv1eF+DTtTFBh/FxQmUVMV8th8rohix9sW7Fz9Juc9EeNTGY25hf
 9yrcjtAY/6PsytXcGyoI8XqP5+QhxWSkISHCO5a+6SiVbTqLIqrWjg4i51vXuhbygrRyFyjYLWMLsKj8AsTujBTerc1SVlWqOV2f+cCJ91fySy9/VmcdvATV

On Tue, Dec 08, 2026 at 04:42:13PM +0100, Dawid Glazik wrote:
> Add the Monolithic Power Systems MP9946 single-phase digital step-down
> converter. It is a lower current variant of the MP9945 with the same
> PMBus interface.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Applied.

Thanks,
Guenter
