Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887044;
	b=YWKvQ/yhKugBSU6JKmWXhayoLu6+rfuxFckFKWnLVX5l92E7vm3K12CrHoj0DNVLuPkU
	 O7rMS2QX/uItfzhcjI4svS8gFEPHv3k1D+dT0xiD2tSfrr8I6JEhIlv4V5xiYy1n/CKUe
	 YF/Yt2EabuB7dNz0/897H+kIAcQLsYB1oW4cwnGieNttIlLsqlPlJZl2AeSev+EHZwq/j
	 LDO1rp6vpSu8AgPSiFhcNjouijR7Mjkmb9SGFq38qOYzRLaYFjlJk5g3idxo6VfYk9SGm
	 h7sVyIWoL/vF66DDai8WFmIH3InSK8giAfuJzhBZhAT+WTS1RpQ8s+GdCc8rBrGnzHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887044;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=IFnB6CDvFZiq3onzUpoPrpFUC6m1eqZBJ4AIlKa5sXM=;
	b=wvEvKsMAXJeRq2bEND6Jlr66PUaYjVVmnspj4ZPK6QvCzkavtwSy9LvRHHqYXcKI3zwM
	 chAiraT83GJ5e+zYfJbmD6LMBPzuP4vw2hg9RDB0jEVo21rY0/592mUv1Htab5q0hOv5i
	 cuyfpuUqlPVIIib3heQWqpavBSiCdTQ3CqKgmxRZklNRwD0e4qjmTvHKQSBIjEfZCGE/E
	 Ushxzgo21m6YHvRrSALSTgyhRR7bs5Ikh9tYBW0hPStA6GQ+uidMoow/aDJ5VoLRUuVrM
	 j0KrJbASzrHIDwnaa7qtVPvV4iyeg1n+ZViqT72/OVEdKoMGsZryQ5LmvosZH6yrC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=s1JA2nuo;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04721606A324
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 17:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04721606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=s1JA2nuo
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id XIyDxj8PHOOJnXMG2xpoI8; Sat, 28 Nov 2026 17:30:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XMG2x86HOdRrRXMG2xOBTH; Sat, 28 Nov 2026 17:30:42 +0000
X-Authority-Analysis: v=2.4 cv=LOhmQIW9 c=1 sm=1 tr=0 ts=6b0b0fc2
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10
 a=WoPjCpCImSOVVK_ux44A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=IFnB6CDvFZiq3onzUpoPrpFUC6m1eqZBJ4AIlKa5sXM=; b=s1JA2nuo+uv99ocoP+8wse7oPO
	h5wK6VChdJJDJmAh21mX8mHNH3MpsizXvhJOP1PGF/sWUjNW/m/Qro0l1ZEHd6gSRwelB7KDiDuuP
	20vVHko47ZfBEvgKFw8tT1F2HS4V9HtQzOmgJPb2Hd2idqQYQEUEqSt+ysR8KVKdRqe9qiRm5GQrI
	EKMVM+YWYyUdjfGSytL+zKaHjKCLmHMAFmFMHhgG9Vsa+NfS8gciED+bDfI3OnHsXS6IH1fMaKJMA
	IwgBKAEu5Uw36BKROf0h/0rmz5vGHUi4OFqVFvopTrpq+LXwZ+eLs1tc6WfvBs2zjRLWB+lIlYDUP
	RnMAMD9Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58730 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXMG1-000000002pe-3ByJ;
	Sat, 28 Nov 2026 23:00:41 +0530
Date: Sat, 28 Nov 2026 09:30:40 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (nct6683) Make pwmN_auto_channels_temp of
 NCT6687D-R writable
Message-ID: <68a7dde4-5a62-47b5-9203-b892bb4a23bf@roeck-us.net>
References: <20261117071645.587863-1-tomasz@bojanowski.me>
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
In-Reply-To: <20261117071645.587863-1-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXMG1-000000002pe-3ByJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58730
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGziF9jSAGlD0G98mvI/RYvUhVo/lKlZAisJm59ii2h5n6YA0mRBw1k6NTv+/ff75WsIcQWH845sPh8XqXr2sozOlw8KscKkqXc6Qz7pOcNpNHO58SjK
 gY2wcuZR2YsCngLvcuBJuqJe8XdmbuF2JdgQzgO+5hUwGq6pPhCCFZexyuqEpNYCeNs+B5rqIk/liae8JkkxjP43BrCncFQy/4f/QG6LV51KBhtCMItEaYXQ

On Tue, Nov 17, 2026 at 08:16:45AM +0100, Tomasz Bojanowski wrote:
> Allow selecting the temperature used by a fan curve on MSI boards with
> an NCT6687D-R (customer ID 0x20d), in manual and in automatic mode.
> 
> On an MSI MAG B850M MORTAR WIFI, the BIOS setup offers four temperature
> sources for the fans: CPU Core, System, MOS and Chipset A. Reading the EC
> before and after selecting them shows that each sets a single bit in the
> lowest byte of the fan's source register, the bit of the monitoring
> channel of temp1, temp2, temp3 and temp4 respectively, and that nothing
> else in the fan curve registers changes. The other bytes were never seen
> in use, and how the EC would combine several bits is not known, so only
> a single temperature reported by the driver on the first eight monitoring
> channels can be selected; other values return -EINVAL. The range can be
> extended if a board needs it.
> 
> The attribute is writable if, when the driver is loaded, the curve uses
> one such temperature. Before each write the driver checks that this is
> still the case and returns -EBUSY otherwise, so that it does not overwrite
> a source which could not be selected again.
> 
> The source is written in a configuration phase and read back, as the
> curve points are. If that fails while the EC responds, the previous
> source is written again. Sources selected through sysfs are restored on
> resume, after the curves and before manual mode.
> 
> Tested on an MSI MAG B850M MORTAR WIFI (MS-7E61) with pwm16 and a test
> curve rising by 10 per degree Celsius around the measured temperatures.
> After selecting temp2, temp3 and temp4 in turn in automatic mode, the
> duty cycle followed the curve for the newly selected temperature. Invalid
> values returned -EINVAL and left the source unchanged. A source selected
> in manual mode took effect after switching back to automatic mode. After
> suspend to RAM, the source and the curve were the same as before, and
> manual mode was still restored. With the driver unloaded during suspend,
> the BIOS restored its own curve but the EC kept the selected source, so
> restoring the source on resume could not be tested on this board.
> 
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
