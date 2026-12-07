Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675715;
	b=yFjyuAixJyOAAZ8rnMc3QfnRq8UWeH/y3/uwizMtW6wRz9/K76fRXbqldHxi52Mnl3JD
	 tUu7PhbBuIXaU1d/UsH6xBAB/6JimO6wzN475HScKgiG7yQtZOKtGycyMwi48gmWuqKfa
	 mqvwhuLPc+OZFCi9JZhBLKVbYcp0Lk1MnLixstLrrjYhYGSIais7q/e8aNtdDBDErvBhM
	 s15CxJQjTNff0qIqTltpqFAoYJbJd6CI5Ix1l4fbnO+5KAJDvjxVT0SdMtzt94TFNMD+b
	 AIZsnwc0NTSGospuyij1k8RwoavAOmyrJ+WpNSPR98EWjZgtzyOW5rqAB9UIbecQ9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
	b=Of0KucEQEMsU1DOlUYc6EqPVcv6ZSmUyFM0tdMMa8kv/htZk1v+wYpAXXWCPsUqw+le6
	 +BkWc+FFW/z7QIgzIUGKhm0nG6ZmrcbN9X1/GJju1D5sI4ZYMam+LWJICCJ+ignz6LZ3f
	 EfBzweavGWVkEzORJsbUP6QR6E9COZOJz0bS9kgNxJ9//5K4BNNl0TeSq9tKc9zIIO3e/
	 k6Iid9gtOmmJc8FOzHO4QrbDywohYQ0lYcD3kTx+CyGftchBfMVJfOWiQg/CohAidJEeQ
	 QFTfO7qL4EYLnXhbkHCB3CRcAfYN7gI0nvIRkWOEdGblJ6/MrWJskrhBY96Vw34nfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nCioaCU7;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D38606A69F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D38606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nCioaCU7
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso8867987b3.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 12:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675714; x=1797280514; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=nCioaCU7XCE6RGlgtkRKDj9TzzXclMMvRzP5JM5sVpPmUK/aoyU8NqDn8k3KdzssGs
         L7pwecQtWUq7v4tFEP22mNWbcGncJPgZSCj65cL24jn9lVX3WnKkBRotQJwQqami/eCB
         b2QzX2AW3ozh4aHZE/uw69+AKKhUDwfKu1f30=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675714; x=1797280514;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=mYtWPvP5FqilCyQwaMNdpIV59bLkcaVzguOeZcTvsfO17LprOOO2VQKQgeYUcLzR/5
         ZmsKRrJtAXEQfSa+lqzFG7Qv382PQPqI0j7DCXpjPD9nMZqPelB8xDahevQsaqetpy/D
         mABuHA5SG49mRCkz2NB/pavIKUHYWJoj98kGl/8tAh0qjE87mrIfveMExtJTHtiPUW4l
         j/9nXRkhFhhZHaH8JjTWNuz8YUqGHWlMvucyaD9hWfuieoNMNJK8X//zOcFG51GD53zE
         /50m+jWk3s3V9gXZWJ1BFqyjPNUDEmWXq+5gn5gAT51ah1JozAuWQYTqbKkNLJCz0pzO
         bGpw==
X-Forwarded-Encrypted: i=1; AL+hErGN9TnuUB2oSCLpcckUBF74Sj+0j5OHIv+zl6Riz3VbCaGehUjlo1QAxSNQ7L36Tk4o4nIix3LZlEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uExvTVGO/dlSGXcIXCmoVbcxxDr6+XpLS+iBFzlB+6fygwBzXaN
	rB4K0GKBY52TasNjtjJ++ozdPI85dF15ijPijMXJXlSnA+tEvz1gButj5tQ4G52i93I=
X-Gm-Gg: AZFdTZcFwaRSnwc8p8NJeZju717yYAg3zPFdN+smWWOiezv1UzVg8v/mvahVgWo9lkb
	F2cY4jp5PwZCYOM9nNBbwLWJIIAdkrvmZvPHTds5jPrJGKTMvsuBbOK31hhuQW3yxkWqpxCBDqA
	iBEAfW6D/7UG71mEZQt+CTJLihzc9aqiIAB//MacbNArgI05Sd+CW0x5XjZsQp8RtvSiwlOT2Fw
	ypEs/cZ6JFnb0+5OGQDrp3obDtW5M6RuAvzUEDATQ810YQlJBSmcxt7IkIvHdIGMESkz72CqeGI
	JJ5dvNgjeY3aeP1CVxs/MHq1mBQTvRqpBdqc40xfXFfeA/nVk48IqTUu70XTMFzr/69ntn50qkA
	M5AMhE/ZsDZSVy622Ao3ebEPnbD7d3kZvdm/S6ZB1AmAX4+RsSLihvkX8IDrMzYpOKiKO3Q6gxc
	hGxtjMrqmYBzlBfYQMgJuyTUykiZKY9A/SRnxdQk6sUAloNircMU+CcbC143y7wE7WuA70MNvod
	HiFxAjAGp5GB9KEy6jUL6ZoKHWelMtsipY8VNlrYsWqMKLuwIMgsjKZN3uXdoUkjmrlqmPF90C+
	o/1vEU6dfGK2KTJsBcrqteHYVx45ALr+8I10GW97sH62LZ1PhuOnG2mU7mNX5gy+C6VixdIeVU7
	ZIkp0msr5FFM0WQbocar4H3kOw4gAgF4aRGl1rCTep8CTUEretfw9cXEPMScgw1VCKStbAYTwgP
	ZTJ5dgiuUPFNboru559GbRcp7QbeB3ZElTHzwxCljvt0mzcfIh+jwJnT80OAGTKLA4WtoLdceRT
	YF0Q7CTtuvS52Xny429VLcvm0xHIvrI46KARcTnX8Yd
X-Received: by 2002:a05:690c:6d0e:b0:8b5:bc99:8603 with SMTP id 00721157ae682-8b660d97a17mr51168997b3.53.1796675713953;
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm51070957b3.37.2026.12.07.12.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:11 -0800
Message-ID: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] crash: Restore 1M crashkernel offsets on x86 and
	report misaligned ones
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since v6.7, crashkernel=size@offset on x86 only reserves anything when
offset is a multiple of 16M, and the kernel just says that the memory is
in use otherwise. Before that, any 1M-aligned offset worked. The result
is that unfortunately, some existing crashkernel configs stopped working.
Of course, they are in the minority, since usually most sensible people
would set it to powers of two above 16M... but anyway.

Patch 1 fixes that by asking for 1M alignment again for an explicit
offset on x86. This is the one that probably should go to stable, given
this is a somewhat unintended behaviour change.

Patch 2 reports misalignment, since previously we just write that it
failed, with no docs or message to really help the user understand why.
The new message gives the alignment the offset has to meet, instead of
claiming that the memory is in use.

Patch 3 documents the alignment. kdump.rst currently says that a
misaligned offset only wastes the memory below the alignment point, but
on x86, arm64, riscv and loongarch nothing is reserved at all.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name

Chris Down (3):
  x86/crash: Reserve crashkernel=size@offset at 1M-aligned offsets again
  crash: Don't report a misaligned crashkernel offset as memory in use
  Documentation: kdump: Mention that the crashkernel offset must be
    aligned

 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 arch/x86/include/asm/crash_reserve.h            |  2 ++
 include/linux/crash_reserve.h                   |  3 +++
 kernel/crash_reserve.c                          |  9 ++++++++-
 5 files changed, 26 insertions(+), 7 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

