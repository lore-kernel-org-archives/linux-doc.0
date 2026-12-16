Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409450;
	b=a1rmhyGtIWY+jKCL89GQcGjugIzuOHppPdQbtu1DUmOtSKr0k+5xBwbWja/237yZYgCD
	 VL5BMUCqS4xL9x0G4Aaj1Dx9QgrBuI0ZvQevBBXAeoY+E1AJr7M7SyzOEs1vjIEdIfbz1
	 /l9EogF1XkjPB26O300ycNIRJ0IW7d21rZu2mhoWNbkgk2N5FUYqhm94MouXxGEFYmRpM
	 qNX34D36Dn8HKixsmRNMMkq1M9H3upExW2hThb3AMWnzc+vmIdPClYq19AdWIEiw2ozFY
	 Bdeyf8AoTpfIzu5Pr1U1beu4rjqBvb/k6wPO1au2cgvXQTiBfhiI/eS9ihkynTlszGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
	b=Bov/ZWerUBTrcKAUfumsJgF7Hmqpm7fWAC9s5Ud6vFZF4AMo6dl9I6dHfMO4MJnnSiwu
	 Tdd5tCkKirx5VS5X3Xj9fb9HekJwq83ZOqRArXxSWlD/rMQyWeL/KR+YIwjTdNHQmD+mi
	 vwTSL5kCEuOIuh+46BZMfNcwgvL8WwS6Iys/lCgA/jPXiVC7aGglgESlkjCuR+YfES2rq
	 amzmj8anFfQvGqXcCHE/HSxE+KpWGKahCl55yT+Tme6Q80T0MXRVopI1CanCHvaMMy9Oj
	 feJkMd/Egb8sDUK21+bW/FtKglDNbx/nMXq+5W6aG39yo5wUd/6s5V4/4hS0jl5olsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77EF606A321
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77EF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49412eb1474so974845f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797409448; x=1798014248; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=EPLJLMl6IeNs1KugUKv4A5uszgQhydAyUYxK7t84U0ciC+ttpj5ewlw8kEksO/3vAi
         wkb8+fL0pBHoCBe0+/I+jgUk0SAwp32MBLXoB3rCelzCDmU4BHiw+TXy7y1EcIBVwsp3
         SDFgHy7ZK3QONtUKwaJV7TqXrdYfIIX8nsYwk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409448; x=1798014248;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=gj7MA8eQ5JU2KJGhxR5DMJdg6cnMPoIK4lxu/kM0M7FP4q5pKMBPrgulZ0ka4N46+j
         aRQFnDmE6GBDrYkjwDiCDir8lsIbFK46JbTQRN6u48Q/BBEw+2jWMxB7yVhILLyuNyMX
         +dhwDdSgkyPyoWcueQntg9Lc3koimlZ5iNOsL1st4q0rrOGBakSkFinVjflL+HKZ/ihv
         4ZESB9E69WvKUItkGcHAfkJ686JpMBx855uu1Shu5f0J2HSlkVEKGsD/61kbWiUT41M0
         gNEf6byBuDonm/VxNI3Jt3aiqCWWpg+l7do6rsIRKliKx0RbgA+gxZ8qkvpuAk3SHjsi
         yNpQ==
X-Forwarded-Encrypted: i=1; AL+hErHwldJZUFOd9R3YNKynpJ5cHlW4QOB1kbfz3MoBgKT+DMLdxG+FUqVmB1Rizn89GT0P4nECC6JIdtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcIuDM2bp6ubE8guAAY7nS7apZS96snrAGP3yJeaw+9AiGw6CC
	7tfuOeYRIkxj9/Q2uRY1gGrVmVCalTrgYaVPtkOCaFkZdkMZH8PW1x8Lk/pf13tuBH4=
X-Gm-Gg: AZFdTZeygpDGEVsMI3AHTCwPqg04HuEUQcW4/w0F/6csTym/ySX9qRAZxYUIdp4tDwN
	XkL0SRvrY8UxSgp2sTnQZ3GEVmbhoF5QnOZ2WJg2FwCHINonOc9irldt2+tbRJ3dXL+/4a+1fXH
	MAWneIFEBElkdlcIlYWsijWlLsKtcAplePFQfbjHql5xZsosMQ9AjyHS9tI/W4y5IpVK3iVEbyD
	+v+nUftMD1xc1+MY8+mhL5wdz5BoC7bocuQ/zSBxqvm06jebkz2auNREqAlyb9uScC0UIyUXLFy
	8I5+rpSrgNEVNIZ0WfQId/gKuR+a0q5Mk0Q37NRwUB9AMER75F9el1rRTDN2TkuvpfElvLXcSvp
	wF6snVsFT2plf/hzqxs8POBpFfY64e/5FQK71AgRVqgrBA/qfpBLpq959QIYfXei42X6ojOkwzj
	dUWctSAR0rYVWuF1yf4NHslf47KhA9aYWXetUTr3/bqZZROzxs2AJURLFf3KrzHGFXop64viCpQ
	fNgGPrMWJONo2hW09jW7WZOPKoV0Tr36N1VMrwJzxpSKyA1N7/lFnlaRBdMTeyW/eTN4maUuwCF
	vPotPBkev3LguygqKQpIZliYmN2YbO3qjZ7X7at9GRKdFaSYQpK+bNHGCff7/4FKYsx1qYw8xJK
	aTAX5zI6mPR2TLlkc2vfpsIO3GMdLQoDH37th8DxRQe/HinPZnA9Zqp541AR6+HLBKWtcX6E1Bo
	f6XM3Hp5Ko4s+jDMuhT/J5gaJkC4uF8Rf2Bh8WIFxx7+24/N2kn//bdzBE694y5rRqKUBfvXaFU
	adaEBWh+LWzXjYWU3GtP23ZVEdBGba3Sy3Lw15qkWW35hF0JyFeyWI61RJuwt76pg==
X-Received: by 2002:a05:600d:6510:10b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd971ebe94mr952085e9.20.1797409447976;
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm120624535e9.13.2026.12.16.00.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Date: Wed, 16 Dec 2026 08:24:04 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
Message-ID: <ayJKpBwWfTEwUjnf@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andy,

Andy Shevchenko writes:
>> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>> -		 name);
>
>Is this a potential ABI breakage?

Not really, since netcons_<name> only came in with 0d97bae9abbe
("netconsole: register one console per target"), which is in net-next and
hasn't been in a release yet. In every release so far the console has been
netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
changed that. So as long as this lands in the same release as 0d97bae9abbe,
users go straight from netcon0 to netcons_<index>.

There's also not much that could depend on the name. netconsole's consoles
are enabled without any console= matching logic and they have no tty behind
them, so this only really shows up in:

1. /proc/consoles
2. the "console [...] enabled" message
3. the name of the printer thread

The first thing to use it as a key would be /sys/class/console from my
per-console loglevel series (which (unfortunately!) isn't merged), so now
is the time rather than later.

Thanks!

Chris
