Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681568;
	b=3abAAUHRJem+sXnHR0VA661VyirIoJ+0fhI35Wd40G+AJNji8hjsLP6LDiD1AGr/1rIr
	 sey2GJz8+dT8wHo50Xdvabxq2dklx5UaulGkQAQszksP5yQYLNZ2dyDA6BF0fHZFvkyGR
	 hb3F12J9lIebSebPDgqoXQYBRxmzWz/PIArkSI3P3n4/a+H1+0FLkZz/vUmhU3ib3eEFU
	 9MVN2Y9St12qxfMTZUyaNdaokiXSIgTs6Zn7U+MGUYePDltwwp+zfGGXx6oixmC9PBmt6
	 WrX6wWdpdfxn8mAsPU6nHwq9l2d2JAjXJGtbxTL7cTGyxTrzCLTsaaxFa9Mc6paDyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
	b=ToKV9LIb+AnjiZJdL+yDTn8nA5nLGrv166ZFw6P85zkc2I1S+ABsUNJ3mlwNzoMsUBYB
	 /1TYr8oDvhrGGByb3+wAH37PCW2KO8cwVxwfBk+RlXuT9E7Tda6YzyNcQJna45iuPzx9Z
	 xEEp5RUYfE//a5AW18HUHCZmN8vHi5B1diNaVcx2PiWQpVbUNMHZFdZNeZsRTRNSiZvFj
	 PhCSwdtNWmf12FYTgxW5Zp7g1yaxaysBds7E5lsG9Hk3yRf2cjaHEKFL8IZrpdQgXa5q0
	 zmnbQCY94S4RiE3iZAQpVOOFzD9BQ/fD8bxwUyrZAoIfeaxJGwfFfcgOBeDhtxvGKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8163B606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8163B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso3284134a91.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681568; x=1797286368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=ClMxBNm0jzHP2RiQngFCYTukMtIjuMoFo9YtKYB5x8IHSQ7iO54jkP6WK5wDWaLQ8H
         yHI49KhbJLpEDYW/IyCe7twLh3xSSrZ5P4X8ZNva9aq+sqUSxSisnkvbfAGnkAvImCIY
         Ak2Iu1+bwLY5aPjp7wZquM/jzTUC+4qKe/E8SkU3rKrxug+UzelbwmKWANRzlPE6vXz9
         +F/Pb3H2ouyRbuhe4wW1z/xACTUhVYSF9l30kQClYUfwSiPf+tiCx5cjjGnyEqRCFGXo
         qSvciqGZuxKiqyaHztv0fraqX4tP5Bh3THzafylwzdFub6C0fON5pgVXyUEaGz2AK2m7
         Ssbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681568; x=1797286368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=U2YEZJr0OMBbsaUAqw2ljcDRbUqYh6rXcl3rQjBlrXuy5VdbfWdHL6+zGc2UnjNmUu
         gisra3F+4R08fgyI9GC1h5Ek4Kc5aavsaHpJhnanVvzNV8w7b1C5NKWIVRiWV9Yznq+w
         kvIxsQu4yRzY05fvYqmtTwRumYQA0iUnBvXVlqQKbpXQNqQgnyCuyB0qTOEEwPH6TbBI
         YRZTsn1msNVILi8i2XSTAx4cGGfViYLpuWbYP766c2NO6p+hq0D57y0U6RXtM2RXLoEn
         GxxpgplOGSgAcw4Pum21QheqVHDU6JKCT/a0nXg2PzIN2C5BojAliHbDohyfMz+3e9VT
         yUeQ==
X-Forwarded-Encrypted: i=1; AL+hErGw9h/Dw4EDHvwUDU1Yb9Vx4ySNbjxzxO/bbwdqogcQT/G4FwkltELLAfWmx0GQzPbiHLjqVAtiXhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh/ApYgt76aor+YtBx4jTqN76N0eaHu3+NJM9J6OC4CyedAcoY
	xS2d7gGZrgm/uHxaO/SnDq8sWqPw+0yG9MB97o1dzL4oM6b5pR+DtTP/IbN+opfDutqboMQBM9H
	FEMaAXw==
X-Received: from pjyv15.prod.google.com ([2002:a17:90a:e98f:b0:3b3:aa49:9102])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3148:b0:3b5:a01a:2bde
 with SMTP id 98e67ed59e1d1-3b5e0600522mr9454593a91.20.1796681567651; Mon, 07
 Dec 2026 14:12:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:10:59 -0800
In-Reply-To: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668133024.59704.1707842770202080083.b4-ty@b4>
Subject: Re: [PATCH v2 0/7] KVM: Documentation and comment fixes
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Janosch Frank <frankja@linux.ibm.com>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	linux-mips@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Thu, 19 Nov 2026 07:47:45 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Various fixes and rewordings. (Randy, Zenghui)
>   - Collected tags from Randy and Zenghui. (thanks!)
> 
> This series fixes generic KVM documentation and comments, mostly
> references to non-existent functions, structures and constants, plus a
> few other one-line fixes and typos.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/7] Documentation: KVM: Fix references to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/0ba1a9b32a01
[2/7] Documentation: KVM: Fix lock names and a lock type in locking.rst
      https://github.com/kvm-x86/linux/commit/7152619cec8d
[3/7] Documentation: KVM: Fix the function that implements halt polling
      https://github.com/kvm-x86/linux/commit/a022a78f9884
[4/7] Documentation: KVM: Drop the stale number of vCPU request flags
      https://github.com/kvm-x86/linux/commit/1004f7ff25b2
[5/7] KVM: Fix comments that refer to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/19a7b5de45b9
[6/7] KVM: Fix the range of reserved arch-independent request bits
      https://github.com/kvm-x86/linux/commit/8e0ab8f7faed
[7/7] KVM: Fix typos in comments
      https://github.com/kvm-x86/linux/commit/99899e108a88

--
https://github.com/kvm-x86/linux/tree/next
