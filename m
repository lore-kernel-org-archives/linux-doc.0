Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752590;
	b=skoNHI3l6/qsLp78FqAY2NH76qF3krdSR21lSwqEd7PzMrklbG9aR3Y9DSFH04TRATl/
	 kvD16b/W9j9gq+z3zeAWwRcYCyiOrz+aL6MTdCa1EtdnLUuPB4jv0JPvwcCeTnwkXKO5x
	 1dPvB3WgIcrbMAAscBd3R/qi1zEVrvatG0Cnu8Aq/UeUEBLYwyQ8jbFJaCYqTF8RsWiOo
	 6aFCFwvZArspiMnQ0Y/D5+d2aaFnQ8N/S1OCttRaAmOthur/7EsYmdCTgJr/fTqf+ss4r
	 xuPkVoZ+X1Z5jGynwRToO0EhYc7L2XZp8ElJuzcSssx9bdGEy9iWM+B3BeDDxz/goyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752590;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=hNoBea1bgvCqQeV1ptKL6sNIAmlbOcLp7pzE+uOHrXU=;
	b=eVqlxnRs1eWfcvWQIltynlN/z5x2I8j94F9jSMzUfadp+HNZPrGVBZcv+CIq9Nl0ff1a
	 WkssCm67HeuuNo8ogLT+/ti4U4Q77mVu0oKXhcmjGIdmt7M6n5zQegRueIQRKdTcFko1k
	 jxkktqu49BsMrDlu+V3RCkOQ9jNCnmC/5glxFkci8lr9J8mSIIqelLYE0K4tWeKoJ2Viq
	 ER9fDzFzUQxj2q82GJBuR9KsmAqbDC43ZTpCFb4UP4882njFgmf0UCuVmOUwEZK4zC90f
	 T5vhFa9I4o/2J+i/wfrCzcVA3tEtVPhLl+Yebx0U8wkxvZm/qa4zEXWuW7WWkmA9UyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OdqwiEt2;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03838606A330
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 17:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03838606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OdqwiEt2
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id azFQxDnPMVK9UazQTx29TF; Tue, 08 Dec 2026 17:56:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azQSxO5lr2M28azQTxopLN; Tue, 08 Dec 2026 17:56:29 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1844cd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=OUXY8nFuAAAA:8
 a=MvuuwTCpAAAA:8 a=K1M7o2bHen7KWTbU6eQA:9 a=CjuIK1q_8ugA:10
 a=cAcMbU7R10T-QSRYIcO_:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hNoBea1bgvCqQeV1ptKL6sNIAmlbOcLp7pzE+uOHrXU=; b=OdqwiEt2myKmckwywKAD9Laz2i
	qQRbcs9t/m6cloT5Q4H80nweX+Ja+HzJGsoercPdVG8MyUDf6Cmz93plMeJ3bxsQB8fEmfsHbfXo7
	1uzhdVQ3/QUvAHPxlMWZGexvKd13i6xeceaMHjyogHNPK7QoUhSYLd+YmhUvl3/4vNEiJcJoBYnho
	zgVFAx1mNYP3/e2nPFfJRNxd/OMXLluVsu0W+fd/bX27G0N4TDVrtjtoK7M+strveBUYw81c/cmBh
	zk+wrORKsxhes1Eaxzfvp4E5uy3utc0PYLJiE6yrgGW89UQr1VNr6JjFPd8uvc2jG07CcGatC6oNR
	6nFHZDfg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36782 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazQS-000000019vi-1w8H;
	Tue, 08 Dec 2026 23:26:28 +0530
Date: Tue, 8 Dec 2026 09:56:22 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: linux-hwmon@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, debjit.ghosh@hpe.com
Subject: Re: [PATCH v3 1/3] hwmon: (max20751): Add support for MAX20754
Message-ID: <cd2a6f4d-ad1b-40ce-b508-0f582b8dbacf@roeck-us.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
 <20261202012744.2802478-2-dghosh@juniper.net>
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
In-Reply-To: <20261202012744.2802478-2-dghosh@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazQS-000000019vi-1w8H
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36782
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 37
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPgp/Nrf0r9BYzk8zDqVOpLCxVlq1tWrVF0KTYU8ufuj4USkf8NIunUmZ2EQveVSpZn4+Tf0dk2vEtWEUE+7A8Sc1j2uKIMxONn7pbAwmMhcH7mEB2VJ
 jacNzXdhae5am3lDKU3gLzuY0LD7pqQyWtFVZ0bEe5wGIVSfpd4RbgpBz7fLfXnFQ5oQi67SY51/eEPDDxkshP8gmmvDyUr/sQpvVUhaoxGkXnUl9MI7lD2X

On Tue, Dec 01, 2026 at 05:27:42PM -0800, Debjit Ghosh wrote:
> From: Georgi Vlaev <gvlaev@juniper.net>
> 
> MAX20754 is a dual output, configurable multiphase power controller with
> internal buck converter with PMBus(1.3).
> 
> Signed-off-by: Georgi Vlaev <gvlaev@juniper.net>
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>

Applied.

Thanks,
Guenter
