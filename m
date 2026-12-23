Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053248;
	b=NhcdyVPn2j4KX9gJcarzaEtOnC6b2YdkGOvnk+6hZRQZmUF7euehl7H2Xyt+JMWPFZoV
	 fF4l71Zv4//78cLZyd7TFhG0oNW7JlbfSCs9cZTj++InpR3PWokDAfM0xPzl1mJXS72N3
	 MLadNB1xg/ftBU42uk4j6sfGZWj96bPTHqbQ/lFsebczsRBuRJNsLh1ODVrYu/l6MhU3m
	 K/LlZqVWLlM47SymZnwd2X+WibsS7P6lBzvcQNk7vUfateMuBAnKXd/GLkCP2d2zAblI2
	 vfY+gHfcrUtbsdiebnoSoEPJ/bLuevWcOb1zMitHYLi9MoSEquD5ZueIWTGv7UVMu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
	b=wzaFiL8BCJP0Io2LCdJo1GXSLrIqZ8Xy7frbywRds18oLU2mGhMIQMhHMeVQSS3dNNR3
	 Kj/UvxnYibnnBNT1RI7cNZnHOuHLu07KiPm3lK32vLVYKiQ5H+Oo9dr/hF7y6OmweDSM1
	 BOV9XMVLtHAiZdNYqRw9WcobMtJYq0S18/hB2b9VqreSf2JjFKWVkfp3QeyrWeUy9rXaa
	 zI1qco6KhdX/Tp9fwWlIjp0KY7W+0gDIVsYNG66cBoFNxswR5Op3UgoDz4BGlciChAuoG
	 EgjNid4vHA2/uLRnHl6BH0QfLrecB2FWgVVs3Sfp+kE7AJxDMSvK5H31WcjX5RF2EPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdFyljoV;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CC9606A686
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 19:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CC9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AdFyljoV
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso2608417c88.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053247; x=1798658047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=AdFyljoVLmYMxtw8JTD/BkGdtaG48BtLO9lyp3h9SanF9FFa2oCI6Lkmmmn0T+qsY4
         QLgUAeA7JuKQbfotoa7p/qX7PymAQlMQi/bry741Bba8bxHv4F0wdGPLTPaOEGctYTzE
         OwBYBKytZcDbeaX0zQuu/5G9EGVxvlben4pSlSD2rnvKlqeA/nbSXo/jehuUnygw8mJJ
         lm2T9QC6PBXKXKg9H93h0UJjznZE9pUH12YujYrp2P5J7h4aBAlQI6cQZlLT1ciO3EDz
         q21ohpTCdmgeSEWgR6WNXi/5m9yxe0r56axNabKxFQHdIT1jC4JCMBAwVoFXFnLjkkCn
         o2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053247; x=1798658047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=qx0NodwsceZtRDUMqyiHoUwp5XG1a/nZbYQq7DMb3NsB3W6+izM3stPYKxcH+54e2K
         34WHnXZINq2VrOJ1GJTaxUPaxqNq0NN0oyMSkjdwlmKV97RRZURbIN1YyDlzVEiQY5SH
         845SDTDsnlcoA6lFExnvWnVORoQp+9hsqyJqY5VTngYXtw/E7EtEKOtWfwbG3jc3q0C5
         Wam/EqLeG2n2HhJxZb8iVrJVRUXvuPudcQR2i6g+kkW/Er3kpBPkxCqv5MxL40vPYkoa
         Xh4m44RMjXLrFMqXjnQItw5eU4E1utDB7v2M4zAeZtICY/tCgCS6dh6LtzLWZjMpb6Vt
         Lp/Q==
X-Forwarded-Encrypted: i=1; AL+hErGrp3a8UzRsZSkPM71nt9tsOaqWHpVMAy3RVIsxyEj6E1e8SLLeQfI8GufG87ve0RTTRAxwAufpKzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfEGlOhCnp9B8M5QSqhKf+ZPVo3w+3POw3IKnnrWdub3YINvvU
	qmTi2ukGpUm8TbsO4EcgWTlKAObUK2/HHhqTC4/kMv4m3ILIVLjrtg0C5yN4RNcLIxX9tnPamvi
	M2lPVSV6qsjN6PO+JiA==
X-Received: from dlbrx13.prod.google.com ([2002:a05:7022:170d:b0:1ca:c211:84d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9d:20b0:1b9:6f55:96e with SMTP id a92af1059eb24-1c9ba35357amr6052093c88.27.1798053246822;
 Wed, 23 Dec 2026 11:14:06 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:06 -0800
In-Reply-To: <20261222214859.7d05a476@pumpkin>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <20261222214859.7d05a476@pumpkin>
Message-ID: <20261223191406.518457-3-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 09:48:59PM +0000, David Laight wrote:
> That can't be cache-line aligned - it costs 64k on some systems.
> Even on others the u8 length will (effectively) double the size.
>
> I also think it may be valid to release rwsem in a different order
> to they are acquired.
> (It is certainly done for other kinds of locks.)

Hi David,

Good point on ____cacheline_aligned. I added it to avoid false sharing
with adjacent task_struct fields, but on architectures with larger
cache lines (128B/256B) the padding cost isn't worth it. Without it
struct rwsem_sched_boost is 56 bytes on 64-bit, so I'll drop the
alignment attribute in v4.

Out-of-order unlocks are already supported: __rwsem_boost_untrack()
scans the 4 held[] slots to find and clear the matching pointer rather
than assuming LIFO order (covered by test_interleaved_unlock in the
KUnit patch).

Thanks,
Peng
