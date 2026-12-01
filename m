Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106998;
	b=q+D7EmNxfgrfgbSatzNEEELcbdX1E3FVD+VCZoKlmxvzI9ACYxghmNnXlyll1jIjci6r
	 0EGLj0eS4tvdAMIbmUgVLH+fe9U3c32X/qFLWMhCxLxNTYuBUZlmauWnO2pdPcZJ/9d/V
	 Sj90gMVRw2K8Mfc/UG6FVL9xNMmBwfNE6PyRwRu1+K0GDIRGez5o9TUPaI7LZwlB5QMxH
	 FWYqTx7dSturZvsZjHsY60kPsenogAuPS6kF0WvBV8ul8axxEqaJz4WNGY5n6ybB+c2QL
	 w84aJJRGBrBVakTSf7pQxk0W/wBj6qul8VRgCTIQxpZzbU+snhyQz59TG1ujpLNTvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106998;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=;
	b=FdHQU4Na/ociDQ+nNy2d2PHv+tw0N9X/gZJKDJ0YEBLdyTfEZgUzADS4Yz+Z2Sk4R4AR
	 672B1EmAZxxzl3ep6LSdulESvrRMY6nBuLo5rXWN5975hJLAwNEejAaGijnUp1OxC8abb
	 YQb84FonlIY4gUxCZCrD0A7fkEfCWHxpuAS2F32nMoHCLmE9IM1NECf0bxNtNcrVU0m0k
	 e1p2nVjaoIaO8HxeNCG2aRUOjaaXYYtbY1ic7MPxf+wSHQ31KYe0pKl9UUNX/B+Zb2JdI
	 HHyPD+f0M0CZH+UrCr+BX2QrL8wsfZT8dHlYA3TYOm95q+kUvC8zFnxZlTKRk5QlN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wolber.net;
	spf=pass smtp.mailfrom=wolber.net;
	dkim=pass header.d=wolber.net header.i=@wolber.net header.a=rsa-sha256 header.s=fm2 header.b=VV66kn6t;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oNuH3J37;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B7E606A32A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 06:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B7E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wolber.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolber.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolber.net header.i=@wolber.net header.a=rsa-sha256 header.s=fm2 header.b=VV66kn6t;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oNuH3J37
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 66F191D005DE
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 01:36:37 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-03.internal (MEProxy); Tue, 01 Dec 2026 01:36:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wolber.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796106996;
	 x=1796193396; bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=; b=
	VV66kn6tBNgtTjusj6av6N/NE4yFKt9m1YD1uLf8d3QmnymXGHTn9b2qNf7dmAxY
	JJiwUO/M2fZ43DYx3e6AZMd43d7x+9DzvKcpm9a5zE/k8T0I9k60/dUTcwtCd7Jw
	Xnj6gF3DI316y/94sOw9vZ3MJtJRgTAoy/lnRktGDz1bju7sXEP4VwkCuqAFtBIG
	k0tFGtpbN7aj4oWkU2ZmgJu3lnCN+fHNwiIwHb+rAXymPROwVFugYU9Q5+yhYddY
	mlasvB7sZSHItPiHVXnYGpqGJOjpbgIbCwd+LZIHEZGMEhhbxt9/xHLnLry136H8
	Jkaipmk10+1Ti9jz1whZLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796106996; x=
	1796193396; bh=bEqOylgXKIr/7ins2TprqMrBAQx7bJqKTyd+reo1lwI=; b=o
	NuH3J372PAYX9PkuhUni95P6YPlIFEDxzD7UKIjqukqJNpJv0+sAuIaE+v8To7z+
	orYIuo2hEUj8PHlMcpTkB7dbU0gbgyUWGLa90AOXHCuAoVP4cfJS/Q4TwipftGiU
	39UZb/VPq3JNsihKmdT5+NDk+IXmAv0QNLtH8gIZyjlVdiZcPNVj64pggJE2g1ia
	+Gn6PmL7uL0HZuGqgYRDZNlqheNocfLZgWPBaAXXXHKzKvaMrTTf468Z2nVqcfQK
	93L5pL0Q7qRcCMrCeFGtdwE5+TxL+ksKEcsJICXniTQcKmYkMQDooGDaSLwq/UQ5
	PELFsE8MUbwLa4es1RJ4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolber.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796106996; d=wolber.net;
	mf=PGNodWNrQHdvbGJlci5uZXQ+;
	rt=PGxpbnV4LWRvY0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:Bxbq4uNoxQULOGMfC+wRKEqYMuzcZBSOffUVZO8rVJCCLW3
	gI9nxY4Z83ggM+wVxDg5MFxpfrRqLNSBOdPDj42NEXVQ5yCEuWDczb6Sz8ir9xIS
	141AgK0/UbFUtC1VOCJu7Eq+DMPLlx0Ekk4BEgLAndUa4zfEoUlzrSkVp4hd7TsV
	KB4oiBGuHHA+t0kI4aRCPo+v4EzJZuB3Rq8NimmITeoNKRwTGs3vl60vmuA6++oC
	ZDeRvotHKI98waXg+CxNhtA9KRjgP+pI7bd4vhot5bQamhfx1J0CkjUO2OIzACLr
	Rs5gnzfYLtAk6XoT6aX63LF7VE/sTacD1qiJL+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zN1twbFteaucMN1V27joluYguj66NiTOK3BmRVP71qs=:d5dB1IBoSVz+XN0STz0li1cKGCtDmB++PisfOY3LULo=;
X-ME-Sender: <xms:82oOazdfJ-zO2DWujcVaNxBJ_9kLh0tl15zfUOWUPpYEwasO-9mbDA>
    <xme:82oOa0DIkUDZK5RksOgjjKhfqPSMA0NMVPEiGg11I16T0zZdcTYfRFBah5qRdtc8n
    8N3-6Kl_GQY10Ww084FKxFQukfWUrJKx_NlGEVipzfjqCEbLh_xcEJY>
X-ME-Proxy-Cause: dmFkZTFebYMkUoSd23pxzgcQgMu4JmvTy7x4rZBNGIdPb0C8daLYqfuVeMa60EfjDJj8sB
    Q1hqN17i2G15saN1shj7Xxc29gbf3T/MDVJmUiemZF7j6IgOAKt2focNgUdGMBdEsYs9+0
    fr6c1bUsJ7MPhS+nXnlkH8GTojtWjedJrVvQGVM5r7igwRYoWtHC3R51lGYkM11MJVyIvw
    5aEKTf/wfJMXw2VOrIAd4I8X6qMUHUsOoa2QSL1Ri8PaVfL2O0CuYbsqDk54GgIz/t8uFY
    STwIpx2q+wyNBUsU+w+J2YT6tZW/LMFGghEcNKGxeGyjpgzSnfjB/1PgpuD5iSVN/kFAE+
    MsSMBYUNG4iM9Gj0rDCoc3yeHVHXWNBd6SxprG3jKaWUplmELLSqeLJoFhtw2dX+0qJR/X
    yorDQSpBZZE0eoMKdYgLQBRvFlOgSvbBFhl7/H8hgv4JxVmk7Faxc+6vwRRJ94f5//eIUj
    fSHuO0Ag1vW+JYCf6fNTlpc/qpxabqPRe255Ayx1hLjgdzUwSWrTFlQiVRHf7N7T4WaJpE
    v+pFR1NgRcpQrOEOEC92YiV8dltyT1PEnBKfqK1EGj4cyCxtRDVDm81hlp0Kt0Qd7IjXWC
    LaH+nkQB8YB1TBJjhmLbyYHdzqpOdVs/8lc/iCVIV2uDVoqSrC9eOAnTTBug
X-ME-Proxy: <xmx:82oOa3l3kZpOjLSnW6SPfiVUL-YPbFPixIcfBzrcxsC0bi-70fXX_g>
    <xmx:82oOa2r_A1CtAZ6Uk1dWu7PWLFt_SSeMBZrL3rFoeSNf_sWfV7KqkA>
    <xmx:82oOa5A1NtPV_66am1hS9swacUjWV0Fr89_q00tsVpZQYIuCqEi3TA>
    <xmx:82oOa5FrohVKqUc_USCm957kGKZnznaphFCMeL2ivLEwBgdlhhUTPA>
    <xmx:9GoOa94cf7ZKWm6IUdR5aKo6G7qWsQtnR_uwcV4mMVMCyTqyMre4Xiba>
Feedback-ID: i5cf64821:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 902F018E006C; Tue,  1 Dec 2026 01:36:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AG55NJAxhLYZ
Date: Tue, 01 Dec 2026 06:35:47 +0000
From: "Chuck Wolber" <chuck@wolber.net>
To: "Sasha Levin" <sashal@kernel.org>, linux-kernel@vger.kernel.org
Cc: "Adrian Hunter" <adrian.hunter@intel.com>,
 "Alexander Potapenko" <glider@google.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrey Konovalov" <andreyknvl@gmail.com>,
 "Anton Ivanov" <anton.ivanov@cambridgegreys.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Arnd Bergmann" <arnd@arndb.de>, "Ben Segall" <bsegall@google.com>,
 "Bill Wendling" <morbo@google.com>, "Boqun Feng" <boqun@kernel.org>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>,
 "Dmitry Vyukov" <dvyukov@google.com>,
 "Frantisek Hrbata" <fhrbata@redhat.com>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "H. Peter Anvin" <hpa@zytor.com>, "Ian Rogers" <irogers@google.com>,
 "Ingo Molnar" <mingo@redhat.com>, "James Clark" <james.clark@linaro.org>,
 "Jiri Olsa" <jolsa@kernel.org>, "Johannes Berg" <johannes@sipsolutions.net>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Julian Braha" <julianbraha@gmail.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Justin Stitt" <justinstitt@google.com>,
 "K Prateek Nayak" <kprateek.nayak@amd.com>, kasan-dev@googlegroups.com,
 "Konstantin Khorenko" <khorenko@virtuozzo.com>, linux-doc@vger.kernel.org,
 linux-kbuild@vger.kernel.org, llvm@lists.linux.dev,
 "Marco Elver" <elver@google.com>, "Mark Rutland" <mark.rutland@arm.com>,
 "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mauro Carvalho Chehab" <mchehab@kernel.org>, "Mel Gorman" <mgorman@suse.de>,
 "Namhyung Kim" <namhyung@kernel.org>,
 "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Nicolas Schier" <nsc@kernel.org>, "Paolo Bonzini" <pbonzini@redhat.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 "Peter Oberparleiter" <oberpar@linux.ibm.com>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Richard Weinberger" <richard@nod.at>,
 "Sean Christopherson" <seanjc@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Thomas Gleixner" <tglx@kernel.org>,
 "Valentin Schneider" <vschneid@redhat.com>,
 "Vincent Guittot" <vincent.guittot@linaro.org>,
 "Waiman Long" <longman@redhat.com>, "Will Deacon" <will@kernel.org>,
 x86@kernel.org
Message-Id: <4802f3a7-3201-4c67-a91c-5df5076ccc48@app.fastmail.com>
In-Reply-To: <20261125020603.3934222-1-sashal@kernel.org>
References: <20261125020603.3934222-1-sashal@kernel.org>
Subject: Re: [PATCH v3 00/19] Unify code coverage and add Clang source-based coverage
 with MC/DC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Nov 25, 2026, at 2:05 AM, Sasha Levin wrote:

> Testing
> =======
>
> On v7.4-rc4:


> - Clang 22 with GNU binutils, tinyconfig with source-based coverage and
>   MC/DC: builds without warnings. The payload of the compressed kernel
>   is 33 MB; with the coverage mapping left in, it would be 150 MB.

I have successfully built and tested v3 on x86_64 using LLVM 22.1.8
(including the integrated assembler and LLD) under QEMU 10.0.13,
starting with defconfig on v7.4-rc4 and enabling:

CONFIG_COVERAGE_KERNEL=y
CONFIG_COVERAGE_PROFILE_ALL=y
CONFIG_COVERAGE_MCDC=y
CONFIG_LLVM_COV_KERNEL=y
CONFIG_LLVM_COV_MCDC_MAX_CONDITIONS=44
CONFIG_KUNIT=y
CONFIG_KUNIT_ALL_TESTS=y
# CONFIG_KUNIT_FAULT_TEST is not set

I also enabled CONFIG_FORTIFY_SOURCE and CONFIG_AMD_MEM_ENCRYPT to
exercise the configuration associated with Nathan Chancellor's earlier
kernel hang [1]. I was unable to reproduce that hang.

I was able to execute KUnit tests and successfully extract and process
the resulting LLVM function, line, and MC/DC coverage data.

I encountered an unrelated hang in the drm_panic_helper KUnit suite,
which was resolved by applying the upstream DRM panic screen fix [2].

Testing was limited to the LLVM coverage backend. I have not tested the
GCC/gcov backend.

I will follow up with individual patch reviews.

..Ch:W..

[1] https://lore.kernel.org/all/20241003232938.GA1663252@thelio-3990X/
[2] https://lore.kernel.org/lkml/20261119191038.146963-1-lucid_duck@justthetip.ca/
