Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480519;
	b=X5dTGbE6Vw5O1T1buG2MyF97rdiKDXVZTQnHqtdgjSFMVPhYYFvIorJ+8U8FeS6LW2lq
	 LFiQRi/ryvchxowQUvYuKdADUVegXgXmAl3DxUP/tZO8vEvdavWieWsweVmaUnOOjdB1I
	 O7Ym0rb29yLPoKc6RnOuj+VfaWQVS90viGKIdzCefkOkOTfCYnBDUt9tJbm73fRu/1SYt
	 0BoFYxGiLRC1660M6ZwA3Xm1xj7pEBWWvcwD3FJmHXr/OCM9ub8MMtFvSOYpvUU+Km2Kh
	 uFzzlv8LHYksVWbFe1Vy8zx9v90mvDLyVvV3gixuxZBAzTNIWbHR2sQoLzSTaGjInTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
	b=qBw9cc7Lu4OA0RmdbJZP8y2ey7P46QgaYKLSWSspkMnwAEnOseIoRrsWTfKhUD750bx1
	 i/LCJVc+S3mhOJHMFkOGTqrptzuMud5JRLzWeEQNIrdrR/JC3b1e+My7U16ntYr4QTq4N
	 YXXljx2CQHfXev7vkpWDTxCxySzzruxkcXjVtETDAY96pM0v7pXXyeC80+tJJKBVQCHEO
	 W7RY3g9inXUBSQxMaRuLBlk7Y9l/43lV2GzjERvsVNH66Ml4q7v7SI7sVlNwvl3pESWSp
	 73IM9qcJpgNIYCozUkrwjuyvimytUwpLCSGVPPkJ+93MxNZLuHKELRzB5z9CDREMewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60BC606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so297842c88.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 20:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480518; x=1798085318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=BeiKpsp5HSauGM6h7gGuLaMZsiI+Tf0VseqVgBCywc6+XZTUCEgEvTzDfIExAxKO6K
         eyWWd5alAJ3JaQ49MtIVDsPnnZsEXYfodiBxBwEh71JR9tjBPfe873sQIeCEQMTdID5P
         4R6sckbbamJWu93akH+TdLQXSB0OcwxUrI9vtkbFdNTBe3SyJ5jtODup+3ajjbnnxpDs
         Cuc6eilDO7cZShFT/rABbdxkXya5dn0Fa0k1BK7toCYBbCpWL9UBe/5cUjyPEXLdIl2X
         BoQDoqBdHQ0d8uCyk1aVVqRHd6//unO3xpwVQeiV7lu/b7DJbDKgdt7cOhYJOkIXDwsq
         YebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480518; x=1798085318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=MFRTXwwhfF51vHlISFeaZwJfWDVFdAy7g0VfysuUdzDbdJmm1U7OMXEYfjLWhDv7Cw
         s8JRsE18QBBdayZSScFV+UeL954iwMj2ad38e0Au+SqbxgDjWJYHsDu+cI9ODip5kZrY
         otP7fWIx/frbL9VIvLL4QFEMjYTDPmccXfTG3nm2uZKXpodglVbW1jAb8MyLeZxyBSHp
         SJfU31l22+WSU2LeLtRG3gLWR8eP7mLHuyDEB1UxQTtbvhBJczA1FRiez3QJbBX1FYyE
         lbEzbBAK5MqlHuSQdA1l39npC504S3Zd0BQ1V1StnfDaa4+xHdwAXyKsgKSAdJZSMC4l
         u0eQ==
X-Forwarded-Encrypted: i=1; AL+hErEqYxwycxRTDiLuxHgF/ArGNmcR8tityyqkh3/QYlS+25lMlcXdoV+asaJOAgfboYM4k57xvm0cXOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJgtTVnKVM1ID8uurFnJ1OeeBHypv1W/wxk56NeJFXUu/M2RdI
	2x7wH6r1JYHSczB+vGgB527q9j08dHMXfATQ6RXyf5p4LpfZXW7TiOC/
X-Gm-Gg: AZFdTZesMLLG55jxHXl9VnJV47IAleatRo2vt7kEP9alMiYNFtdaweZQFoIJQ5czWV1
	21H/hlCw4qTCNgHPoAr6rLT1DPtMiFQKWOT1Xzu+KBllMXhIDx0Yr0uDuWOfup/37NaeMRFVe6G
	sBrQgHT2WK7G7S+0kOHieZk9VFFO0fwNLBSFRmxuHWz2Yi0fMd2+A++o2OBh1e6uGoCtMwJmr6U
	14MFln3aYurKD0seBLkkiHMD3MuHkxo7S9Aqt+dQeVEKxCz3SeGNGdsxYz/DFNpTcYq1baTmbdg
	8abYOZ63aNQbxZUhHrr8E2w9ndE3bWQip19KAgyKd9geYXKntPakR2DVPQ4skuggP0Ad4Ts+Obe
	PhhnIBj8gFUxzdGb2yJPQT6dn66Kv5pRoLhOMEdMsTfPOAGBYT4lawh/9eCMxjt0rx4SN3N+i5E
	UXlM004dssCoO3bQ457MRxvnQuGeqFVIg/oOSF1kQ67BE1yYW4pwSjVnVpau5UpynVZw5x92UbD
	xKzt5nvkeCDzxofpa9M/+RayyRMDwb5smypEYtcruCsxGMPmXr/mmBVqj7cDjOpZY09+X7LQapA
	PsL/7ZMAL067+sqn5m+FO74LjJPVe8MHA1sQOJOJ4i6J9BkOC42xLIUYuCxo2eQlENXDdSuhknW
	unOw8Vgl5nBFWp9WNxe01c1G9wg5goHfd3fbaVBr4CbGrBA==
X-Received: by 2002:a05:7022:b188:20b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1bc086fd46cmr514789c88.15.1797480517974;
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14807371c88.3.2026.12.16.20.08.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Message-ID: <98e7beaf-9bd2-4127-b015-3d96731fc71a@gmail.com>
Date: Wed, 16 Dec 2026 20:08:36 -0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] MIPS: SiByte: Add HW PMU support
To: linux-mips@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:PERFORMANCE EVENTS SUBSYSTEM" <linux-perf-users@vger.kernel.org>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>
References: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/16/2026 9:38 AM, Florian Fainelli wrote:
> This patch series resurrects the SiByte HW PMU support which used to be
> supported with oprofile but was later removed.
> 
> Changes in v3:
> 
> - Use boot_cpu_type() when identifying the SB1/SB1A PMU instead of
>    current_cpu_type(), avoiding a preemptible-context processor ID lookup.
> 
> Changes in v2:
> 
> • Preserve usercopy fault state during callchain unwinding. Save and
>    restore current->thread.cp0_baduaddr so faulting unwinder reads cannot
>    corrupt an interrupted usercopy’s recovery
> 
> • Balance PMU event initialization cleanup. Release resources exactly
>    once on initialization failure and install the destroy callback only on
>    success. Also check event type before rejecting unsupported attributes,
>    allowing unrelated events to fall back to another PMU
> 
> • Keep disabled PMU interrupts masked after EOI. Add an SB1 IRQ flow
>    wrapper that reapplies the mask when interrupt work disables the last
>    event; the generic CPU IRQ EOI would otherwise unmask IP7 again
> 
> • Fix a documentation heading underline in sb1-pmu.rst (Randy, sashiko)

Ping? Does this look good enough to be applied through the MIPS tree? 
Thanks!

> 
> Florian Fainelli (3):
>    MIPS: SiByte: Wire up the CPU interrupt controller
>    MIPS: perf: Add SB1 userspace callchain unwinding
>    MIPS: perf: Add SB1 and SB1A performance counter support
> 
>   Documentation/arch/mips/index.rst       |   1 +
>   Documentation/arch/mips/sb1-pmu.rst     | 162 ++++++++++
>   arch/mips/include/asm/mach-sibyte/irq.h |  10 +
>   arch/mips/kernel/perf_event.c           | 110 ++++++-
>   arch/mips/kernel/perf_event_mipsxx.c    | 397 ++++++++++++++++++++++--
>   arch/mips/sibyte/bcm1480/irq.c          |   7 +-
>   arch/mips/sibyte/sb1250/irq.c           |   3 +
>   include/linux/cpuhotplug.h              |   1 +
>   8 files changed, 666 insertions(+), 25 deletions(-)
>   create mode 100644 Documentation/arch/mips/sb1-pmu.rst
>   create mode 100644 arch/mips/include/asm/mach-sibyte/irq.h
> 

-- 
Florian

