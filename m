Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609250;
	b=aQpOmKJSvgtHkOX/c9TC9QMYjEKk54T+L7j8+zBNuoYTcdwZuMMigbbjhJKfaXomTs3H
	 0pUCQQS4yswuLvkZDmcJ0Yjx4FRMQxOa2dy3TWIVDlJcDazvUulCobuaFqZ/alGgBNPoH
	 CY6yns6qTC+hxDyNqvbTGDLvUrWfWZ/PK6i1dw1E68291XcZeMuXbIa+KpcbHZG5HAOtt
	 MChm+eEYOEgWolkkovvwtsNHu+6U12/GLHTszbLgtchpUk+wygPEEAXvpdkBWl7ErcWoD
	 JG4qX7hdAcHQhnNHiH8iCrAMU2YtvnSsWmZhElGjrXKbUsCcOtuVKwaVxsamvTzm1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
	b=C1U3x6zEr7U0T9OtK9B163OOPA/hp0FQ3t6CIFkUX9qnh62UVNKo8bg907/qnHXnmslL
	 L+yxEjidPi+U4I+8I47+zUcw5/wJOICiY8FRxLGJ108dXGwKIx827XwKE3ZvINdjsxQN3
	 k/uPoj/gBSSMlqLDDbhqegokpfKJPqEQrEYJRkdyiNbtOb7nFDHaygutkE0SmuLx7NNYY
	 cVq9o23J7m+A1a8rv+3ihHhD/e92uMN2KUnUilq8SYAe6DtH9FSzH8Nx7Uvc//JKocNgv
	 8V0v9/TdNzRNYZQCBVvcF9yj5WrAEKEOgoOH7Fc/S/wDHrPHAcUbge/BqIInt4g8oKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E7606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-864aea1604bso892331a34.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 07:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797609248; x=1798214048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=a+9fpAz89DCWieWGnyqgK9M4cKLeTiRLJHP5IKvrtpZpitw9QuAeVTq1UYMaWDKW/u
         iLKYdyFOygtleaArcDnTPiJe3ebpEMf0wJFhF0FJ2u0iqIa+XKbk2xJkFmJmOQlpBO3E
         B+NRPubGuZXSRke+WelLHAZNG5ienFv7g7ixt9OxJRNQWKqQI5dIYqZaOzeZmecErj88
         GkDj3QAG0jm6uHfJC4wAQEwlhPjByIznxJkRBxDgOqwQrU3Uovp23HcwF0aIz0jLW01u
         uNorDGtI/7ua5bka2a1iWrggTn41/s6Uw4zsobqUYtirGCC7t0o1FbaBVude54ORTogf
         rHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609248; x=1798214048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=VWj5PHWLnu4LXGHv67DVNP8MuY8aiGa5fShf8P7WWsmjOb5JQgt6w2CzGw26mq/hlm
         0jZNHiRtcWndH4RTYTHv0w5+pnMlZ+l8wZ5kzYfGt9WR7KcckKgpirHyLAdMxoM8HT6T
         0ANK77Uwg01MJzoNDNDw1R7hQSsJZ9V3MCmx7n3nVhrwoBQqVhf+/8tNe84omlibDrsE
         g6VOcTGAQ6ygKTnLGSeDzgyXIGfYaXGvCI1CRieKJGXuSXk07LvkAeQVjvE93gNcPumm
         8GzT3ui0Y9CzCP/mnblTrk9JAYfUap3Lgu088w/vWme9Zkzd5mCj1anae3/lGxJoCRET
         xcPA==
X-Forwarded-Encrypted: i=1; AL+hErHFlwCDEAarCuGPcbE5JX8kMsQdWQMaIAcEN0e0UX5znTPZ56+wBxQCWIMRbHVSlPlFGyVgS5qAEtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHA451tVQ+xJ7mEntPlJKsb7Q3R8eT74C6eBQ4hd8CjkzTfPPw
	9hF/meTkmlGxNzY9vO9IKIzX1wjJtHJ907iUF4CiOWvxWeTAjUrs7KavWo0hqIuyIps=
X-Gm-Gg: AZFdTZcRpv4V6dZ4doP2219Sx75rbyJDyXBaPOxDTpoGXqWNq22Frgh9PRgCKTDEeik
	dMiP5uHLEFQmyBacjFgPJlimgZXIsxUHwiew5ZPdMZS7vOvqfl+FcTmb0ugpzFNGFjDnmteNOv1
	Q2Q+2mg3GwPrEKWbdrKGNQgbwJMWdMgEd8Fwafku52H3IvGwsrutNfWMMBCGt33fyr4azwvAzmr
	+rn4JilwHst+NvX4AmvZ4AsTTZpF6JbDvaPv8j3YcfJPfqo+E89cdiZZKBkYr+WiYYrZZVyoeJG
	+f9+eAZGT+rLsQ9uQaqUqlKpfuVw3QjA9AybZv5yy5p/fqwXuypRmw29LnomD0zuOVGS9mLk/Q6
	tyqs6FoYg/SAP8U6oKqHV7vyicBw2zT7Fyg1JGVwuv1Yy0VDLy8zYCwm2YtzbLKyI9RemqelT+n
	7Uot7w85T9GTzjB2Trnu7Dt98f9R6LPN02eQqo+7MZEQ/jfe+fZcdRANGSh463pqYy1xru3U2/C
	3F9w3xQrGe0mnvgkhifh9dOJok6eqkG4yiwsDduDBlqBZ9XO/nEGXzYXPI/s1XCLZ+zp1E8sIUT
	01ZSLbBShwBIOEcE4UE8URcRzKmU5ugRuPPhJterIVGJi8BYLc+sywd6GM3taE/1GYOTyPXHBPh
	B+6AjwqsZ0Dt8c1KY7SshLtoQoLjBL5nl/bS4LR9XE5WuZCkObIz/UTup44bPknuif6it
X-Received: by 2002:a4a:ee04:0:b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-725d510631amr4030217eaf.36.1797609248331;
        Fri, 18 Dec 2026 07:54:08 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm10802622eaf.12.2026.12.18.07.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Date: Fri, 18 Dec 2026 08:54:05 -0700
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
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Will you stop respinning ours after spamming with a v11?

-- 
Jens Axboe
