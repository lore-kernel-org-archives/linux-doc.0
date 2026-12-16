Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413816;
	b=HWLKIgiwDXxLaLmQOZxmo7bM7HFRiHXHtKUAZiYwa2jr1mlBaWy0U+R7MKjhoyOJC3EN
	 s6FooztwQRksnh8xs7AR16hGimOxJhFdhmJv2z2GGi8Y6QiqdWXeNPHD8EuRhv8pWOjVZ
	 voX/+SirqvSUcbv5kdJ8HYsajY6349HxiW+vXuJStR2SGrx5yNpAHdCAQ/3aaiQo5iwPF
	 hqBj5tXJOBijzEZyWkrFh1yKRp2IHInghrCiAaXjjY+rGwx4+mJKYpwXWloa8tU4Tq+vN
	 y866llYkp7xa+pY7SF6ypWMXEZ1gzAIymfLP99zw5KVdKKHnv0O6Unw8fY1uDbQN55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
	b=Agob+mB7PRqUOkpW3/vwtW5/TuLu7owy1Cezkq72tSLX+7+qhbdEaWitQxh/WDPAYSNQ
	 tlNILI205HmgrG5YOI+v35cO6PsPBLe9D/TnPh3+MY/3rLBg5FUrNcbQrXQNt4w28XlSX
	 M3MEduCJpV7XJsQoOsEX9h3MWEw06DIX28QO7SpFzgsfhq2U8VXUlACoJp89ibvFyu6Mg
	 4KxS38k1kxAOZRavw/Suwh2q1L/Cf5XazYJZ3Vrq5Wb0TtVsZo8GyOQPuMNLO5rI5gDLp
	 yulZO5IYA1nJ0ECa5AJs2dK/HAPTvaNfERhh6I380eqN6RydCf6saBSnqT+rxDSxCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB654606A31F
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TawYTUal
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1426325f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797413814; x=1798018614; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=TawYTUalibnP9uOkoMSZlM8Od9LZ/LbFUcxJBOk6e8uKttxJXwfglp5KHe6UvDTfrK
         Uzei01X4cb+XAy1ZZtzhHlE1GR5+wFbebca86yq/M4Dv1bPTmRce1tIrxE5nDbDLptG+
         tVVeQbOZ8hyJ5eg/AcrPmQUVQBIqn5tFC9xPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413814; x=1798018614;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGtd1q/ZwJ+Vm1178wiMBfMZBhk0iBlT2XuDeKhqQWA=;
        b=u0uGiwEfHJxCZUzq+2xrW2SJdvuWEL5orHXyhek8NT5OWKAnitGol/PNrWZ9jl1LlT
         78b6DzNXpy0O8IwK2YvqHO+XXUfUdolcd1g3PRC+Lsv3MIbtYvS5jxHNnoW67w1pCAdK
         ZTxJ4tbwBIW4P/w4tkOdMhmuKbuud6HeZZV5DzR5iA62T81463FJ4Ab2cCh/x6X0OdEc
         jr9NpMpryn5uVoRMJKFzMI4BLrrj0aKCp4DbhATs3AdFffv7i8J0F0v797RMAlvIuTZS
         5Ybuw4Uh1T6wDiREavFruezv7GOk4iKzWEwNuLNnGWaR+Ig6YHcQ+kMrCxf+Rd9ZzbKo
         /q2Q==
X-Forwarded-Encrypted: i=1; AL+hErFEu/H5qHPt+5vW53WfnbeAqlOuxu3SBZ8GOqBOoM79qg5DCx5tSuip9cAV3WrGhKyaST3vsyklNNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFYzvg/KRpvFDaRDpTg+SNvdcQpiqIQM2Pm+NioZ9E0xZsf7bY
	fEjQFthY5ErqzV5yMKQHaMblXob4H/AiZkx1nPIUDwfFI0rewF8TF+YUc7kG3ORYIrE6EuTxPeL
	2HRH9INie29jLfKk=
X-Gm-Gg: AZFdTZeIJlaSW3eJE9JMX4kuuZ05vo4fs0UWmTjRHraRwbpaZtM0cbfkSC0aX7iWG5Y
	E/i9x9my0OW3zJ6rquZnVONzqFvsZbub4VSrx713JwiOj38cKnFaj5TvMNapnohlhFyuxX6kff1
	Uoio7h5uMtO2QZfeJZaY7s2C2zNzllSiLQEPpGPFU/Qpkkjw6Cm3ctzCIDBE0tA/7XT+PhuZTs1
	qa4f0Y/SPBRdx5PRNHq7BgXB7diTl2f/QWL0b0aFSqTJ3ou2TdUgMIKTviyPrzKJ8ohFpujjvO7
	4AbTC7Akad3iQ4AZ+eQBR4VEtY43pd1gBNdcyjgJtbqbOBKITSDZuDDv+rksBcffbEuAKiKMk/3
	bjqpy8BktYiR7sTaJtksqcbdToFeGtm2XgT41uato4yHV9Csypl2BdPBCk7b0Ki64kHjyBQjGVE
	c7pmaotf3Wi1mvq2CQ1ZnJQgMQ26XKYITTpk5NAnqiS5+RR5r/F6+zduXCswdfbq5wCkML28g00
	QthytwLGAmbKG0ySI2kc9RJ42BdERUMy44SyACYsJhaX9tSUitRC/exCYtiT68Og8OvVvqwAeOB
	23Za7iPQBnyzq/CR4NbihPq7V+NshQVSJvrsfoNqkCb89VUjS44MPv9N7vCqQP89B8e6MEtcsgs
	6N7FaNpZ7FMoXrsfXJXKVbKadrvDKnuhylXR0Ln8v8J4gMZklo8s5gdbGGgmI94e1knuXJxPsUV
	zLEivc0hezgfLnjCjFcoTR00T5PeobzBkuP0BuyekWvvOMFiO8H1tsGgmDS4TlYSyaooWIwl88/
	NFwYcfjqP0KEZHc8Ur0nbE14AQm5qBZzXNd/IMmySZ5
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2798388f8f.40.1797413814214;
        Wed, 16 Dec 2026 01:36:54 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm4289568f8f.13.2026.12.16.01.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:36:53 -0800 (PST)
Date: Wed, 16 Dec 2026 09:36:52 +0000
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
In-Reply-To: <ayJXFtReS0gBtPGd@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local> <ayJKpBwWfTEwUjnf@chrisdown.name>
 <ayJXFtReS0gBtPGd@ashevche-desk.local>
Message-ID: <ayJbtNe3XTUDfMOz@chrisdown.name>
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
>So, everything that depends on it from user space will be broken.

Hmm? The renaming in general comes from 0d97bae9abbe ("netconsole: register
one console per target") and not from this series. Or are you referring to
something else?

The commit message for that series already says that console=netcon0 no
longer refers to netconsole and shows the new /proc/consoles output.

Or did I miss your point?

Thanks!

Chris
