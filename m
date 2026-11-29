Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912470;
	b=cxlKOiB5GJ6UFGF1xjizG9Kz9qki3BDU5XVXl44YitKQysNJ73EBe2xoqPiQ6iWx+yY/
	 WDOWooA0Y5MFXpuDGNs9k401JORL7YeNDDxti9NhC8XppLB2NyS9X2/LrvYG84MfTYL8q
	 LgKCqFAKymnCNNhlJUB9r1LUpRWtAAvdojd6L/uQU4eKZ+ZWDN1ybTsSeZQlgLRAMX2Ua
	 2WDbhgRwabD/XMBJv7L7Op7KPDGk/3P464Mj5jCBNi3e1O2nL5lx+8BF6gw2xNbDU/L++
	 ix7r4XcXg1yhMRWgcHpnYrs6dPNF3VZl2jXtMP2DQpLd8ub3OT2gRkwVB2Woy0bjmow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912470;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=ZMiJ4+FkuBbFS4YfYuqH5/w/DNx9ZrRJMqgF9fq1IzA=;
	b=bYOmG3uUz2c/M98Uv3uVaF7ZWedItgAUy7Nyj6uldCWEaKdg/4/+wLXPHmDxEXI0NTFh
	 GVju+OGsd92eaRyKDjjbBduEoKVnPgLXY1Lti5nyw+x8Hv+/dc2wBrbN2i3+B/NbJBYtr
	 77Q4ZwW5rhG5cek7DIqcGYbXzXfjsjBgVlW/Q4JOBYwfN/kTrreDl5kjJXH9KL4r90BEq
	 RbLkgtIVNWJMVTgPB8RnbjV0v4whZoVDImkYI39bIZQ3/TLVtwIXT98DpEu5pKsSFeh54
	 SnH52Vcypi+3Xw4tVCvgf11dS86/anhRxn/bKrMkSIvI3nmcOplLPKCr3x4tf7gLvog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LEfmgJjh;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB21606A321
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 00:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB21606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LEfmgJjh
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id XQSixJsVkV16IXSs9xbFsl; Sun, 29 Nov 2026 00:34:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XSs8xJUI9dRrRXSs8xYCQ0; Sun, 29 Nov 2026 00:34:28 +0000
X-Authority-Analysis: v=2.4 cv=LOhmQIW9 c=1 sm=1 tr=0 ts=6b0b7314
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=f4b7Ke-msWbm5wnK:21 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10
 a=ntX2w8T7ctgZae4LqEAA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ZMiJ4+FkuBbFS4YfYuqH5/w/DNx9ZrRJMqgF9fq1IzA=; b=LEfmgJjhmiD2l7mGYCOM0+Sv/d
	cGjM46PH1cLTQWG6bbL+wMxetzSRNubg3ugslW9hVwwlVDHzKPg8jdfS4ksKLWmVQE32PkpL9wQqR
	Bm9cjqrdn6jo1VvOgYu59+h693j3ODSNUeGxLpaxJWqHsuZEom2Iu63QpXQagXOkbm+uEcxz/6Xvm
	LDVh+lOiClauuQ82+QNxR0ePoI4UHNeoyLpDW8j/gjcnKv1bs2RQqaA+BDvot8fvONG2hBC2Q/XCN
	g2py29q1GUZnDQJgIt/+SUqZc5qlqnJQ+8+OsbNop1SzgoPAHVl3d7zHjlanDG01sxFABFQLIFxfy
	D5CvVIDg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52916 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXSs8-0000000318T-0dcl;
	Sun, 29 Nov 2026 06:04:28 +0530
Date: Sat, 28 Nov 2026 16:34:27 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (nct6683) Report the step up and step down
 times of NCT6687D-R fans
Message-ID: <b0b1c9a0-6636-4a4c-b627-d41fe77edc09@roeck-us.net>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
 <20261128205511.177514-3-tomasz@bojanowski.me>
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
In-Reply-To: <20261128205511.177514-3-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXSs8-0000000318T-0dcl
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52916
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGD0RRMY/Y5YUTVN6zD4oK/fWXrz7F6+qH5PzR749go/T2OCzj60BZIY/YDM3Qyk036Y0hdnv1iZP3LzcA+ctRJtDhJlMViz5/ShccKd+VHolLIn7o94
 qYplF6H5dlKH/s1l2ChblvIGma274nKwg9JmDapW0TKfKHbj+IOr+gd9jWVUaRWJuArBhy/2N+a9wzfRgklmTru1RISUXGrIrRorCKZKBHELIgJ4K/dgF8Qy

On Sat, Nov 28, 2026 at 09:55:11PM +0100, Tomasz Bojanowski wrote:
> On MSI boards with an NCT6687D-R (customer ID 0x20d), the BIOS setup
> offers a Step Up Time and a Step Down Time for each fan. Report them as
> pwmN_step_up_time and pwmN_step_down_time, in milliseconds as the
> nct6775 driver does, for the fans whose curve is reported.
> 
> The EC holds the times in tenths of a second, in tables indexed by
> channel: 0x81a + n (step up) and 0x824 + n (step down) for channels 0-9,
> 0xe7e + n - 10 (step up) and 0xe84 + n - 10 (step down) for channels
> 10-15. This was found on an MSI MAG B850M MORTAR WIFI (MS-7E61) by
> changing the times in the BIOS setup and reading the EC before and
> after. Each changed time changed one byte in these tables, and setting
> the times back restored them. Taken together, the readings identify the
> byte of each time of pwm1, pwm2, pwm13, pwm14 and pwm16; for pwm15,
> whose two times always had the same value, they identify the two bytes,
> and which of them is the step up time follows from the layout of the
> tables. Channels 10 and 11 have no fan header on this board. Times of
> 0.1, 0.2, 0.3, 0.7 and 1.0 seconds read as 0x01, 0x02, 0x03, 0x07 and
> 0x0a.
> 
> On pwm16, the duty cycle changed by one per step time while following
> the curve with times of 300, 700 and 1000 ms, and by one per 200 ms
> with 100 ms.
> 
> The attributes are read-only. Whether the EC uses a time written
> outside the BIOS setup has not been checked.
> 
> Tested on the same board with two different sets of times in the BIOS
> setup: all six fans with a curve (pwm1, pwm2 and pwm13 to pwm16)
> reported the times set there.
> 
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
