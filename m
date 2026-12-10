Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796913636;
	b=UataigwchzDTfinPSbFF3zKXVqxtpc7+qMTFjGjaCZxTuGiHmHPqt8PAi1kOqs6GXW7i
	 Fx3ewCW/OKbzbGSkJDjUuIdSkMUtl4Okur5EYJlDgGOIRtjepaoFZhWfHFOFMPxL00KAD
	 /vl23ef3Y7DUBSjLy5VXhiMD5JikPb4Mfferjm9Y8YmmtDhZMlS3OwMJRqYO5NBrDrSL9
	 +6GOc8lampmzNIBYvWmzjWufLLzkkcJuVoR3d7rGsJZtGpGEyKHRfIGIRZj9yW7uO1rsK
	 oDOk5kTbtWjAuMbUWUZaDYeZZJtKpl0R5X8Z3S4taxApUj8ibZqljMQYVgAa/BRykAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
	b=XftWk3rItxwbVX6HZ6gRmFFkXQIRAZaUPn7BSsMVslFG9Nw+HPhizlTfy+FULM+xtGg8
	 JaK1PPf2napRKTp+V6vMJhwznee8eH/aHXQeJs0qZrWOi5mr5oiO8wukFf6mWoXOsmjh9
	 hYv7XRchiDxNP0PFapHXMSZHrg+dvoVSLis9Ht5omE5a/0hiMj6Nl5rYcbl3YILwgA+eI
	 Wo7RhVup6A/WTgEptuUmtY1LRYkaIxqz9To52WWtr+PjzPMDZ6qBO7ROI/1FKwZqCoVlC
	 B0beWZe4vLcV2uPhYGS6IBwOAqnVhO+nKAnV5qq6jlDz4/SLXA8v7fA2QL+ePwG5tyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg;
	arc=fail smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605E6606A32D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2975667a12.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:40:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913635; cv=none;
        d=google.com; s=arc-20260327;
        b=W9dul99UQyT+NAkt10PQ5f9qezKrbfF4+RnhFkoMr6mrbiEqvzObYoA4snXGxeFk/d
         +feP+54dEXrLtb6sI9QJ+2RIWG4BnK13Wusrx8edamhu7VjjDwyiOVt0gNIPBKMa6kOA
         qXTrs8bHfF88YfwHJQ9SbRXvIeNCKBptVCxH2ps6shvjrzo4638lzd5r1q8HTps4neei
         NSEXl7iaKqTDQLMdAr22bZhrCw0Ed+qITaIh5JpjI+Ov4Gr2go6DupvlXIbg1NFFRkZL
         ik4nkSG+kADN4iJTUUWjn1eqAKJcQuYJtXDnIkg6jYAKJS8J7oK43riWHkbKwn+vaiue
         iGuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        fh=s+r1mJVN3JRtJPL+r+ZlMYMxQZUehXTVsN8mU9t4hW0=;
        b=kdjkd9i2QG7uE1IQjy0CugpjKoTT/EZ1TjBLQG+c4SRtdV8PTs9zbWBtucmrkdqSuw
         NXlfrQbnW9MlUNk+FAMlFmgcxjGTPlFt8SnJgZQdpsZiAezGE+ceR3J/8qK2134M/tLA
         0FGNjEg5IktieegBscd1EDPs/feJCXQLagl5u+zf0vRjC1ptxvxegd6cI58YaQ07k/oR
         fwytivKUfiMfd50YOhAWerOoWTmsMunC1XGs9nLsSRz4qeAu6Y0eo3HvV++l4XGShukF
         GoMI0gOHve5jNdk2A2OOi3N8Kkhp2bsT9Z2WFQUr7TTuZaId1GceIKcqrgHcXpx0qe1s
         ApQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913635; x=1797518435; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=VS8iq2FgCa/f+H3h0pIwNejKG9KJfc3EbQ1oEO2qouilxWjwroU57lbETqJ9QyORqk
         pKwiGJan/XsdFRKO85MflGcornjp4RgThjZ7xeo0R7paZ/UT6vGDCKjiLNUCPr4AjNi+
         fGCvbDxU0KrzVfmxuKMdCGM7upOIcZM6qRY4WYUwQgGHxmJwMImKSourdzF5we+DJgqV
         0J/UdsYExZKzO2mJwUXReAjVcacyjw8tHNo1IU4NDIZgHJqRESlViNrJf3I4Sn4hfkdi
         vNIbBWxYukpFwcMbg4guvI7UNIX+B0JqkDqXEMlfbvPJUVinWLuUjMVBPW1Plolr6e26
         YgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913635; x=1797518435;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=aVe9q5kYMLbvNEXT02yHuM6x+NwxkbE7IHgrT/3qDZgF4dF2DaOE9d4UXpcBJboNrH
         N8AGZdVub6dax+Obz5eQr3fzTnubF7XBaayCOY5Jh609RlMgg77ij6AyEeNn4dRZnfW8
         tjLLpMUK76rgEKwCM48mqrbSEcOoXsPB56asdPwxmTj5HUqwRXMDgkT71ln90SQDfj0I
         EZGvH/VSwfU8GJocXYkS2YD7Kkt3IiA/Qr1f3l9yqF0QQeyhZc8A8LtW+82jNlHDoDct
         m5bWaSRNag5+uBPgIhJzB8SoiWbHS19nCe0e6Yl13HcseeY7nPozaktEF+YXGo8Tj5/r
         cflQ==
X-Forwarded-Encrypted: i=1; AL+hErHhV1WFfvmBZx5nGwu1q0beelWzPTzuO6Fb+qPACebSBZ3n98nwJ7ZH42tP4siFBYaiThESfLmnUOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0noH4XNXrQxbrgW95PQa/2Q4ZRRZsOzCSQoNkyW2P4uRK5BA8
	8pIB1UAAB7cqweqmGR5LhMat4rVX1FYnZbXt0U1ALz13DN6W9Z3T9ltt8ec88Utgrm+XZm9AYEt
	V8shCOJg6M7zi8RMR9NRYQwfAAq27iZc=
X-Gm-Gg: AZFdTZc6zcf/nx7MaR26DVaVVwCeiwnRZHcCXjMuI5Axh/kUMkPjirv6HF0qRQLdu10
	MOYy02dcJqb4S6ORsAhJE15Z7CNeuEHKMRX2Eh3x3FHm28xQIJSEjFgPXVxv8hG1hnfq435lBUh
	OZvnzCz1U5srFbyYESXewWWy/lw8ih3uW0iPmy3TdBuPNJFYLaVBWl4D98VwNIHgfS4cImVlBdQ
	uJyCKMaANlWqNbsoOKQ4NH3gWCHBnKFCiSfK+ExYL4Zmd303vsqzQCJypFO6O8N+VxLptBR99iI
	gfVyPvZmZ5Q2AxA/AUCVxr6AT1SMxQBrOhHAX77Azl0hoA57a2Tu15IVRntxupfu9Wq1ifEI9KE
	g1HcGBCE7ZW1ybYM2FDJ+Ga1rTWBCgC8eRo4=
X-Received: by 2002:a05:6402:13cd:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6be65df9eaemr3857570a12.17.1796913634551; Thu, 10 Dec 2026
 06:40:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260909073136.12863-2-akiyano@amazon.com> <178902908512.219967.2016362197342682155@kernel.org>
In-Reply-To: <178902908512.219967.2016362197342682155@kernel.org>
From: saeed bishara <saeed.bishara.os@gmail.com>
Date: Thu, 10 Dec 2026 16:40:23 +0200
X-Gm-Features: Aa3M54pntG-5ABZoq01mB_i5O5zg2fHZvCojZQcVD8GGlYef5FMqXza88MQM_ZU
Message-ID: <CAHfVqdUTM91HKNgVPXbMR9SQ=4wUGTT+YdW9X-xJE_2_gXkk6A@mail.gmail.com>
Subject: Re: [PATCH v7 net-next 1/7] ptp: Add ioctls for PHC timestamps with
 quality attributes
To: netdev-bot+sashiko@kernel.org
Cc: akiyano@amazon.com, davem@davemloft.net, kuba@kernel.org, 
	richardcochran@gmail.com, netdev@vger.kernel.org, edumazet@google.com, 
	pabeni@redhat.com, dwmw2@infradead.org, tglx@linutronix.de, 
	mlichvar@redhat.com, maciek@machnikowski.net, andrew+netdev@lunn.ch, 
	andrew@lunn.ch, cjubran@nvidia.com, guwen@linux.alibaba.com, 
	xuanzhuo@linux.alibaba.com, dwmw@amazon.com, ysarna@amazon.com, 
	zorik@amazon.com, matua@amazon.com, saeedb@amazon.com, msw@amazon.com, 
	aliguori@amazon.com, nafea@amazon.com, evgenys@amazon.com, netanel@amazon.com, 
	alisaidi@amazon.com, benh@amazon.com, ndagan@amazon.com, darinzon@amazon.com, 
	evostrov@amazon.com, ofirt@amazon.com, amitbern@amazon.com, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, shuah@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, horms@kernel.org, 
	bhelgaas@google.com, vadim.fedorenko@linux.dev, dwmw@amazon.co.uk
Content-Type: text/plain; charset="UTF-8"

> > +     ts = ktime_to_timespec64(xtstamp.device);
> > +     tstamp->systime.sys_time = ktime_to_ns(xtstamp.sys_systime);
> > +     tstamp->systime.sys_rawtime = ktime_to_ns(xtstamp.sys_monoraw);
> > +     ptp_fill_sys_counter(&tstamp->systime, xtstamp.sys_counter.cycles,
> > +                          xtstamp.sys_counter.cs_id);
>
> [Severity: Medium]
>
> Should this path also look at xtstamp.sys_counter.use_nsecs? cycles is
> only a cycle count when use_nsecs is false, and the timekeeping core skips
> the conversion when the ids match:
>
> kernel/time/timekeeping.c:convert_base_to_cs() {
>         ...
>         /* The timestamp was taken from the time keeper clock source */
>         if (cs->id == scv->cs_id)
>                 return true;
>         ...
> }
>
> mlx5 and idpf both report a nanosecond value with the timekeeper's id:
>
>         *sys_counterval = (struct system_counterval_t) {
>                         .cycles = host,
>                         .cs_id = IS_ENABLED(CONFIG_X86) ? CSID_X86_ART :
>                                                           CSID_ARM_ARCH_COUNTER,
>                         .use_nsecs = true,
>         };
>
convert_base_to_cs() doesn't clear the use_nsecs, that made sashiko
wrongly claim "cycles is only a cycle count when user_nsecs is fasle"
btw, shouldn't convert_base_to_cs() set use_nsesc to false after
conversion to system cycles?

-saeed
