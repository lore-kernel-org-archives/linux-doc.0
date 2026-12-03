Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324248;
	b=lg/2XvpHGnAxOs5tsaZpSNDIJbrWAWbM287zrFSc911RS9sY8qZIJGovchq93FNK4rrZ
	 q36KZEToo413C0ZTEOU4ko0IEqW/aAF9RkkY77BIpDLAePaXY6SjeG5UeVae6r8jR7fEf
	 Do5quHQvYTcZdlQpnDG8ZRrfKcKzKOuveeQ8rLIFUf7yZu8R7IXDLcVEx8WZUe36noZq0
	 a126B+bdtWpMWhgyzOoO24YhwMs98GXoUlgJVdrc7Fhgguaa2QyM96w0i7C8jkwyuSuVI
	 ZFB8qFryDilqV4p0cXABNo91YkECaLMiJOeEydZZCmls9AZ2MygC7sb5TWT03Tsl2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
	b=feRePSiqW7lxIA7/+ibGSgjb8TuJ8w0THBfzTkqrB6lvTIqk2TLUaNG8kPKHqLjNI2ks
	 oZGPMq3SFNlW6jVRRDhW4CgE2skmA3Y7EZZbSJfk2duTGNcueq3eAUwlhT/bshcXOMDnr
	 5QPyOsHXIjSTEPL8A0wyUT0UlIcHWW3wPheKeFWKJii3IELr2HjMdmewER12iOW4ZYav1
	 j7KSJjk78C8/R76s0AnnlSxa95uR10T8ah4oSQ6yYHBC7apsYk7VnnBMGiq61RNQigcly
	 9k6xx+eORt37wI+AmtMB7SIN5ry857IvEw7+PEtKNv5csaGJbWHX6MUNXMD9QvsLbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5DB606A332
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 18:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5DB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a2ece202so280635a34.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 10:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=bac1Lb7UbRVeev/mtFhIVbBm+X+0gGD6bQ+F6PmnTtu8Pqk/Ch1n7aUbcwUWacWF+k
         xI1WNGKOjh3O/74L8lvfdWhBKilJ2wTzj6JzLwX1bqnO631RsWNE/A6JnNHuTbHTnzQp
         UaVfJAL1EnnG+N0F87eConYJFBsE9vfkq0Oc8Y3FzZZrteGqATCCzMgYfjYmt+/Mra6S
         nHHTgT+vaUiU9kGSqtT+OyY+kJArfgFdJb6DiEhhegvFzeuYc58hjwekyRpDmwk+s4UN
         PLn8D0dhpWlvmwDTKiI9QFRwFdrrnjyVnuGzSVbcqFMPfatZ+K2rSKTrxx9KpZnGpBge
         52ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=ei1qvc0ePoEO8SmT+5LkxF4YN7SiISTDKnjo/xIB47euwdXkzD6vhEpSvC6xlf/tW4
         l//9+bsvXuR6gaawBR39x0Qz05v3n/WxEAmPnsY9EPbafY5ZkBfWIiQXQmsNkTODhuzL
         z+sD1XnHZPa37qzia52wbJM0J/NFghdaK1yq67BEXtYkHSZhZKBGPqvrFN/XCmLym4gE
         6IP3Y3nouviITmTEZnpsC7pOXR0e11Q1qnLSBE4K7BNqPZA5iwDrDu0AGOO/Czh82uM2
         8/EMbUJlhQpj+ldUQpj44O2iY5PjKLSDm8CkNpLVimotWDX5ucR99TvNr2VOyabp5hnq
         WP1g==
X-Forwarded-Encrypted: i=1; AL+hErHNn55+7eTpXGrvx4VVbz+bQNYYW0MCAU5tADzxJMLfUU8M3IQCtf6MAPblmqX8jpOuUTnYZbAjJtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4RX8sE9eMrwwjla77Lf9q5pKAc3ivg8z1cMXIvz2vqQZnC9+K
	YUp46WLglZXhmwImHQPNAY4+2v7joylO91nkDMHIcGe2/d8GA+0z/Xr09ZNZJHKLkyNO6w/u1XP
	lfHNkHMgwSylg5+A31kj/5fnN2w==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.
