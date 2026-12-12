Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061416;
	b=WF9NdxrFjOZV9ZF+ALdKorWsdOIntztJ6qH277VWvQabJyBlJfB1T8mJBHmp7AMr6e9A
	 sH6DfHL/gGiSTRiu8JqXTUoNWoexRXTUN1P/SOKtRhTJEnb4JsAE0l5H1Di8DhukAsCHB
	 Ys71Bb7hByWyA5ez7oZ/J7sO12cit6/I2TATAkBtEJ1eQUOIC4iq/ApLY//0F5ZMt73Nh
	 HAn3WQ6XCDQ9RglIe1Mhb3VKHkMi3a6hxah0tLYvmsvwIVT0xWBcasq7X+gbzrpvrS3Hb
	 7+GFdANaq2d3+IBg9UsdkGt28VivGV0e531+Nqtiv6Wu/WvXxanUxHn2xBEkZ1HqQNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061416;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=QKmzTAQYDDAJwPUCl1Otbh0LfCg6AdiyuOSI1ONRsEg=;
	b=AxgiN+1fcUuhZh0EpuD0jylCUhJhroZwQNcjs4auCJ5PU1RFvufmvclk0vuGwMYJKYTQ
	 0SFljWbRKDQWY9rdcyuAvTep6+zrp4XdFMW1CBSRyu2PIaEvhSs8pFZGFqeCPyHF/Enjv
	 S9IiFZCuuDjEreqgJGdExJGW97UXWVTdRrXUq4fRavZEObE2lcwAq4s2Xgnr73TXlY1hw
	 JdCHCUiIGGEyn1Aiuqr/xLMoIxDJUZNih+qbvhX0J7QQsvVFaTarc4XKHc/jBnh0K3CS3
	 KmbH5uoVmG/f219r95ueN+mmhlcLkkb8y2kL3kZL4Yy5G/kLxgGmR9VdLZJ8yp86TaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=mB+W4d4c;
	arc=none smtp.remote-ip=198.54.127.153
Received: from out-2z4y-a153.jellyfish.systems (out-2z4y-a153.jellyfish.systems [198.54.127.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6607606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6607606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=mB+W4d4c
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmdj508qgz8sWP;
	Sat, 12 Dec 2026 07:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797061404;
	bh=QKmzTAQYDDAJwPUCl1Otbh0LfCg6AdiyuOSI1ONRsEg=;
	h=From:To:Cc:Subject:Date:From;
	b=mB+W4d4cL6fq/4Ssl9eGgwEuVfyblsKYXxhU2sD3SmFA0OpWEA+Cl3hyPz69zRiqA
	 INVSVDdozl2kapabcvzJMhf+NDCAT/9x+5HutpXcguMZD0IVsv01b9/UpTTWt0HJHX
	 lGUtYrV72xZfCGJdnC5pa7cfdJF+2gk+C86VjY+J4U55SeSGY7MOXLLlLKri00lC3M
	 r16ABzhX6rUO+GXFx6eso/sI2p32EyTreR/PRxfdfOivqOZECTpq0Z8FP6TcrwjbNo
	 2xNROAqY9PP+ZSah53bfj+6/DpDVS4zdYIAikts71umWFWqrS4ReJqD8jucqPCsM+q
	 tM+MB6HaUTi3w==
From: Tianyi Chen <hi@tychen.cc>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Ben Segall <bsegall@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Chuck Lever <cel@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH 0/2] sched/fair, filelock: Advance group runtime on flock contention
Date: Sat, 12 Dec 2026 16:43:06 +0900
Message-ID: <20261212074308.558818-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

I capped a GDBM writer at 5% of one CPU and left the reader uncapped.
The reader could still spend most of a 100 ms period retrying LOCK_NB.
The writer had run out of quota while holding an exclusive flock.
Deferring throttling until return to userspace doesn't help here:
the writer needs to run in userspace before it can drop the lock.

This RFC lets the writer's group draw on its next refill once per
contended flock. The reader contributes no runtime. Every capped
level must opt in, and none can advance more than half its quota.

With libgdbm 1.23 on v7.4-rc6 and cpu.max set to 5000 100000, I got
these results (three boots per kernel, stock tested separately):

                                  read p99 (ms)    >50 ms / 3000
  stock, cpu.max.burst=5000        81.48-85.66          484
  patched, advance off             68.97-84.90          488
  patched, 2500 us advance          2.95-4.11             1

With advances enabled, the writer used 4.99-5.01% of one CPU.

The tradeoff shows up when the writer shares its quota with a busy
sibling. Reader p99 fell from 193-389 to 83-96 ms. Of 2,250 reads,
91 took over 100 ms with advances off and none did with them on,
but the number taking 50-100 ms rose from 195 to 366. The sibling
got less CPU time in two of the three runs and more in the third.

Would it make sense to let an opted-in group use part of its next
refill early on a flock conflict, given that tradeoff?

Thanks,
Tianyi

Tianyi Chen (2):
  sched/fair: Let a throttled group draw on its next refill
  filelock: Hint at a throttled flock acquirer on LOCK_NB conflicts

 Documentation/admin-guide/cgroup-v2.rst |  34 ++++-
 fs/locks.c                              |  69 ++++++++-
 include/linux/filelock.h                |   7 +
 include/linux/sched.h                   |   6 +
 kernel/sched/core.c                     |  82 ++++++++++-
 kernel/sched/fair.c                     | 179 +++++++++++++++++++++++-
 kernel/sched/sched.h                    |   5 +
 7 files changed, 371 insertions(+), 11 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

