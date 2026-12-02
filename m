Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183347;
	b=AcY9o7X1qRpMFg4d7bTx60KSEQL+/L9Q2Fgnlxnzkysim0eU3dYGJdpSsa61ZYQkcAj1
	 uXuDD1a6i3Rfai6DoY8GqZ4vLWvalVx/CJ4FdgehzeAia4TQ9BeFPXzRawGEcCYAPxLDk
	 pp3K3Avw19CnjTWRUJvc/8Uw1rMQgr7/cNGNubCBdyGoCWvwQrwWrdVATgp9/SyvO/EHD
	 mS/+4Yp9IzSdgsgk5F90lR5n/4JTunGaKCkS+PoXXABgx2NyOy9cVB7G7TkBq2IjEZ435
	 0AJqJ4dvmasMmAiGTqf3y0qvSzgIvBqDp3NGGCAVewDii4ahNEZXmdMgokx5JcTNfiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:User-Agent:X-Original-From:In-Reply-To:Mime-Version:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
	b=dJgCDuUzR/Lspe3yL618ImBKFUKbWkjv1Qo15Ic9iSdAfn9lWC70Fg1o/Gu8gC04nZcx
	 pAwDA9JZSAQBvchA300Jr3dTpv57GH/kg77sL0ivY21pkqRbxItVPmWYfwhUXjKvBJllS
	 CwUWRScFhHy87ba8gqx7nWcNeE23qTxrrFEFkpy22q850k+eIJuFUDqmM/BTOwgKtnyvJ
	 7qNM+AVa1AOufXfNL1AWHsgUA8zv5nWPVklmMcOwd3sq3yFeV/ACNPgnlAtG+PklnMJsT
	 Fzxud/k9zAF+FmpDcXZ4ElcCBmJ7SCzdLbvy1doRKGoy+fRWewwQhX7droYRRHcsqPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667A3606A31A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 03:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e2fcc300so113246687b3.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 19:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183341; cv=none;
        d=google.com; s=arc-20260327;
        b=QXyHncghB2PbnYulHUZe+ieNgmsay4lnoXhdQ2yOSrFAZWlRPEk3e/xsQ1BoVIiKos
         1wLPGssKzhNhQ61oHf1cnTYXxWu+U6vwYZ7f6ce0iQLheKfOPAbGblaWvXsotj7cZ5I+
         UJ1US1w00FNfJXff+J3upBK/13XtDCOIaOErSJnKQJaee9SD2AcowhqD188PhgLJ9jej
         0gXGc7C64NLVuZcM9Jal8e0scXniWzyXBIQQCG3Bmpp/5l0B6JRB6VslgfKOy0IWIXcX
         raP15zADZZ7MgtfsGGtN4nV4ANh6ZVWSt4S2cbKspyQLFhWlneszUFmC2GQPSTsnUSvg
         l8LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:mime-version:in-reply-to
         :user-agent:from:dkim-signature;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        fh=OUlkfZlzIt1CW9Qe+K4oVmvlWjav+Jf+vlqIVEgEoPU=;
        b=No12ly67ExT57OQ8aq51mAqoL37wiutgBO6dDXDoZKr0TCfu66Nojs2SuCrqKQddIe
         QU2Mk5y8JboWCy/g3RJ8te9yIhLzdLhKTtHI+k6me/F2BAXgGBUiE3h85Xa1Mlbr8KxZ
         /oVx1n+Cbjr4JqrtGh2ar3nbL56s0FQQn/BGXaXxgTkQWIRVu2zqvP3Q7Yl61viEnk5S
         Gct/F2ryBLq6DcegQKicNQtfyHmztG69LHo9P8U3NROqMczJAZGJEjyxTCG4ql+VJSkI
         R/W18bUfA53XDHeOdAE9YUZfkLGULAlVB8gzE9IFxri6dNK3O1uxu5IThTZz+xvDaGcq
         UpCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796183341; x=1796788141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=D+25LlHQSl+a/8F/1Yz9m5v+Ek9rWbhs/juc+urKiwmkYlTdS3MBRva12CdnXvXXtV
         KWYBw2LgAfEDJpiQL1ctQRU3ln4QIz2RFck1cbYPkqExyaUyRbn2z3yFXWhxcgpqXsih
         rUVQ4dIrYI6DHRpO3UiF4I55oRlTQdaE3eQCBAr9BfI/HjyQqLighJtMBgx6vNHcufrH
         OqE8WBnURRaH++RLLiwe/ZMcQPlt+VLyr3FZq8naDMJsgv8B6nDSipFX66vLFqDw+Hez
         2r483gyx01aJNI+ZRSEHqLkK9gC8G9syh8la678Zzos/rGMHFm5HTqYK4ZdHfYgozYw+
         gKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183341; x=1796788141;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=ijl3b7LF5GAx6Zxzl0Ga1tX6AMKqTFKYHcbH8cfSA9Ui88+uy7WyIooLadflHb6pkp
         u6lfHvpTnYIX7pVLVJ1vCOkGl0wEVQ6qlJqa6Zte2eysHMXVH29vUFok8DPKaclY6AWT
         uM6EMOMXUIXxTT+xTXpNpEvD3WK4RBIcRX5oPl1HI2R+xde+xg7hNfA7BpNOuvo8jvaT
         eO0ahq77KlJYQEuDY1p+LDBOihNIp5OHTcfYhb4vGAdfm8V+Lljin1sUWDPvEPe+4Whg
         VOPNu+WUFT06sjnpVOUQoXhpUc0Eb8Ll4dRHq4gVTqn34axmqFF9l9yTxpTOW/iTFZHv
         gxPA==
X-Forwarded-Encrypted: i=1; AL+hErGqujb3k6+ENQoHnxuyuPBB+CzTzmwlFgb/FpKB8FoRhylPqTPMpQCug4ll/PFbiNGZlRjTJ9h6q4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6kyBygIgEkqIrBSB7/HF3VW0GFkjqfK3Ox/ebjbNtpap4zBYO
	z//R/uhHVZVOMAg03M+L7Rzls03KJpWKUUWxc7mecHWd+QhbB/kOCGZjAoXlQBIjCnliQ7kkwjY
	xRbgScsMS9Gflf0c0+F6BDc0e2/gOnmYr5dCMPA5a3w==
X-Gm-Gg: AZFdTZdFRZxzHezrHXrAE/TNsE9/8mEx+vzD3bEFLb3udcezOANhVpxn5S+YuYzlYF4
	i52gE6lfXbuOEXPHPYO2JfS9A4od2uhCAPMuPiWN4X6QZp0KmTEqXAefReV1Q4kS9XwcFTSk7sv
	PnGP+nMcw2/aX+C6JNuxaig5F2S6yOL5VthC7UPGA9LcbhbZ8qGWh9tsbh0zXA7Ezgb5O8nwvJx
	YpYxAps1GRR+UTxCtlWrOLVcHvEydJiPZkT3Ec4i78NhJ7gpD0Qa32IdaLCNzXX83med0yQn25X
	0FG/15ZtHi60AzKMdh9nr3rETxUHvAlbNk3rtBgKhol1fHgASgPukPNXHkcURnepJhVVX5n+ouA
	gsO8khLIs7WoiPNajp8chEj0oUNWD5r2NiX4=
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id
 00721157ae682-8b5942b15cemr76722667b3.58.1796183341268; Tue, 01 Dec 2026
 19:49:01 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:49:00 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
Date: Tue, 1 Dec 2026 21:48:59 -0600
X-Gm-Features: Aa3M54o_WTgpanL-dLuISYpJN9bpyu8qbiQw_ZanTdHMLyGH7DTKrMHf2mkfilc
Message-ID: <CACnXVneq7iv-apbzhTsUotqqOFq9R7Paj4KCYpabJ2fUfvpJMA@mail.gmail.com>
Subject: Re: [PATCH v13 00/11] riscv: add SBI Supervisor Software Events support
To: pjw@kernel.org, himanshu.chauhan@oss.qualcomm.com, 
	Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, 
	adrian.hunter@intel.com, james.clark@linaro.org, will@kernel.org, 
	tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, conor@kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

I went through the Sashiko reports for v13. Most appear to be false
positives after checking the relevant code paths. I've addressed the
following findings in v14:

- v13 02/11: Keep a valid task pointer available during nested SSE
   entry [1].
- v13 07/11: Validate the starting kernel frame, fix function graph
   unwinding, and share the user address-space checks between FP
   callchains and DWARF stack copies [2].

Thanks,
Zhanpeng

[1]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=2
[2]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
