Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660110;
	b=kRm5lBHr4SsAPJyCOjxV8WmFq170ySNxtu+MRWIVR0Lc0MIc/lzwpogHlw9oJZgWhOFY
	 flivYMa26jVbASi+8BeZ1UGpbP9FR+GI2FLgKlYg08u3fsEnx78FJxk8tsy4pwzMKo1zf
	 mY9OR+VYeq97mhYqL+6vMJBv/03ZTiQERfb8scZF9mTs6Q/7Vo7vQK2BYcIVRL9U7atdP
	 +2bXFoT+EkNucyDJ3YxaCRqwJa7V7PUj0gvk7qZLVfJ+OvrDi1alLZZJPN2Mc6cQNUpVC
	 14SzbNuJgO1sh+WiDtb/djuQUKjZN8a9Ai+JkrGo6YSt0zzsvt+FYsA0YdMVeb3qXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
	b=jRZH+fB/xuLvlp7Xk1yi65uIGtGWJJ+N1n4j5IzJmaDc1NfvMkXXP1IACzIvXQm9mj9O
	 nvtkg/LuZLdBHB9f091Am7WFpxx1F9IvJRVv2UQRew43HbF96z/YuIBag1ByU54JyMGym
	 HiX9x/sDLixsRHk+OyaKMrr+81T9gscbTcYiKAnbwmT7edjKqKfIImq2pXychniZ5qOxV
	 1RmE/ztwokf3EpsC4/etD30b+ESYRWjbyj+Nm5M8vE2yrRP5Dj7jrIl4tXBKCV0q8rPw2
	 STnHbzKdHOzitLIvcq3ZA3MnjCrvJojIpHRpyawMJn/9jJRkwcK5UJTjlyqEEfeMY1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A403606A31F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A403606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92110499585so32966806d6.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 08:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660109; x=1797264909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=BgP3+oP0GENjUqjqaTKc+skJI0UCg09bF5KXkKD6f+W2vjLklNYX8uNyVnWGz4gbgm
         aL8b3qMMD36eGqe+ycz8y2YORra/B9nu+cMplJtQdTvaZSFjKpc/3PCrqxRaWOcPlF6v
         5airbn5GjGnaKb/jAd7yyz/vTl2UXWATGWY1iRukwimTXeT0EODyGyi5Ze03vk9KQ2p+
         abbkYhw9zOiqdc6JSSuOI7YBWBJJ6iamhd2DrOaSd0xlFTOLp7KKqeeZEV+zYv5kEJ5N
         Px0clS+TBKOhPuWB0XYsM6TaNGlZ62ZOG8CnKAtuhYINKa5FGp0J+LkYIC5RZez71voy
         mTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660109; x=1797264909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=zmIqn83OJ7ffY6sSxKBvu2ikKzJ8EleQfIFJo2xDAXm+FGWGqEwjeF5jBUK371K+WY
         XjfRj7T+pxFQ/DxdcG6RuqYtnNouihF8pkk1EHeUZUFpxKodknwrCM/fC4tLSZrvlK5L
         I5tkwctupl1HLZAgpKeFqLdqAz22ixuEnWM3410y+Z5S9bRD7pqceqaxWXYA34PLshiW
         Z3PJMJWgD3R/Zb1IGz6e1aSP5bhGF6wVSsATKFRjpcx8Fy4hjQtfBN4R+AM+jpe41v5B
         j2pv+aiWbcYcwEQI3gr38sa2UhKY9w9Je69sTXKReO47cwac5yl2hKIRIFVDP1lK8Wt1
         yY4w==
X-Forwarded-Encrypted: i=1; AL+hErEYsYPaJM1Zq4IqIw7ixXZsvj0oiHQAcBWD5MJYiqvfcIayWy6q4kauWPZhGTdjJIMDArAVsbWtYCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4RP/s965JOjeE8QjSWOhwICVZNMNks4IzYwUaFrkvlDXVOgJ
	XovcLg4uiQOUIgt+wLQGYuczel+/Kholk5C5Pze5F7KuChl+wqoWV59Scr6rMiWIpBc=
X-Gm-Gg: AZFdTZceVEUbWhrwDD8mM2sLr47PnYLvXCJ7zJSwnHuUBKA1xFqsa6Ap+luKvcSzQBx
	8xSrGpWVIeUKM+I9jQdkK1SOU8ElRZFSIO6+bZKi/1XJyxq3e8oXaMyBf3yRfKn6VpK2PBRY5HX
	i5Klh/QA4Mzmo+wC80IziUB/FyD7eca81AMN9jSDyp5dkjXSDA12st9Bxs5kAdd6zjc5LA8/0Il
	DfuURDWmjARvSQFKeHS38NdPcpwLD+LsY/ugVA1aJMAgubdwL5aKoAaVRdL/5NZVgaNnjoY1K64
	Kgdt9sQ4swOiRZUdk0L5NKSfF44opHeIIAu10DUdRQ6xinp9qkVIk/dmzGAEi5LZodiSVMF5H/S
	K4vg9U6aCN0SIyzbE8U7/AWSt69a0KGqk8c3lX/rZTtY1YZM97A+bWs/Rt3KjtoLclTekBOeBCv
	vWEN6aPm/C5TJKLRKGQKbPctEMoWI/YYnMgYwhoFoupaBrDAL48Jn/udcHBAs9YT6DyfA5jOjH0
	whsmK4XV++eFfu9ji3WAxRirsCinCMzn4bUozNlv/gRD962bGwk4k0buXLem0KXLvwKeWLWlG2A
	uwZ3BpxEFbFWHWU9Suj4qrw=
X-Received: by 2002:ad4:5c4d:0:b0:921:de4a:f696 with SMTP id 6a1803df08f44-921e244f227mr169254056d6.10.1796660108438;
        Mon, 07 Dec 2026 08:15:08 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm91707636d6.38.2026.12.07.08.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:15:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabMp-00000000M7u-1ILk;
	Mon, 07 Dec 2026 12:15:07 -0400
Date: Mon, 7 Dec 2026 12:15:07 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261207161507.GP1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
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
In-Reply-To: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> 
> [..]
> 
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> 
> I renamed "ccel" format to "tcg-event-log"

I'm not sure this is fully best, tcg-event-log is a data format

but ccel/acpi/dtrm are who created the log, and userspace does need to
know that, I think.

Maybe tcg-event-logs is a new class and the format is the ccel ?

Jason
