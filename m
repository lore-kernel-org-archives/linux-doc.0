Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167820;
	b=XicJY2oy49Su5mDRLJ9HpFH4FB52L1gXZkiNEXFAyRxVftuCTByBQ9jWA++EsYOomu+A
	 s1PMBdd5dZKs3n8RF46s5Yw9Q6IvbH3NtAuQ2EeglFrJik2q8JeXFXk9pppTQBFXFyUb7
	 1orZWO5/BkkPCZ4Y8mcX+Jw/7eRkOZ0YL4AW9eYGy1+Vj6oaHu79D/MQZeAWno6Ejgsv1
	 4N7xVYb1t4g6j0o9rmuw9BV/Dsb7DcSOqi2ucud98Ji/28j/qVc4Q7LVwzswtIEeEg6S9
	 pGKMyioCYsY/6DEo7PjZPWwSu/pI6Ba7x/2SPix+Wo+vlw34sAzw3Si6Rcm6uURG9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167820;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=xLT4Ia+pLwhcwNz/h5k4HcUpYPWTti7TelIX2FLNf3Y=;
	b=MuEVWTaGDMof+hEqmBGD/FAr9Ea8OQvhVL8/14c+gY8tLuHhoYlqZpqB/2S9702NqkBz
	 Pwyb+cwId+wDnuJmckH0a6l4qzWhWxraBKEnhLUhjV8RNBz/youtgbrR3BEB1K575fYhS
	 YGMJqd4abjTK3oymBFbdKzWLeOOUN4l3gmMSQBHOZjbM38P+2jYSKRtorZBBSCB8fm6c6
	 80LhXLIpdJ8YsIJRuUKJTEm00hUXLXWf/BDBZiMks0v2JDiu0nGErptzi6xK/DEA4ZKF9
	 bYd6pRjSPTiTYX0SttbRer8KWmygJnk8xPAKmfpTuaLkJcZ6ukxKhuWoR8THL7mnfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PP1sVwk2;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE86B606A323
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 23:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE86B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PP1sVwk2
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id YNSkxZ7ISVK9UYXIhx89LC; Tue, 01 Dec 2026 23:30:19 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXIgxdxQnb2qJYXIhxNYuj; Tue, 01 Dec 2026 23:30:19 +0000
X-Authority-Analysis: v=2.4 cv=A7tsP7WG c=1 sm=1 tr=0 ts=6b0f588b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=MvuuwTCpAAAA:8
 a=bzfNkXuYBFjdPv2V0IoA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=xLT4Ia+pLwhcwNz/h5k4HcUpYPWTti7TelIX2FLNf3Y=; b=PP1sVwk2zXDFxyR47xJ7AtXqr3
	S1OYgVRNOZOuNM11J637/NMlGwGXFt7DSIfFFx/sA8fz/YsPyvrlD6fbDUtQtyUvbXYGV9k8pecUa
	QWYIP8Rd2Hhm45VCABXX+93vdK5gv6WvGBl9g0xjpaOaoEq9+0aD4lcpp01dskYdGtiELQz/t2Ncd
	91h+DJ254f/QLMwhlnqCpckVY2dpykTAZjoW2RHSzEa/r/WO8oLKP1KkH8j+rNqmXplNI+sS8CjP1
	T6+yE/GkDeGy3sG4JEghCQCSpWPyLbh+Z15FgqbyIRpa0X9m9GIxaac6XTfTXPLghDn3L4Vt1LuOM
	OPMYxgnw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50518 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXIg-000000031h7-1hb9;
	Wed, 02 Dec 2026 05:00:18 +0530
Date: Tue, 1 Dec 2026 15:30:17 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: linux-hwmon@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, debjit.ghosh@hpe.com
Subject: Re: [PATCH 3/3] dt-bindings: hwmon: add maxim,max20754 compatible
Message-ID: <5e111d7b-cce5-4f6e-a9f1-10f5a16e709f@roeck-us.net>
References: <20261201183859.2704824-1-dghosh@juniper.net>
 <20261201183859.2704824-4-dghosh@juniper.net>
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
In-Reply-To: <20261201183859.2704824-4-dghosh@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXIg-000000031h7-1hb9
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50518
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJeA4+WnWmV8OTBVl0qx+1cNj9GcPdFuBCw6oolCx7mN4f/M1/df15sMnXFuG31mR6Dqe1NGl+jYghMA3MKY4sFG8sRW2+Y/WMv8wwwdk1Pj/FOi/xab
 XN81gzAcj0C0xFpXq2G62iSdLt6THJ2Yba88E+sPQL1Yc2K25jCgPlGXkJzwmQ088N4zo0lArptVq0w2HqHh0B0mv++K90cS6dH9CNnrTnX5IF66Jthhn2xC

On Tue, Dec 01, 2026 at 10:38:59AM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> Add maxim,max20754 compatible to documentation.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> ---
>  Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++

The subject should refer to trivial-devices; this is not really a hwmon
patch.

Thanks,
Guenter

>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
> index 4815b8452a8c..5b3457ebf916 100644
> --- a/Documentation/devicetree/bindings/trivial-devices.yaml
> +++ b/Documentation/devicetree/bindings/trivial-devices.yaml
> @@ -237,6 +237,8 @@ properties:
>            - maxim,max15303
>              # Multiphase Master with PMBus Interface and Internal Buck Converter
>            - maxim,max20751
> +            # Dual Output, Multiphase Master with PMBus Interface and Internal Buck Converter
> +          - maxim,max20754
>              # mCube 3-axis 8-bit digital accelerometer
>            - mcube,mc3230
>              # mCube 3-axis 8-bit digital accelerometer
