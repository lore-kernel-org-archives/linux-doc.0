Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896851;
	b=JdbykAWWdwPcZ+uPkooqj6nAKB5GfYjfcbqAOF4wCFf9NbEn7k0vgQE6KhdpV8aF6slO
	 6dUHjSznYS1hTaq7tE9XdT0QcT7pPI+vBEIZvTbnA+NkfRW1KzOgd2b+D5iPBgLRRNsOA
	 bAmF0rmJ8EsMlSrFCFclk0NNL7WvFCzwh0gW9O+LCm/BCpG4cNX1K3Gv2b25h8oaQkUUc
	 tYtQRmiamXWgyKRWqVFMlvTEuT4W6SdyOCAcxG1zdS185xHIelR8brXPgzOUkTeoQqx5/
	 5QWKpyeNO7io5kfwnU4YWIVHqc5mtOM2DiN5dnFX29wC+jYbK8AcppR5YkkhiRvQUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=fGJA4B/faAvmSSFt2iXoa6nTr+34QhVQPX/C5Cvg18UDET+RDbS3KBlXGKEH2BR6xsGz
	 NrPs/qCJrlaIy4nm06Wctb3Nc7pXkV6uZFQpf81uHGeuk5CkgQdD70N6Ef2Edn0hxo+Rn
	 OZJXprhfAjoClSS3wM185xv1wsJO+5JgUEaT64eC3h9LzgJmKum+43EoUuFGy22FrU9xm
	 CQ+rpDN5cVKDPlL7WunIveTT+30bed03wsJbDKZ/4ZdUAhCKnVBVUY8EJL+yVayRC+A82
	 mG+IhcWvHqmbhD18FbQ+y2bBnc9zJAt9jQWgfoHiQsi7bwXEJaZIl4EkV16ABGeGiOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BggDI0qB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cYB9jitY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2455D606A323
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2455D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BggDI0qB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cYB9jitY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896850;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
	b=BggDI0qBnf6bhS+p4vGMRE4wLO1fLRtjZ6d1pmtpSlcaRAVh3hSBST51YwafG+94+wdpcW
	+KwMsk+ZQ8R5xh1dLLe4ofF3NW3y2IRmci+xNmOjbZeWF0IE2Ja2MGR87yjIMaxJnpQhgp
	AHmoKB5Tjfbcz2IFacSWTPbMaVkUcwA=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-277-Q7NQkpshN7ue3D5a-kiEjw-1; Thu, 10 Dec 2026 10:00:47 +0000
X-MC-Unique: Q7NQkpshN7ue3D5a-kiEjw-1
X-Mimecast-MFC-AGG-ID: Q7NQkpshN7ue3D5a-kiEjw_1796896847
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso513620a91.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796896847; x=1797501647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=cYB9jitYHSLq6zMg/Xc1+B2n/UyTrLp+cNkh2cjb1troXolena7348z+3D63AcUhTp
         rBPmbgrFtqZ6diYZ/9dJdNHyuy+kRr+Xw4WeqvDVRzb1PJTjfLo5H56xTTZtFz7WRS59
         KGET6FgIyKD8N2a09p+HlKLZhzVVzAFvm0CVGjk5AbXvmnciZkxAnyP8cSaYqN/Agi0j
         3SNEHvv8Poq2SX7GOLmpXIFUuKoIWZEOJK1dZVH+DHxm32RqV9u1xW6yA3OFKHsTO8lV
         0rtPJ1ZGaQGtKv4kzkzjjU3Lkl3I6t53PlkGeOjVhRx6uVhP8ZnIbAjnPqNzoU/bvmK2
         0I+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896847; x=1797501647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsnNTx80WnjaCwhUV2U2aTcbR/THqJjOkjyN/92F6QM=;
        b=Uo0/9oILGz4AHT7IPQHcibCLWs6tlXy/L1ksKv1zlswynvVjTzm8ju/pV7siCA2FDB
         QZB3fGVW/aNcfTnQqh6fMyBUq9G3wcQg6bpFSjAL8yKe7a6x5kquVI8BbD/HZ8/5yic1
         HjB0smluo7Y5vUK9kdz2ardZxesoXh2NHaTyBA+CzUGfgO1XZleIRJb3gHZmpTHCIw4M
         8wlf+fRY7oBtejw8Gcks8d2493PvTky2AA+U5U4f3EcQPSLfGKlqc5HnJl7Ko5tXtW2z
         K3gZtUO/HeLPxunXALoRsf8K8ng5lPYLl5Byw26UoL+VcBM8QL2g3RuFehcMq7rh16R6
         tTIA==
X-Forwarded-Encrypted: i=1; AL+hErEGO05uwxbCMhNl8SFN8PF32ykXWBTqP20WLRJwnJG0MfcqzgOUBRywOpcpBTsRanHfWxq7+XAsVJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG43Lu9xlngjjH04aqKFWQO0O8d2ioUw7qSQQMTNJQ9Bv8utqBP
	ndqUwHqyoATX0ZVxgtbDslbcRw20Jhs3vQCCa63vXXGhshqE49CcYGGehymoPMgpwmXVRV6Iq9B
	qDdcYvDNM3kzGamAfiEeTp0JvMGC7gagidftfAmTJ2y3glHTRnTt9uI/ATrpJ5kJ809/hOw==
X-Gm-Gg: AZFdTZfOYsNZnzNx86usQHVxWfJ2nSCCn4iWRCtUnJ/G6ky2LQSg8xC7fqA2UTM8k2w
	q0vCFLzmsYDBJtwA9IHlpAibbeTos0aFl2/VVudgOtw3nq19vfMZK3BgZfRWsmgow6bHLzULyJw
	RdQJmJQLQyEREv7ab5evDYR62/U98u9FDNty/4+dBxUVD04gGkoqO7Kq4zK+Td4HEmTg4zy6VzN
	FdFTbSAzVQPmUbRvR7+H8os5c7YuFP7lrn6lmXAjTQwbpnKG8CCV5dR7S/epOSyN/RBmbcdLxs+
	3yrCDNmjrA0cAe6XyGrTqXwyYNlu8YaURWmk+8+XiySEdVJ2uDWfa95Bswkr5D6kD9O3/gqQtCZ
	whd+sXIki3VEzq6I4SqdZeyowQkGRVy9Rz0fsHN99/vyx87d2xZiByJ49rHsfGzGMj9fC
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942680a91.31.1796896846508;
        Thu, 10 Dec 2026 02:00:46 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr5942645a91.31.1796896845955;
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm3527151b3a.48.2026.12.10.02.00.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:45 -0800 (PST)
Message-ID: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Date: Thu, 10 Dec 2026 15:30:39 +0530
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
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axmSHD658nhKrC8r@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chris,

On 09/12/26 11:08 pm, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> The panic quoted in the changelog is a latent NULL deref in KHO's
>> error path, not a direct memtest fault. kho_memory_init_early() leaves
>> kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>> free_area_init() then calls kho_bootmem_overlap(), which dereferences
>> kho_bootmem[i].
> 
> Yes, you're right that the panic itself comes from the error path. That's
> fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
> series [0], which sets kho_bootmem before anything in
> kho_memory_init_early() can fail.
I hadn't checked your other patch at the time. Feel free to use
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> 
>> So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>> NULL check in kho_bootmem_overlap() alone is not enough because it
>> leaves a stale count behind.
> 
> I still don't think that's enough :-) By the time kho_memory_init_early()
> runs, memtest has already overwritten the memory the previous kernel
> preserved, including the handover FDT. So we should still make them not
> selectable together, especially given that memtest= may be carried over
> from the previous cmdline innocently.
> 
> So unless you have any objections, I think this should still go out, just
> without the NULL dereference in the commit message, if that sounds good?
> 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

-- 
Regards,
Mukesh Pilaniya

