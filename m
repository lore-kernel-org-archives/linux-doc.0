Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863058;
	b=aDM4t+stLz/z0Bc0WeqHI8wc4gKKIJhEruFiAxdAscmuhNv68tCcw1vYhbat7vIbkGrS
	 zN+4QI5iJ6I2vlQKsNcdZrZ/3SwxMpcvHmy2QTOZn1LGaS0VZVZZc5WZVj/3/5BxTkPZA
	 E391TCu/XYJthOxZ2c4YYRcnv5cOyBv6q1fXrJBVDY5eZfgbLqGLgBLGUuMQ6xcPk4n3E
	 Vp42tF0ztr/saCJ1B/GGMJBg2/opXqLvQa2Ff3mYCBUfwrD2PQ/pKWl5kqozTYmA7E5NG
	 6NImwsGTpBqaUUU8oDKcYxU8ZkvASQCGHzmvTbmY0yhnctHLLV9A0Xv2/tWG6xr7/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
	b=C39J/kQiuQdOIbO34JHSDW4SS0EuzvK4hZPuOYj6QeWlpHrO93jOO8XX0tjjt7//9ahM
	 +QQ9qG2JFO/fvagqkuXQ32KNjSh2SRzx4/7r00XDo100uVM2aOJptkDQXu3BkCH4XBo6Z
	 ZNE9LZVF2+9x1unDxSz7iTI98lYrujqY2eG2mEtU6cK3S9ZVyJ2l4og6fJYhesnOfjdTW
	 07OA1lmCWm1Fa1oAE4ossi07oI4xhzqKq0tUgaK0emCRsgKfkzUzpYF0HabKCaAXigx3l
	 sJEiRtZqzxa1TyMMoux7shbBZOK6ShlLI5nNGiAWOLc/fPxWgtSAQkOBeV7VbabQA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="f7jT/pV3";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD53606A336
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD53606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7jT/pV3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2560391f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 06:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797863056; x=1798467856; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=f7jT/pV3Q0K2y0KiGDoJ9akZCYZtf2fDyHOgENj7v7S0pzg5Xh++DqCYONf5vhSmj5
         p0lqUSBuVNf2p0+SXwA3qSrsXmC9NaSRZPHMwz4j/rwklZKpqE5l1fNKwULDfU3fbvpq
         WZh/Rx+8OGRIT2Fks05velCu3s5TRHI/z/WoA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863056; x=1798467856;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0RcXNb/YK8XL+tDnG2vShH+eOfv4hr/SQeAXxIk8fg=;
        b=OW1IbcIFXqGjTAOBRzemcOpSXIZw/Z+ZJO7eZarXYKnHprEWrFuppPCyNDuGGznI4L
         HsMXAkY4cN9f7hneXWWJsDnsGI8GCrU5V/azjrDS1mMq3RKU9B6JklWgfgt+sFdhhOfL
         vBm+O5eImFto4okyq9idCTWlXfQ93lGY7AWFWRMrqZ9AAefrVEe7dXeAAVWD4zo6knhO
         3jndJVPZQMFs/eBIydtM5Ln4+beVzWcrmXZygf/b1qoTkExajPyGvV0uPmW2+MGAmPLy
         OKQSaKqUsYGOnsqdHDxgwsaqK+kzTT6MaceiX/PzpKebccg2e34IgBnhn42wnEskO6FY
         zUXw==
X-Forwarded-Encrypted: i=1; AL+hErEU9H8lHaRcM2x7moEo+4HHPHKENTqWMTdSoFA/wkXQKa6WCT5hh47jK6RsbvhPFpZ0AS94XNWPdN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhEmEX5Ir+AHiWdQxA0pFTTT7IdhoXWLKYmHebkwJuXdU6S9mU
	L9osW6TtzR5FuXAJoLlOM8Wi1Q5d9rYw+dicwaJp8iaG//H0s+349jDwyyJaXHYSqho=
X-Gm-Gg: AZFdTZePeyLrLvBKl2kcajqHI7Vrk+8AhSOOyHf2xD+wZih4a39MRl7CUd+2QjJAb1C
	1S4Qbva0U/9XXSFJJ3Ly9kIFqq+I7jI/zyQJ1EbWTEey2Fq+twGGNYr2CGLstU0kg7Wi/gE6GaL
	cc8uRCq34SoJmULF5UvjT/Sw5d03LI8YZsRjlUMczncwD4h3q2/qqLYKq/BiT8LtnQOzmf6AMY0
	G9kKMoIwecUKk+nuE+EcGhYvmTirCSDyFigd37vg+NsRToUpDgUsSHJ2yVrpqfjWVfROfgmTqiD
	FNTgrUa+gfmVYOJmjMUDpg47rYGiGplTDgU1hxt/nJXwr0kKdJYQTVn7SHw1y6+kzzuDaBLjE4x
	illCPa5waXMY7lSnZDY3WF4/KgteGpY6YVJgGEfcpzH5uU8mCng7jKQtPnki+YeWi/2dDKJMOGi
	1z5UbSDNmWMij14R8HofARpJT0bG2vsQcq/LzuJIahikCK+YoujBOkdTA94tLI9AcoXOorYGspa
	kptPaAz8q/mtYX9QC8+iy/72py0257bOhe8FjgOwggW3CEO/3WBFYGsf4mnOJ8zVw2T8MwDkohU
	1ZRiDAbi12niE67vlaqA6BanSc34XwogClWM1yFf30C9/0pw9yCBJAwVUNrbmpfbQhx1AdOg8eO
	oJodpbdIvVB9N72nP06eRiThKBjPrhnwJPiNrVEXEL82m6ONGzKMUYDnB2vLre3O/mJq/cvYynp
	5IvH5n7VzmduDJF7VfqA9Si0EBduoqmTh97Bf/osVCaqD7O4X9W8yU6xwe75r2NL92HFsnoROty
	//H4vN5
X-Received: by 2002:a05:600c:19cb:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdb28a9c0emr131262345e9.5.1797863056423;
        Mon, 21 Dec 2026 06:24:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm219126175e9.11.2026.12.21.06.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:24:15 -0800 (PST)
Date: Mon, 21 Dec 2026 14:24:14 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayk2jt7v0xBNMyJ5@chrisdown.name>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
 <ayPnKKOKxFps9886@kernel.org>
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
In-Reply-To: <ayPnKKOKxFps9886@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
>condition in early_memtest goes against David's preferences.

Yeah, that's fair on both counts. I'll drop this patch then, and we can
work out what memtest= should do after a KHO kexec when we get to the
iterator.

>I like the idea to have a free memory iterator that walks the same regions
>as memblock uses for allocation, but I wasn't happy with the proposed
>implementation [1].
>
>Let's revisit it next year :)

Sounds good to me :-)

Thanks!

Chris
