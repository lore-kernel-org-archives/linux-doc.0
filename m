Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479584;
	b=auDYqtvF1mDGd4CI2C5HxvhDjEWQX3YpOoSoI+4wdm87vA+Fz/R8T0VBsHtDoInz7x1I
	 1BKC7MuWdwwoXkAdMyUQncLpqGkdWBk6Sb3Mb6dSbrUGXRYvWbyk35izi/fUr5Gm1MJWK
	 glBuz2xo5I0lyZ4u17q0SFd1Q/dMyqB3xBSUSQAVr5so/ZfmqTYlT2D/URCAM5SUjPgDn
	 KVp48e+73hY2pd+ivjir7n2Imjo3VU6oFTCayO9Swg0rYLGTwGSybqMv/+9KNoRhIDGMN
	 R+QmbfNgFbebUPH6DBj7MkUbKyURv3i5tk7T/dizXvAkh5NIvmoSMcZSCAkvPcdEXlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
	b=WzjxfZucyfLZ01P0yA2UJJnleYZ/nb5ve6/0hHJmVkoSB9YdY7b13U9yjELUUKQQGB9P
	 M33yjQtKIi9ZIChu1Ak0JUl82GcUN4t9P5vuC3qZOJLV3oVhICfaDgfv9gfPUk1OvUaYK
	 TF3ctRE8rAgahgJTPQFfc5F3SvpWQuVcTpnuKIaWoHcdYLAyClXCBbY0O0mak28SQmEKa
	 dyWO0f9RScs7mXvbL8+h1bk4iUdH8Ch45ouNrs871Ke26kuFk4qplDSsHc/LWTTqaxt7U
	 L+mfpoUh1rL7mxR48SectXlGnOK9gdmsh6Xhph12LadE9JKOs0cc+y8/Kbe/3Jqi2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="o/E1sHVZ";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BD5606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=o/E1sHVZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso2998684eec.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479583; x=1797084383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=o/E1sHVZI0a4mOPWQuxs2FUWVakwq3yKaP3Lo7P58+oMyL/0qsWE8iZlYkTdGo2eij
         AYhaxtRcdMKSCnAbUsCxkZg4vF30Q3tZOCjE+HicmmzyOVPhoiEufJm1EuVdpo3yIZx0
         dHRMo06fYsbCLiaBj5H0ImSHWXNsSLcNAaAeewVAtZaEwPgpzFcJmboGkceF9n4CGgh/
         +A7L/jx4Gdq+CFBRYNyh+XjDXZ8NNHQPXvhGmMaYmLz7sJi25Az2zCo5b0GWw9m7fCws
         N5bnL7agi0VKQsvcwh8KH+y9rs4LUXTR+fDnAl5TW5DBIxKssFPkfyJl+qkhbPIDvX+S
         rv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479583; x=1797084383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=X3E/NFDkzgI2uaGrPAxzKtx4AsISeFXVHTQQUHIoV5fk8mwdOhy/5PQSgTxkpxE2Cm
         ermod9uddPQUZ2DUL7T8jjaRTNM4Yjj7GFVnPdIyto0J3bWvsIZ6EPs+OoRI/QCMobtc
         CiewBeVl8YDJMVPdTu1EnQsC58gKrZoSKdL3zOljT9WIOLzNfQJvtdpPjHQMR1Hj7xE2
         afnuGAQZjZDC/HLdvN1VTPlNwa1pQ4IL4RWidnypqU/0hSu2hpTOgPmxmNyIgzCJiTPP
         G56exJDBsBp0DXFLtYHfhCu/iVixD2GpaNRVLOM5P1jfwKVo+73YOjv34z8Zeu0Xj+n/
         JbFQ==
X-Forwarded-Encrypted: i=1; AL+hErElOnxG7McmkOrSvlPoVqDmdmwVsLUM3nzryZgZk6IhLLkyPJT2Z8sCNYGCMpgx/fXGT4w/a5ZRROk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsCpZkFUJbHSMU3vfotlI51nfwKdiYHg+W/BnY9cL7Fvoqye3q
	BiUwl9WHpnKKi1NC/uaRicACpsnViIK4+hmPrKhJKxo0qGZjZ/HdPlwaaDkAxaED0Gk=
X-Gm-Gg: AZFdTZdgG+KHuXzjEvxZtezLKQTEf4+6Ku+43kGZ8GsQocaDTHpKtm5JhUMOoSXgY5J
	ToB/TpUYXqKs1EIdM4URgD3qsrlToc8OmhhUV+/5Sj3zZh2YR0tXZnoHLklHQgNP7tzGQOr/NI8
	qvCF8QQJBlMH/R/n9bNV+23BzKUWY2AtgzMItQDrLe9fPnxhThx0BPyiwH2AnFkMzG+Ah2Ftu43
	GWSRdTO155a+MpSlQC/cQJxCAsJtDZv+K9WJ6GBaQy13071wMQAT0KrSw97hHR/FcxpmBFL44nm
	cwnhT/H4CeiykggDRoeCZAMRJbHx6ZDGBagVm93QzqlzQUwNNZuZE2hJegA31Ij6gtW9BduTReC
	hwhDNEWzXkuYMVsHK/7DA6iuhuIyFxIuMMjdW37hQiygvdDW5W3ZYIJTcOEFy+7ez7uNXqttfvX
	y5+d3wcNhuExJgKISt2a5qzOZCigEOaxKldiMn2EwnghVnnXrwXx58LEgdYrfsiwaQidfUkXg99
	3Xy7+VEVrUFC+LGSCpUSKpuNxbF/aXzUdfJSKvGUalsrca7GpXp0Ts/68vW84U1zGjoFClKkS7r
	g5cF+j4vPFvdG5TVbPSAW1IdWeevHBPFgARNmmPWWnCVoE1AHZO4P0I+hZYlpTFOofYLUmq2aHL
	J1iifn24oF0WvU1aDYfVf9lhpgOsQc6aGKoz/ojyPnkwOWOA=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr4426687eec.27.1796479582966;
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27570895eec.7.2026.12.05.06.06.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Message-ID: <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Date: Sat, 5 Dec 2026 07:06:21 -0700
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
Subject: Re: [PATCH 1/2] block: hold the disk while error injection delays a
 bio
To: Haris Iqbal <haris.iqbal@linux.dev>, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
 <20261205125510.29717-3-haris.iqbal@linux.dev>
 <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 5:59 AM, Haris Iqbal wrote:
> Ugh. Apologies for the mixup.
> 
> Please drop the patches marked */2 (this one, and another one), as
> they were an older batch and they got sent because I mistakenly used
> "send-email 000*"

Please just resend a prpoer series, this situation is enough of a mess
as it is without potentially having more screwups.

-- 
Jens Axboe
