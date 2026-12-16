Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414612;
	b=fYhbzu5aImY/q7Y0IDSnRbTiwVYlFu35JV8uPsExZs2VaaiFg3skyDuT3/r7qOLXO6rc
	 wuEvhXIfUZzoLDEZcHAgaYsQdYejig63YGJF4iNvtCi1UTI2yiMID6h/4G56DTOfTdsXZ
	 zLSiC4rLMN6VEZEEKSLrTQwAO3iqwYOWkzviHh1oazkWMbwYMeGr/obPzxWDA5lXCfqhX
	 t0RwlXo+j9fdW965RVrS7QfKRfwvnNn0iEH1ufkBS5rKujVF8kkJj3h7NW+9ImbHqnEvf
	 +u3Cz2oe00lAZde5KkpHlu0A1wj+yUIQgEfh439il0L87zl489tSNqkX+pY+lCVdQZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:References:From:User-Agent:X-Original-From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
	b=sSkBlaX96n7w68nfNTBCBxZzX01+A2uZZWEX8++Am19XH9RKdlvhWZPJXGp+YARfC+0J
	 f1r5VF3ZViwgZU3po/fqFSOM8asfq88d73GV7ErOzs5qzmS+SCztxaRUyrqZ5wxtNABkv
	 RPr3MoCJV23lD/Gd6Aea154bW9b3U89BBhRCilavT6KvH99caM6CnY+L6L95jYgl9dzsL
	 Qo72WQvZ1hHX6k/y0FM8AUUKFL3yZL6VBCbcMMfKfN5iDpx7cy+o7JvBOTi8BE3mFBCHI
	 Uf7gl/p0taRrQx8/TJXOtqgHH6/+1h7LR4dCUsffPDTdvJ323xXbyJNdG9TaN/S7dDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD8A606A31F
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7c85ac7f6so1215837b3.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 01:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414611; cv=none;
        d=google.com; s=arc-20260327;
        b=Hdo/NeOoDfnFcWXO6l9S2YKmvsdu9gw8ff7vZX6QGfxp0gEHDQcYUEuyYcnGbPYaN9
         cEY+c3RZIjPdT+KR+B/1fg68d8PTAyjTgtngCX+RAWK2yhui8RzDDN4lgFnvD941Pr13
         rkEGrzkeAV4JP7c9riJdxN8am7mEn7tMijHIVTtJ7sXw11K53O14P/LLdhPG2O306iaT
         +XOLxqevttHSqRpKKsIuR/TTIXwepC9mgg1J6YmpKOgnMPsBH25fz8c3cjmioTbl+vTU
         HTl33ONaTitabZy1v/zxsDjngc3On0JmCNqszRVFTNzSNf2BPd2VlBbUO10pKxJzXqBQ
         04DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :from:references:in-reply-to:mime-version:dkim-signature;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        fh=Y77bVb39RGVnYVYww3rChKBCaAs2bIgaTvNW2MY9uM4=;
        b=ZE8wsF7UVH3SNAv1DQRGVXPet8dKILnsqAmBhtgbu712SXLv8EWvJRMIlENly8gPzM
         tTP9XNQ7FMmk4PNSvywPiXWs8dKua0YPgfz8+LYBcCcgq6Pek02/sfnqopZ0eZ1dOdmm
         enlvBbNwDJwMPQfXKhFqYuqOLxXkP+ZOOYj+joNHWPKSGeu/j0TLrRmgBcRz/qPGl11S
         9hzsCBx4obgR85Kg/hM+eN4TXaB1bjOHKysGmsj8nvSEVu30gCQCwYOW5l0WGRTnmI/u
         EbQYQyG7AtkklBp7ed4PRFiNldm34Oa3cGDEdoA43IQPXIWGRvpCPrspSFlp9i2z2PXJ
         JKwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797414611; x=1798019411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=eZKa3pwncl3e0AARSw7sl17L6oR7ijQuWU9Y0kZW6bDn5NbpPRHyLW67o5fpAlUpEr
         E5SeGrEP5o7XBlv1YEWzB5968YBiuttGm2lF0loxnKiLKjK0BLNAm3pymvZDffmjnDvS
         cFqVUOB3VkJ6DleALlV3rXkKvg6ykQ3BLaIvrC0apPFGQGTEbXjbnT8rQw4fGFtMRA5a
         zj/2zox5X14YWEAdJz5QHhvrfwenV1pk7LokDzTPOM182aDfPGufmoL7GBMCooi5cVg8
         AG6h0BPxrTvFYGDl7esb3snKr0oqIL2Fq9rBpmingt8HAykmzP5Am6mhKIRLj0roul6a
         zNfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414611; x=1798019411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=SyM63UPHWgDZhzUvyo1APo61zTeSUw0v4eQ9jWywxti5xtLiovCRyjpaCOd9BFgWLV
         wNCT3rep+UzL4xw1oX7jYgKrbyKyaVpTC5bFvyRfW+QIXRa3CzlruY0sCd7I4ZNwlu94
         g4BU7BWCoT6UKRiQ5rNKb9+S//tN7umPupWY/kBAUGN3c0LCDjFjlbHMVcolC/BHPbEh
         IW7Uwadvxo35393zZpgcH6CI+LkaxUMhZJgomvvKQwNK492bOgKwLySbS4bve/qFRWrg
         SdhAW8HFcF2PA49+6N2nEOVwhUgWJxlw3teA01Arjt+RXdKlLEBmEGnNn4nvgrqiIL4/
         uQug==
X-Forwarded-Encrypted: i=1; AL+hErF+Pxq67TCXjecAzbedGo9CyKjmfCfXBWzqRc0w5JdVdEYKcVhNsX8PcqQMIZo+oho/hO4gG+A7YyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnq7DuIYm59EtSdXsapAFRmIgwFELv67uOJ0nx+TxfQveB0izr
	mQE5AUZ8ODy9Cz9uCgjiFj6n0jHEvm/GHdZJaCmBclqQs8o/dz9+5aluSSYSndd6btwt9OCA3M2
	Ajv3b2Pz1CuvpvTHiZW85SXreKjwui0FpjGyG50grKg==
X-Gm-Gg: AZFdTZe+Mu4mDKdk6EupnncdcX0QxUuzhrt6gp2j1mMGPZek9xBw/EmqcdFTL8bFQ7u
	cqyEDtJ0ZXLJ5ThCZt2cUo3JY+qXqLuwEB6TtCngAyMB9F/txSIxJluYqaqCNgri3LaxZm+mM9+
	vqWpaQEkaIyDqWVSBWo+/v5gV/eX9rP+Jei8q6RHxBYb/5gBL7BrLjwQXDbwlf+N5k1bswBSRrK
	VI2UDthFMlXG0iD9G99CF2I4zt891H8Q9ZaCtlLTmXJg3N4nDZ8NoeLvMIm4z+ZUZ3iPO3sJRSZ
	HwkXb7SklN7y2TUYUHXDddEMa8NP0eTHC+tYG5i9KLgdCV9hSoXdOMwan+9c9rHHZppFDhWosMv
	nhKXw3gpwekrYNbKuyoftQ4zFLkOD0knehMWviBda//FllGDTSMQPw/V/a5ov
X-Received: by 2002:a05:690c:a213:10b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b7bb0fc5b1mr5770027b3.24.1797414610871; Wed, 16 Dec 2026
 01:50:10 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 01:50:08 -0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com> <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Date: Wed, 16 Dec 2026 01:50:08 -0800
X-Gm-Features: Aa3M54o_dyr64SMpUSK84_YJdOqQJZ4_4mlvZnputBR6KtGNhYmXyWUtC8w64Gc
Message-ID: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Clement Leger <clement.leger@linux.dev>, pjw@kernel.org, 
	himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	alex@ghiti.fr, irogers@google.com, adrian.hunter@intel.com, 
	palmer@dabbelt.com, james.clark@linaro.org, will@kernel.org, tglx@kernel.org, 
	corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, conor@kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 12/16/26 4:51 PM, Clement Leger wrote:
>
>
>[...]
>
> Hey Zhanpeng,
>
> While developnig tghe KVM SSE support, I encountered some crash when VS-
> mode is interrupted and an SSE event is delivered. The problem comes
> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
> trap happens while in the=C2=A0 handler (page fault or whatever), upon tr=
ap
> returning (sret), the execution will resume in virt mode and it will cras=
h.
>
> The fix is to clear SPV when entering the handler:
>
>  =C2=A0 li s5, 0
>  =C2=A0 li t0, HSTATUS_SPV
>  =C2=A0 ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1=
)
>
> Also, try to do that as early as possible (ie right after saving the
> registers so that any trap happening early in this section behaves
> correctly.
>
Thanks for catching this!

Since the PMU counter delegation series has landed in
riscv/for-next, I'll rebase the SSE series and post v15 before next
weekend. I'll include your suggested change to clear SPV early on entry.

While reviewing the entry path, I also noticed that we don't
preserve `htval` and `htinst` across SSE handling.

If an SSE interrupts the KVM guest exit path before KVM has saved
these CSRs, a nested trap into HS-mode could overwrite the original
trap information.

I'm inclined to preserve both CSRs as well, along these lines:

     /* Entry */
     ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)

     /* Exit */
     ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)

I've run some basic tests with both changes, and it looks good.

Thanks,
Zhanpeng

> Thanks,
>
> Cl=C3=A9ment
>
>
>> [...]
