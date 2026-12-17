Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534028;
	b=44AjPeKnZU6/2nxRLeKlnJ9ohCnk+pWMVXUwmQMLph3mc4iEmQnFXlixs5ejn2WN2CaO
	 kt+eFklee79470RbQw/emTypVZQrZL5zBDYylI4JPSYQSew5dX2xjA8VC+zrYsFnJD2dN
	 4RV1zj0l55NML4xqjfY2ovc3rRmy1Y/hFWuhsYQsoBt1YEKqIXbtQJOjZLYDbY7Yu9sS/
	 wCxSgWIc/tH1KDr5grgH8+WagTBYAOU9O2GTuowkkbMTDbFpLLfEhSLt32jXXKwyGhYpA
	 xM01FT9U2Kk3TZhLz6Q4m8osyEijHaezKbnhW+dTlSaT/NQcAPXN5xCzgA2zK0NGYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534028;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1uFCJ65uv7GwCyWr68CHPN2s8QzHAVzRIR/GXL2SCZ8=;
	b=TVzWBXuurbXUahWwkh/XHHbvUt/qH1+zOPcEGhoqvTQxzfu6Z0XCioqO065OUsdRRNKP
	 1H+zefY4DJBVHR6cIO+ZVsRb4/yAHWe9bQkk3Y1WZiPYvxJ/4y+qqKF+sDYJdqeuw58UM
	 Ji5cdfOoUZbptW+pjA5BcihdmVGTJzus4GFh+iN4R92PgBUqzI1LSXal7U62D6C7C6uat
	 OMJbUX5vFLianIRACxUNwfT7bwOgW+ERNKRzWagzFhkMbAhkyyy3ZtkIongnWDNijZ+1h
	 XB+RKyfAAYmi9fdLCbMhHtwDgWIv3dBHCOSBvcGBJk//0uf9mOyzCBP0YuAiFrH9R4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANG0pipb;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD9606A32E
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DD9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANG0pipb
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J52K9dOPdXjxdzhHtTky43Qlo30G+bBuI5P44l8HMa0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797534026; v=1; x=1798138826;
 b=ANG0pipb3NLaWa2n4PJzwMq+5SrX+W4zcXMLKD1PjlfRK0lndCxUrQyDlfbPQhrvt2BQu/Bu
 h/gKFSIcsENdN6ZghOYwzyKz8eRzx/goVNAQX7fw9Tpt9Gd8GF+8DKfoVD3fvOq8HnvStu/bCiO
 NNHDptcJuiKxayySTOJ/cPTQ=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f09076396ff817b4;
	Thu, 17 Dec 2026 19:00:20 +0000
X-Mizu-Trace-ID: f09076396ff817b4
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Date: Thu, 17 Dec 2026 20:00:19 +0100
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
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, pjw@kernel.org,
 himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org,
 aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, alex@ghiti.fr,
 irogers@google.com, adrian.hunter@intel.com, palmer@dabbelt.com,
 james.clark@linaro.org, will@kernel.org, tglx@kernel.org, corbet@lwn.net,
 rdunlap@infradead.org, shuah@kernel.org, yuanzhu@bytedance.com,
 yang.susheng@zte.com.cn, conor@kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 anup.patel@oss.qualcomm.com
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com>
 <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
 <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/16/26 10:50, Zhanpeng Zhang wrote:
> Hi Clément,
> 
> On 12/16/26 4:51 PM, Clement Leger wrote:
>>
>>
>> [...]
>>
>> Hey Zhanpeng,
>>
>> While developnig tghe KVM SSE support, I encountered some crash when VS-
>> mode is interrupted and an SSE event is delivered. The problem comes
>> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
>> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
>> trap happens while in the  handler (page fault or whatever), upon trap
>> returning (sret), the execution will resume in virt mode and it will crash.
>>
>> The fix is to clear SPV when entering the handler:
>>
>>     li s5, 0
>>     li t0, HSTATUS_SPV
>>     ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1)
>>
>> Also, try to do that as early as possible (ie right after saving the
>> registers so that any trap happening early in this section behaves
>> correctly.
>>
> Thanks for catching this!
> 
> Since the PMU counter delegation series has landed in
> riscv/for-next, I'll rebase the SSE series and post v15 before next
> weekend. I'll include your suggested change to clear SPV early on entry.
> 
> While reviewing the entry path, I also noticed that we don't
> preserve `htval` and `htinst` across SSE handling.
> 
> If an SSE interrupts the KVM guest exit path before KVM has saved
> these CSRs, a nested trap into HS-mode could overwrite the original
> trap information.
> 
> I'm inclined to preserve both CSRs as well, along these lines:
> 
>       /* Entry */
>       ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
>       ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)
> 
>       /* Exit */
>       ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
>       ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)
> 

Hey Zhanpeng,

Is there any specific reason to save these ones ? I mean, did you 
identified a scenario that involve htval and htinst being clobbered ? ie 
can some code be executed in SSE context and clobbers these ?

Thanks,

Clément

> I've run some basic tests with both changes, and it looks good.
> 
> Thanks,
> Zhanpeng
> 
>> Thanks,
>>
>> Clément
>>
>>
>>> [...]

