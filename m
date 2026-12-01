Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117518;
	b=2vqB4ZT5hX6IImAQssQ+wS19d1j1MMiytQ6zCDvfYOz8imAlbdPQbH6ZTl09FH2EP/RZ
	 ZRK2MYljcmftq9Mz2lMQuI3cdB2yvek3ZDvYTQLlTON8RS+3mu0ujKmesPdk5fOtSYt+H
	 MqyWw9zGIM8ZDQcvQHOeTyASFxuYxeOlGj+5xtjqqO7cWsLRfVgpzqo2zcXHXw013NHdv
	 OZ9M6w3ajaK/0pP1ogIR7deP4kskDn97p8pP9OsEJ8XZgL4jDZqHsO67GhbcuCknpmTX/
	 ce5EztWEeNNklhDGZo3OGyYWG9xLM+umm9eit3E91nBVQkmuL/pfzkr3Zt8qQorTJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
	b=VGS2ab60zFEctVsniJsHFQfjWygLc4o5O3tmbYNapFsGqi7ABiM28SxCSA1W0SOqs/Wj
	 +hTqI4TZBgKf/OVLsAJKmP2L66xNxeMTt5qaapnT/b0+XbWLU045EsE3LQsEvvTAuXoI2
	 A4d7M7ZlAXP/tr75B6mtlJrH5Y498E2y3mKNPGXPS9fla9ttI+rbYZovwZu71scDRhnTO
	 enMO3VLZ0eqqzUdZ9xhrrj3O7klcbbmntQNRdYJzO9HpjcUUlQsbwG8RdfYw9PUDag1pq
	 Mrt/eW6Ecj5jC2OMyURlWWrEaYMPgWgCk9DLTQXK8jIKywloB3LmTSy6S4UORW6siTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYPbQ8hI;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB6E606A325
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB6E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYPbQ8hI
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efb7c0225bso22736705ad.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117518; x=1796722318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=cYPbQ8hIH2FrHlvcy/iM/OAtAJZns5omy+Vd2FBTLzV+t29QVYJfSMkMfHr/Vjz+zL
         Tm5k06+2hjF/Brp2k36v92v8k/dEs1JpmfWM0D3XjR4z1/jTjKtpgWLojVKWQk8MpV+2
         BgnaKGVWZD2q61sUPUBPJHnbcJklIYxcXUkVBFSgvRv1Wgd6cNZrXdKzQwrbd92JSaEX
         HcDOwNp7bDVoUrHm272uAZm1I4kqAWt5GR4SG2wppPHCKbi+tlb4yI7TFPzTLu4mdJuv
         9XjfQuW4/rWdsvuyfBg3oVxQBL66Sy01mwObGyPvx7MangFtyAY9kXRatiAfEJdBLga2
         nS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117518; x=1796722318;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=yZyoV4uzBSyQvAfIMbaSGpRTmqM7HUdWY8aubA3UCatNHqLcWJ2D8mSG5MouuEel9y
         E53y966s1MiFWr+Jn/aye9051Sbhj4e5FT00DcSeAIiDDXkicXxXU77H2GnCQSFDKlgN
         t9J1S35ojUFsR8E2mTYa/z1IWpMBnFF06OVX7U0sb29YYruZTqamF6ZUzls6w/P+bpjW
         CdZS81vy0g9duZ/65cfbzlQXOnoa+Wh0kmn7qh1vaBxlkgtcn5VXDO0DDHvygV0r3jyq
         l296JCXsGs3T1kw9rR2EFxaICAyBfF5rw/KILS16yIKedoqbCBmcAVgN2x+Yz9bBE21e
         9jVA==
X-Forwarded-Encrypted: i=1; AL+hErElmDBew1Pqu/C5gZqhTJ6Cz1dPZLyZOUvkeYiltkxgoYbXxdbdkR7Y/6cSXFiRBQiQp5rgM7Wk7Vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6z4/VnTiy8oU/JEO1WNB4glTV2DTsYVU50wqSK39nSlNUT3Mv
	UKekCwVbg3jUMMT5Rh6qr4GZgvdOvU/yLsX+XkpiWANkoZue9FMbCiRO
X-Gm-Gg: AZFdTZel60dhtCeWGXABD0tX3GjoMDlxmprVIeMAweWlYieeHh6q2Y7optTvHfbJzW2
	Q30k7smXT8b0ZobOdYG/saYOSk2+elPWjv60WcumkZ1gVzaFEt52Dr1IUSQOVfn9oVAKD94F7M7
	k8HwTeF4UwXS739RBx7onJo63X6D1IbI3F26bpi8xT1dKW4Me9HLfxKTYJGWos9rgEjqWFgzsVE
	WsbMua/FSDamVOXOqf8aBoS3gZKvWkJwmB1DySL+lvCgoCg2nLl5032pFsaRlhvvIxBVOwEx1EC
	J1ZbVJcPX6jErMNx2+H0yIJkgwhNYgnG18MKrL9bqcnF/15ExiRhpmj6sFr+34DLB4zBByDxelt
	VgO8TIXmGesldtdGl+AqYWiYgmczgoP2ywj5B5cfUHF73GhcdcEuQoGs/lsKcS2nNCp2zXJBLO8
	0OsEKiLQapZSdxs6VN+KM3PvvVFN/GeWlKBiRdl1ynY7An/42MxD4ZcMN4GmjfaC9G5P+gKB4yj
	GE6WOdLqV/K6gDIyCLWfBUkg/MSp2b6w7vzAa9KmLtbC2BTsiNhOWrZdATbgzHnsBQaF8Y741TL
	d0VUinwXcfiFIslpwQ7BYHz6mXAv6EVXmThXGb8C+LW4lYo=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr23651806a91.26.1796117517816;
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm57819114a91.6.2026.12.01.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: darwi@linutronix.de
Cc: bigeasy@linutronix.de,
	frederic@kernel.org,
	john.ogness@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v7] Documentation: real-time: Add runtime tuning guide
Date: Tue,  1 Dec 2026 09:31:46 +0000
Message-ID: <20261201093146.807098-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw2VBdwgmYWvwnN5@lx-t490>
References: <20261126114102.615558-1-w1355457260@gmail.com> <aw2QbdKENwxOIu_L@lx-t490> <aw2VBdwgmYWvwnN5@lx-t490>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ahmed,

Thanks for your review.

On Mon, Nov 30, 2026 at 04:04:13PM +0100, Ahmed S. Darwish wrote:
> I think this should be 'expectation: enabled', with a severity low.
>
> Then, integrators can have the freedom to use rcu_nocbs=, or not.

On Mon, Nov 30, 2026 at 04:23:49PM +0100, Ahmed S. Darwish wrote:
> It's nice that we're linking to the official docs.  I would also advise
> adding a small real-world example related to PREEMPT_RT.
> ...
>     isolcpus=1-3 rcu_nocbs=1-3 irqaffinity=0

I have sent v8 with both changes: CONFIG_RCU_NOCB_CPU now uses
expectation enabled and severity low, and the CPU isolation section
includes the four-CPU example above.

Please let me know if the example looks right.

Thanks,
Zixin
