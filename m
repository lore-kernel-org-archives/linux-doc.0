Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306944;
	b=1RW0Ps2PtNG+dLbNL5mixVjhEuIxSqX5hPnrndItWXqwUw6pcGIPj0vnCi/hY+GMTPRf
	 SlmMU9i7ySJ/LCvATeFgyj8wzhNJ5WCXBp1UChgrsR3sMspuCKY5b7p4UE5H/RdThnL0Y
	 wMKpUtNwANe8VdZyNv6+jA8NU0nDbXzwy8PM2Er7M8tOdks3n4Fhz8cZM5speIrbkWlqR
	 DjCKivWNCO7JCR+xj3NnuJc66+uJDNJlpDZpgUrGlclvtQCjStg3JLuLRd+CM3ndUjzp8
	 rNZzBynm3et7j/x0pLWaZWfNJh7E01/8vxjtV6lCksDCUMBjWciXQyPei1Kn8q0qBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
	b=xIVh7k+B6s4HKMb9bOW44ffahpRKe2T9qXiOzXvTQYhrQTw5PM/lFqsUVWynqqP+ZL2o
	 rf6rMNxOmTaK2o+7IDRTnsZnC3SKVSVFzZWNkeCFqBRpHUUqxfAV1nzidqJY1F3yiAtt5
	 ezygaO+YZW+eIqiQVYDqKUxsBPKKpMhhcnCbexoM+EbRH0iiX6raDqwIrf2ydNb1QWOF7
	 Zf0myJgdBka4ush7QS07KfeeG88kJtHll27eTqXCsEImuJ7BrUWcMC4z5fY/ZrDOVqVHQ
	 A70rG4jn8BwS74i5iNZhriM7YrRV89IyMd0Jp29AXnQPf1kHptnZTRrls8lPU83fl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="qH6Ctn/s";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A73606A31F
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 03:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=qH6Ctn/s
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so3075991cf.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 19:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797306943; x=1797911743; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
        b=qH6Ctn/s9HkTN/ILNdV913JLSm3fkPYfMtu8HA2GznhJVqlyJN6tYvkoRAP6vquMWb
         ppxOkCLLU4+JFK/spizlTlSOuvvnrRll59Hn+eoW0RP882mTU8PYTQWLbH2jp23hbSmE
         yzsv9BgVWJ0S5/AtHE2zV8WmenYfKeLj2PoRwvSESmp45EynXB5lePT5jih+4BMp783c
         EnuvgMp/B4tvohDgg1fWem8VULS4ZALZMq1i57/DC6qd0O8lgK/KtyPpMFh/UDg6vT+c
         BMgGwYi8BzitIJseI9J/mB9ekzx1vlHFf9i80IjdxtQn7Vz2uiGAn87y9LWyjlFvoEdl
         dHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306943; x=1797911743;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Auc+oreqtTFKqlPeefy4owNZBRc6GeXARayZmBpnfHQ=;
        b=ZUVdeHBe79GPCFj1R3vsVYNwG2RrIh7zgz/LmuvYgvlXyrXXDAuLlzL0qea2sFx8mS
         kdwU5bYww958tTNWPhdXpSYmp2iMiPyV1C7oQIPspkpE6P1Jbcw4KVNX+hsk74fPhl2o
         Z4TtyrHKcGSBVplTrD8D+kiSEEW0JgP6WfOST9yPTwKW7286SsAN0tCeMoSB1UxFwgMy
         RiLrsbeGZOP8ikvuIcvYC+7yyA4LLwBGl9bHv4SPWKOL8THD242nO6ATGC2XJ1pEdPUq
         hbZ6MWT+S1udU1I2cLF4zLrJXfhGzwYORNZgySeQDj1GdZcAk7YbUgRyOZgKoScQMkuS
         UMwg==
X-Forwarded-Encrypted: i=1; AL+hErGh6SOQRaAe//cgxTf/j1vH9G28KKDkqVUg6I56OTopw3BuhyL/fbhF2ZZIEQvEv8W7/8uxXNR49w0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jdLVQ+bFZI1crXEDBGdqCwFWBPpgtiS2WrPc7siWZhCyonbdX
	F5p5vcBygWUHp8qb+EXuiDc4g1Ou9P2zsiVxV6yRP8+HXBIDxB+drymDNyxLqzE/PQ==
X-Gm-Gg: AZFdTZeR57v1ok8TwHxuk/LzjgAS8aytQzCJCZZobVinIwWaMl9gktRZTYwPSMs27By
	MEYFkAUqChIfEpog5CzPCOvmuk5q9Kiyi+hFfy2f730hTioLUMC/dHRZWBppBDamaWIpIRzWQhK
	M6yb+iVZ7PsokVHOYyrh2mbUYtpPSqKf9cLCZZO2konmRl/B8L1J6i7L1kz+rNrWmwIyukRjHDq
	zEum0PlAU3pltT7L8InBOkXTcitoi5ovVpqfsQAtHlA6M1anzsxoVZm7cI7FZU2U7fUpUcj6iRs
	Uvv6apGSSEvM+mqCpVDH8yRNpNg988V7c3aGrR3g6zCPdxVCyrE3xHUXb9OonFZCZ06AK5gGd8x
	xXZmo5GiAETSIYkDltg5bqwnOWBzb5QV9/wEnTq8lByXnRq8DO/yoG0X65lTfapEsb7I+Woj3Rw
	BtzRJbLv0HfSd07mxDTfR0gH1RiWkeBpLAzKpTKF3jaUHNP/ds/F+KpkzJcai0CZfwCaKO0KCM8
	rsLesL7NtXpVWzP712vyUW32eTGYJXA8VDfl+AMga/++YSuLolaK0AB2RVS+jGjHbEFtRj8vNzt
	pyULILPaoOZaJjm3bchRE6xPOLu8HPh6CO29TuChshNEcqTRcrx/
X-Received: by 2002:a05:622a:488:b0:55f:4e17:1c63 with SMTP id d75a77b69052e-55f4e171e96mr127282021cf.6.1797306943207;
        Mon, 14 Dec 2026 19:55:43 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603305e7e0sm2410901cf.1.2026.12.14.19.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:55:42 -0800 (PST)
Date: Mon, 14 Dec 2026 22:55:40 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: =?utf-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Message-ID: <10be1bf6-46a1-4d78-8d2f-21cc3086b5e0@rowland.harvard.edu>
References: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
 <20261214232253.2490066-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214232253.2490066-1-tomas.prochazka1884@seznam.cz>

On Tue, Dec 15, 2026 at 12:22:50AM +0100, Tomáš Procházka wrote:
> On Sun, Dec 13, 2026 at 09:12 PM -0500, Alan Stern wrote:
> > Instead of adding a new quirk flag, would it be better simply to read
> > the strings first always, for all devices?  Would this have a bad effect
> > on any devices?
> 
> That's something I considered, but I ultimately went for the quirk,
> which seemed like the safer option. I don't know of any concrete reason
> why reading the strings first for all devices would break anything, but
> I'm not a USB expert. I'm happy to send a v2 without the quirk if
> requested.

Perhaps you could merge this into the newly added 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE flag.  After all, in both cases the 
effect is to make the host act more like Windows during enumeration.

If you do handle it this way, it would be a good idea to rename the 
flag.  Something like USB_QUIRK_ENUMERATE_LIKE_WINDOWS maybe?

Alan Stern
