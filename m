Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401348;
	b=ZHvA/iWG4JglizhZD9lIjg6+roRis/PxIV8d02T8VibuqVyGnvCVkxUmHbOULRbXQnvW
	 4CW6dNQTzDsQzMByyikrWWy2XHkrW9qdiKqm61rAjN1ax6UWVrShn7/s9qxuu69tO4AtZ
	 A+GjvHr+7AP0ifD8Eja8VnfjC+8d1wm84ZndoSllG4Kmpk3FezWSy0YJZ8QXc6jlWoO+z
	 HCQxsIjT1z5QJDbQhv3F5NSlrEg77m3vI6yIxz2Op4LAs8gpPcjmr6yKosFME63eN/1ff
	 j0LAS5F42OvxFTMHZD4FA9AAvKzko8BufUzus+G0Ca8qNEzSnn+8DcRrEEe1ptbO6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401348;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=hda6H5Looi+nSirkV669T/Se8b25OVaDIzubEnQ0hX0=;
	b=QTWGL0WaDlEjnxJLk4VljLT59rBS2swXlled4cnFXnkBV2S3ScCrK6nA2FipMk3BT14P
	 Z6AwYJ+BenuuTxYdNm2kym8ICDsEbGESjR8KTuop2vIJJYGT0q0CJqmvMt0lR4tt4aw5N
	 wlJF/o8Xp24O0GQYO46SopsUWCiTPsTShGo3xwSWdN3dlsqgeCTXNuGbo7UyL6JhKBSdh
	 ycA/FiW4nPQMJgCA06QNx8m4qOWWyGgRQuhj7D/xqeN21R27Gus8sLgKy0lNVkv0e0WHa
	 IRyFTqVIsJ210YxZ5aIS0F4/0WV62+DFLkJLegcvttRPIh88oDWEjy5vDJq8ztuPcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=DtdoQjkS;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EB8606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=DtdoQjkS
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id dh7Tx2tpVyb4YdiCJxvQ6A; Wed, 16 Dec 2026 06:09:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id diCIxGArxxnYNdiCIxziD2; Wed, 16 Dec 2026 06:09:06 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b222b02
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
	bh=hda6H5Looi+nSirkV669T/Se8b25OVaDIzubEnQ0hX0=; b=DtdoQjkSpek5cfq8PVtwiBX0P3
	t/sv8qEsbKGaLNe8ILETGLp/H7qJ0TDZM4X7aXioUIuHNmX82229u/q2WRjc2eiPithNjdSV58mhy
	O1OmxhVUS9dGVRkxWdlmjQLOl3VG96csPp3CBSKuTB84eHuITPUvHbPSzzvmOQPqk5xbLlbSka9yp
	NToTV8KW3TAP8jik9oQWhlbhXO9wQDHN4R6ynJaKhRVfC5J5zro35HjqWoW4q0MrWsZdNzstv0KJK
	oSDTzOgbyvkuCMwoMrKyLvmGup+TfFajJtaz8xiLljgoaThqn1jzEbiM92A4JM22AVOgFNLwZHTsm
	eWrCy1iQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39262 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdiCH-00000002qTV-14f5;
	Wed, 16 Dec 2026 11:39:05 +0530
Date: Tue, 15 Dec 2026 22:09:03 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: bizzehdee <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with
 NCT6687D
Message-ID: <3b82aae9-2fec-4816-84e7-2d16895d58fc@roeck-us.net>
References: <20261215221920.147435-1-killallthehumans@gmail.com>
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
In-Reply-To: <20261215221920.147435-1-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdiCH-00000002qTV-14f5
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39262
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBRVVshQiID9ykn18OlAvT3GRUZAVD/Wzxi3wViGkTLm0aia/wT+eoiV9SNvYWGIRZjtPN/G0kSD/i5O0b0IU89K+KojI7SIqYQcgzFzTNX1AN0Zqswh
 0hwQfrxLN7XrTeJT2dJkgF4DZJPqBwK3U7bCN8z+ZjkJp6FxtRko4oVXde83MQ3ppqi1a4DI52jYp1xAHdwoEF0VHmNLENbmDn0EFTr5vrVtenVohnVk7ktd

On Tue, Dec 15, 2026 at 10:19:20PM +0000, bizzehdee wrote:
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
> Link: https://github.com/Fred78290/nct6687d
> Signed-off-by: bizzehdee <killallthehumans@gmail.com>

I can only accept patches from real persons, sorry.

Guenter
