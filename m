Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084214;
	b=25RLcfVm08eV/AqzkS/bn6+N2NBzBShS4F6sH8309WFTWgm8RnhJiVr5eWigDMFDkJQu
	 x/JEzmPqfuF5uY5FYm4JiiwoP4fGDRELMD0KVlGfyaIBNeCwD9Xc4S/pxPJebvWO36aF3
	 ze2zTSKcib6zMBosdFgSIunupu8H3XOT+RRD2lI/6gy6P8bdItsREYc9jYN6Rf+lbEFI+
	 t17mFAOZcizcE0128ySFZsJ62j7HzV2EneNILEcO5B4oiyvRZRXAiO/jLMkwWhMZ4hvCp
	 FWnc8ipjzFYhnTT93Y7zVG/pv+RcPkPWGLHNydRdftI/Qt1VuROoVrSactZvtFUNUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
	b=2FNppwGhlT6x3F56gvvj/bB6/yWefU36Cdt5QH6gTZn20SCdKVN+BYko5oAj3EincpI0
	 L9VM3n/z72WeKU1kvEXf6A8H0uYV8RfA5Pf6U/X7h+zXHe9n8WMtFHfKAuAlzK+v2K76D
	 dYKJfNp2uu5VOntKmNGtG7olGuxJ2XPUaKaIw4xBIZxSCyHoR9fOL/dUk1b0pTmL5jVhf
	 snnq+RfutloqEJcKs3jW5/4rKEJgGL5rsUjy4oYYWQ7hr5dahO5IVFituDlobT9MHyQ+u
	 9HfW1apWln6VXhu9Ya9EEdnDm4b8D+NXLedoJMftl3oWpsw6l/hzotNQfuC1vYBCXQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399E8606A32A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 00:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399E8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5735cd94235so9481846b6e.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084213; x=1796689013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=kwl26BjUqzm2qEZWToCplWQqsvhIz3XPXatofzxkS3+LvMw8r4w7LEhSGx77QmpZBb
         sSqLBXeHJqEFVIvhy0kyMM9z/3u5OhSViimPcobtBItzwdlW4aC2who1pAlpZF/Wqt9V
         LjUrJiu/ZMmoScASUg5f9v31UIU2xypsiYWwfBAQuen9A8wRFTKpV67cpYmcow0izulA
         vzp07Ht6furJBrwumGLdA/uTYfcqOkv0eCvG8VNCCAVSFDMEC7SxKpgvuMj32+N9t0LD
         ABL8plcrLi6/15EjgLSXdBa13zseTWQXDKI4whM7hAep3q4HiQ7tC19ona0A6/wH5Fqw
         4tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084213; x=1796689013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=HJsMEy04QdqwICkMrd4pnvuV6lm3VS1utpi27fHmJSaFOcoSUwsGVqrUk2q7WUxZxF
         txc8ccCLloA1A+bAPweW9NL5WFU3iQ6gSBKlZpcAxk9qoKvYw4UyWjA6TRQAxFSY4+4o
         pkF0vg82syO/4csX9bJN7D/CL/5oRBEcRS0vRXy4q178Y3DV0jCaFf/oQSXM+420O97y
         zgHwiX8Od/kBD9/nMLEqf4lGsa6EfUHrpQGi8urF0MKSKsv+7hpiY33+ZXSK6IBB38Z0
         5aJeBlfNtG9V7vaE1KlHll68OTUmIFtplDJlzFfDaq4ISrqwS/qHUoRFQi0NUzEU6V9L
         tQlg==
X-Forwarded-Encrypted: i=1; AL+hErHczV1pr2wxhKM3xa3IpD8GqXGsM2MxenoAm+Zoght33InZGc7mb05/caVP065CdFWB6PKpB7jCdoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/U+qV4fpSlXyE/b8f/pc7xqXjJG30YpVxbf3zo2sFF+I/5FU9j
	D6iMFyRCB8bz0Z+msdjkLstMhw5okRqpF/Y3wcVvFjAsWvqt2danM6bfnoI6BQNcPPjkX+/J+4w
	jUNmIPY0gvialjqubUSOhxUGKtg==
X-Received: from iocow4-n2.prod.google.com ([2002:a05:6602:c5c4:20b0:9c4:bd6e:a838])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id 5614622812f47-57a0a404fcfmr36448512b6e.21.1796084212742;
 Mon, 30 Nov 2026 16:16:52 -0800 (PST)
Date: Tue,  1 Dec 2026 00:16:01 +0000
In-Reply-To: <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com> <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201001651.930488-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 00/33] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

James Clark <james.clark@linaro.org> writes:

> Tested-by: James Clark <james.clark@linaro.org>
>
> Re-tested some of the old bugs and ran the Perf tests on a partitioned
> guest on Orion O6 and N1SDP boards. Also tested some basic Perf commands
> in a nested guest using your QEMU patches on the FVP.
>
> Had a quick scan through the patches and LGTM. I'm impressed you managed
> to get the sashiko comments down to just one for such a big patchset.

Thanks for the testing and the compliment James!
