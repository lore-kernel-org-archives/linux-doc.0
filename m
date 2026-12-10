Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915278;
	b=gVL2iAlBTWyqKDyVseGGwvLktumin3s3YWmEDN2piH4nNuw8daGCp0s/EZk6HQ2BFwib
	 8FjlfyepPP79hFOf8iHuy2lp73UiYtPv/66K7rZL8UKFPqJhnEPw5iwh8j33Ney3vxh4Z
	 vT7TYIUMPTzV8A9Wmv4DCAvkPujc3WDPB9k8Ipj0hI9HeprjzGD2KGEob15UHGNgo4Uqi
	 ylVFoglj6NBbjS9i4rO4bsSimZP+RqyUPoF0ayE53fAPfvdqGr5DPkJBW62Iz8fJn6J44
	 +CpLmNLyMPF/7kVjskPXwmy7HLQbun1OqaZOnUpou7hMyyv2nhdqrPDInwjiBybDdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915278;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8o2w5tQyOTRIXsWvgo7mD6hsJ/4+/xaZb1WjMI59+0E=;
	b=L8S8mtgI6j6i8D2z2kvulZGT1T6bCchp4z6bU1WpaJ7yrjEV0zBx8+i+25/iv7COAQJN
	 U2gW1h1NFkjhYX/EJZIYXN5+Hk4YqDqL7kyWivdDnq/FHDpSe8A+H6n7KgIB/GDYbeOm4
	 isQoWdpYZypNzYidjKa4qFFtcrFMv1yF7typrdURoeW6hdJnftJOWRl2dgrqhg3ahwBNu
	 lqu+Z5ZVjeNf5dPV0Sd3STse/So55pR3lM7EABnXl/BVlNQe9VOkWQnLijqPfpyTMb/iZ
	 SCzr2AEmt9P37voqJXV8SKtEf54csq2M4NNzJBdJFD1bN6X+ng7n434hml7xeUiZgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wiXsNPbK;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C93F606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 15:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C93F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wiXsNPbK
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id bfgaxoW4AAR1ibfkNxwbq5; Thu, 10 Dec 2026 15:07:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bfkFxGS8xqJ31bfkGx7xbC; Thu, 10 Dec 2026 15:07:44 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1ac047
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=eXrsnO4_jb6nlXyqYFgA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8o2w5tQyOTRIXsWvgo7mD6hsJ/4+/xaZb1WjMI59+0E=; b=wiXsNPbKnTXSml3oYQTO7Q7EGP
	wAZIV8kqZIB5hfGgvRJLoQ/XVX/D6GwbR4BzDTXw7OrNxlLY9BQUPr9PU2YQ7cQR7q9Lg2ICeYJvV
	Zp/RvwWZhwqIfl8FHAsFhMc1lAHEf/DJ+cbhQDGAoW8YgGnDD4AwNO9R4jAc0EazTEXznVPaSDXaI
	P19RK2FaNZHrNHIUgz91NugQ9nYF+7AQygvSST5+6gCnVEiYlCsawkPFnidnC1NwzFNnpl62kSZQD
	MyoZvHwAD3+czGR4CaCr0x9CYwb0r0JtmZOm0AN6H5+hf/tGBH7FNtlH2NLni8roCUTFIildXjq47
	KcGIQzqQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60700 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbfkF-00000002vIj-1w5H;
	Thu, 10 Dec 2026 20:37:43 +0530
Date: Thu, 10 Dec 2026 07:07:42 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: hsyemail2@gmail.com, Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Message-ID: <ba927de2-b672-4814-b3c1-2342fbcc830d@roeck-us.net>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
 <20261203084635.5694-2-syhuang3@nuvoton.com>
 <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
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
In-Reply-To: <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbfkF-00000002vIj-1w5H
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60700
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO2PAUv8q7UhVRW01zVLQvy+iLB7GdMGObdEC+Dk5S9Iu0jto0sRS73OlXkz/akZGt06MGQrp6Ayg6wIKPMW6rLxdpcUxTehHEOvRnQ4vcqWigZuE9jH
 Dl8tlmUuvXYOtPn2ILCXkqL//bm6gTDL+kL81YVV0flHPPe46Q9wGxr9+sJcTk2lGYVm7SkX3SWQ+S1h4EvcVTWwJ27BN8RsdGjOiFtSDOU6QqgXvp2YHZUy

On Thu, Dec 10, 2026 at 10:29:18AM +0100, Krzysztof Kozlowski wrote:
> On Thu, Dec 03, 2026 at 04:46:34PM +0800, hsyemail2@gmail.com wrote:
> >  required:
> >    - compatible
> >    - reg
> > @@ -105,3 +118,13 @@ examples:
> >          ti,beta-compensation = <0x7>;
> >        };
> >      };
> > +  - |
> > +    i2c {
> > +      #address-cells = <1>;
> > +      #size-cells = <0>;
> > +
> > +      sensor@4d {
> > +        compatible = "nuvoton,nct7719w";
> 
> No need for new example. Also, Sashiko comments were not answered so
> dropping from DT patchwork.
> 
FWIW, I have not made up my mind if this should be a new driver (and DT
file) or if the existing driver (or some other driver) should be extended
to support it.

Thanks,
Guenter
