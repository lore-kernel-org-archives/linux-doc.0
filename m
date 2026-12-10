Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907561;
	b=UGmY/oyoWXUaCG0FCs/PMRURjmg+WF/y+Kie9OwHabsgmwsq/WdJ/dQ7R04smp96jNM4
	 VUw65HfD7QzL8LpO4OHXunAdSqaNp+PRuJgNS3TUwUczTaVV1Uuz/vm6h/04tSotPPZbx
	 +n6ScqGg1KOfyi/F884r9ML2VSaRURqSs3isoaeOezmLCXXw5peHUT8fJWyn6ZNHlYLtL
	 Dm9OONzw129S9pZXNV22oj7idgxC67m88gFRPrcDKJgE+kUW6QR8KMoZDssKZmBHGXV+F
	 kiLLllMQjUxdDorKTCFSrCppds2xeADZjPHxuHwFq74/gjZ6lkrWJEcaoRJ0UBI1gFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907561;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vJv2mhP+++EjOt3YbXQ778yVdbzxWmlMMtymaASUwXk=;
	b=Lkqyvu1BUdd9XefgA1U2UtB0oVfLD8uyZWnl5nx43uZ5HCUENMTmsNpTGnPBKj4eCdzY
	 mHj3wyHmdCrHHJognOKehvOkCe6OnrtCn50U9v/ePkFqqYUv8CmmbCTaMlCNaTXTbTHRS
	 +ZqULnw58btSosr06kHLDugW3TM1JwlZlmjtSYaSjeMX/AEgdDBuxAxOwLC0zfCyQHZ1W
	 8GLjgtU5EC0ft3VkkZEAJ1BKvLP1VFr8K5I2DV/yCfB9DOqRBnoc38LYJgZwTIZNSbxYI
	 menSJ+nksKWOgZV0aLbI71HRJLCvYMyOBVlkMwY4xV/vEV7/P/BlfUI4XecIZ203btg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ExhTZRvs;
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7D1606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ExhTZRvs
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=njziA01SBjSI90ltvLnCdlzMEFk3nDh8Bzy6Wiy7h4g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907559; v=1; x=1797512359;
 b=ExhTZRvsjUZ4Yz52al8UXccB1fVBP6gs/0Ti42hHRiboioMavN775zd1+oAXMfgF49yeQubx
 KUyKEB0DmIDzZ58tPv7mU7a3UBgNEGxusOU30NP7SlcQ96OGH8gBuP4XZerM+zdwtqv+yKVw/s6
 Cwvh8vF++UW5M5c1OeAgEEVg=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12d585fc436c0421;
	Thu, 10 Dec 2026 12:59:18 +0000
X-Mizu-Trace-ID: 12d585fc436c0421
X-Migadu-Flow: FLOW_OUT
Message-ID: <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
Date: Thu, 10 Dec 2026 12:59:16 +0000
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Zxyan Zhu <zxyan0222@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 12:34, Zxyan Zhu wrote:
> Reading a physical PTP hardware clock (PHC) today needs a system call:
> the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
> packet, that syscall dominates the cost; on an arm64 board we measure
> ~576 ns per read, ~1.68M reads/s.
> 
> This series adds a generic PTP-core facility that publishes the PHC
> time on a read-only shared page.  A process maps /dev/ptp_mmapN once
> and reads the time with no system call, interpolating the last
> kernel-refreshed counter/time pair via the system counter (cntvct_el0
> on arm64, TSC on x86) under the same seqlock scheme the in-kernel
> vmclock device already uses for virtual clocks.  Measured ~21 ns per
> read, ~47.5M reads/s, i.e. ~27x lower latency.
Why do we have to put this ABI into kernel? Why user-space application
cannot run a thread reading the PTP_SYS_OFFSET_PRECISE ioctl data every
~10ms and full fill the same structure for other threads?

system_device_crosststamp structure already has sys_monoraw field which
is backed by TSC or cntvct_el0 counters, and can be used to extrapolate
PHC value. We have to have strong reason to have another ABI exposed
from kernel.
