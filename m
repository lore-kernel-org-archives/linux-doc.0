Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325805;
	b=NKNHx+3PDOYOKecabvUZ1RjH/KMbgEkHh7e/CEv4t0n225vxiX/ps1P+R/2r/z3yALQG
	 g+2VESd5q1U0QwmFuKXt6rSxbpPcdIgEK3YoD87JkSjjZ4I3cTFBGmx3Ufbn83qBIbnNN
	 T4OgIG1Foq2/+lKMBnj5GbX019TrL6riZpNzlLMswjpKejMiVLq19KiQml0xmd4x/hKjg
	 FahTDgQ5ZJqVnPMA+zdfXBJfMssh7kBRrAVZ8pC7k/K0/pyFdwpB0f/ddpC2h0HByMFwU
	 OJ5+7G+4K/S+O2KsTLX5JHAyshMO6IzqBxVr4LXsrThJsbeFs5WMHRpz+fnQbz8r0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
	b=WA97THqjzLZCzBsI+XHbPXIWZbHvHY2Ii7vmDP1xTGD47RhrGq6/PhBJj0teCOpWzQmL
	 aUaxPi6IXLd9tZdmFx0waV5gUQHZFB2BaY607BklcBfxIKjvykHDrE6Cx8SNpyVqvtFNS
	 XBJy2DHAqGKZ02kLrvd0rvIju9e6mTeRpTKciHqsVyl6cKHZapNsm9XBb3VzPlAJWCPIv
	 HRhgjICqOHXOQ/a5Hq7g1lSoitBtAvNPgdeSUkdZZY74EH9e0+EtY/gjjuEgOSiSi+UVB
	 9cuS1TmrVfNf9hU6i0ipn6rD/v2Ztn6mXIzUUKATso+6ZVtUv8IAJnpcwuNlxsC76sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1610606A686
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1610606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-702a3e438dbso102554eaf.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 11:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Pp3Epf4QrvzgeHeoYYuZXhjPlI7JFtM5YNszmQLuilNS/DG3dW1QGRRnClklvC8gsW
         0ljcAlO4PxDhpQvwxEXQxEMDAYZNSnlB7yj0ap5bHjjzQDVTXHzRzlmwea66/6wbtv+x
         6PVnxHKOguHnTLhb7j20WybvjwTGDIw0HDL15r0kzgdH7OPMbMtzR4+JVNDqmXd3mQbz
         PeixTxQAzrlpXDc8BHdZwG08j8qwvU3A054bPGS0AI7rjWIJfoXo6YmfRK/8lxFvlq8Z
         ajMnPKLAtIPmHBsWtz65y2D2iY+TkJo99dq9+og/S1SnrmyNcHrRGWTKHNujjJqa4wdr
         OMFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=gRWrVEdm526sjngMPN7uy4fqDdJsVbkzL/OtAHg+/Nn8z1xfhvNcMnh2WnlJO4vQQR
         FJ9ckrNRyHEVAaXdg4lrjAQL7+pNvt351lOpBSTdEn05Ij24cZlSnQ8SvMVWIkvirFRI
         bhvxODUmp39tywnHLT1BP4GpaT4KCv1oKbMOJbogJT1l1RXU+zjTmZnZ38fr2jkeWYSq
         b+FW80+j/j3a7HiE0Uz9LniwiwmhX+KoT8P8dKzhWvhXE6DOW+KuMdRXAg0Y6adrpMIL
         VPdY4QbUDA2namUiDnZ8hmxMXhmmN23kPdQyBBvtFgcrUoNSxwktdryrFQhaR6Lxk+2w
         KHtA==
X-Forwarded-Encrypted: i=1; AL+hErElpgRoGDEC85M4NTthWjsJa4/vHmA00O8WlPZR15+fexT4RH89ZCjsXNY6W1YGiPEgla8TtqijVdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CamMx7ymjBBctrMB90wWpMzp3cn89XgJwx2qVPnqbjQXCQRQA
	PakVPgqBz7W/9jlaDG1wjtegD+wQd4p7EV7V8tVj/VsdtPS3Dg5E6GDMEa84/JETUeSzFLjAogo
	NYjQ38EMWMcMCOcOHG5ZKC30ybg==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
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
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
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

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.
