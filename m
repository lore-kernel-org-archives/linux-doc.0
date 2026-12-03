Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322845;
	b=imfhwUnzNMNwoA7Zcqem4qTw3CFLKwI+0VG6yVGAur5NnM/QpRJbfr9vZRzMCQqLmRz0
	 0brSdgiwWoMDyZHIGlhv0P4Q5yG6x4WtREcgibibG8+ORqVmR+EM273YhmP5fa0BDRq8J
	 QnK8ievlWbE+OBuYp4QB5t0uv+fsbPkJ4yoL7Jf6NLxckWDmzsZL1P7ghOPLoTuSqalD+
	 l0epworm8kNjNhmBRYIAqlhgRBZ5e2FOcb5BiR3UTOmTE6J/7AXMwH8f64P0axOValvl/
	 Lum9MCXSfyJqWcRjmCkSo70AC0uukzvi7tDysvxKUmy/IHLILk3HJ1+ITyz1wDMMm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
	b=1XSjdQAxoTraVN8JhSeB8lpRUXlRLpGZcn40K+tpaZWNScZ0POv4u4HBfxGDOtZLRITy
	 rJwZsrlppe161+x1bHEnFGAgraLvP0XRcn8GXVcw7l7tafP66O9jud67ks9aetALl7zlJ
	 An3bAISDaCVHgomPnQTw2dM/eifJ5hGw5KdLZmfjhoCAzFqSV1DHs32zlMtGxvd3Ipe5g
	 3oaTXfEOd+EZxQt0zQa5YJvN86ij2divgiBufQb4fu2S5ImPCdWXyBxLLHEOlsSzza2nc
	 1FUWOW0LFLiXvyf0ylgOPXYj/xqpQ+nCzzvj+2bfnK+mtgb5TigUtWMvywLY5M9WANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D1B606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 18:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615cc92488so148900a34.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 10:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=QrmgD8dLL8Fl1nuD4591NJWi+CHp0pDIHb+7W3txCTYLaXEm8hL2sicUl7hDT2g4qx
         lvQlBTE/OQSPx0UFst5muOO8Q1qK5zk3eyUmOZNEKn55XEeMKqREu8efmlFr2tXNkeb1
         lvhALg+OkYCbqPOwaOq86qMkSxCVPDnzBcLuoM3fOa2Vh5v5e1M6+aHOe8f1VUARfWuV
         VK7RMmNveD/ydQHT4teA0kdPxEb9Doct4/sCKmeysTn3XxBA1G/jLh9JgDvRDwJaJ7W8
         /nh1JrHb6RFgt+ktxuM81YPIYumQRu2Dv11pvTQ+JuLn2y5cS5lm/0nJXvwCBO4F2VsB
         6hUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=Mgnu8kkIJmRTYE9JuVywahxR56NKEoeL/kMM2zDhSfye8jPckYawq+JErbRl55Z7kY
         bpeZHecI67vPDcjhkNnNkBi0EV4aGYV8WVBNCag4y6xkTuDpYt9cCgI81kiAVcp2Xk88
         4Dt/sDLiknWeok5v1ZBdqkMfO9ALVy7k1t6g9qRoZUUyCevYGoCKhQe6XOonjJ11myYc
         xzhUX+YjarbsbQnSRRwO//vFiQFwBoicNwop4Tlz5460voYHq1hVyiBOl/NAempzlfsT
         KCXnSZV/LT4oECidTStXG6E4FtAGJ4dP5MHZOgdsmVye40zyps0xECp2bZR4+hkOFMHG
         m7Xg==
X-Forwarded-Encrypted: i=1; AL+hErGClhD6oeJuq02yZwqpOvEylKC+lnx/cWfsE6LZ1kD1AeZCw1gDZJPQFCEAquBrwqxUrdjQ2KMSOJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CHMESGzEL2Vzi0uj8gx1BcNQWoGCf4AqyjYcHUoKGcMhlcQL1
	6Nfq4BjiSb7nzVBRNPrz5FxWw3YuUvO0cdtOx5vWzUHZSH8oIGo4Lls5/ihY0Ir0A9S6xN9tDOx
	sxE5IOwexlv5lA/Rdcrs2eafoSg==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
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
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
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

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.
