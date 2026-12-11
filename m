Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=Ymrr4yc4ic2llV1f0ZRwmlyP6mfR93LBACSLrwcYAechRwmoKQHPbx2RpbFstyuUPZhu
	 NSbuQh7/NXObqIQUZUa3bPRuGLkF1mX9tKorcNMHYTyZnttwTy1wFyiJh/Mw/Ryr7Eoyf
	 1RPziGSi+RiSRWgTE+azOcqx2mQV96LuHfJ1cirzuVGYZmhk5Qiz3dzpTn/Bd13+EJCGp
	 gAdxZBYkKNxjzG3tfPDOORTjCeNSI3+JSlp3Z9WYen64q0sTrsGPcDPVm8o58fxlzPWfz
	 XNl9se7n7BEjhHE9qWY5VhJVUg1anxqmclL9PI4ahwl74TekVmI4c6XKiixVsnPXUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=HxrjDxaotxiyqeGDyuiqjrJtLzBTEqZNefRhEeTPCfdbeiNyjntSa8VjscKsFLiC83dN
	 2ePzyqPCZ9YsWipCJlxryEXf5MwPpXi/47HY8hzwBovIoD8X6ajh4ts3tpFanvcX4LK4O
	 XewkencmXpBYItAPRYLcDww2s2A7Mf6udFuCW2lsQj2vQvBpCMtYSMVFQkxgdffWdet0f
	 d/oq17k+Gyw+u9EBsOF6RaJ3uwFImrKBl0NKm1fmT58mEMwuGwop1TDKdHkD2fyAjvKE1
	 LtH+32Cme7WY2jRKlfnqH+gJY2byEu6U5kIBEJGWDda26ljV8fg8Odv5GaDQGGwT10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC60606A688
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC60606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJuKYGqF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso7114975e9.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=FJuKYGqFONjdoGawpofWUS2Nh0+u9KY11ntTD2nkISujL6RIseDlJdlKid5a1hB82x
         47OT8KnTGfNbir4zGzWSW1MGeUHzmWOOoEylA6j5rA/hZCv6jAz/c6o4O2/Wke54g1UX
         HTlBCpwcEyFabPoRjt9VFCh3LJqh7H7mXIiA3SZi87sxXqcIMaQthvsFio82Cwr7ZJDL
         CeSSff2gfpCSc/AcHw+r48Efakj5fozWylAXblpOEA+JcRWQg0rNkjOCsJPYk5gum3cZ
         bpVZfYDULuADOjYPE4GIs5znvUj+Cb0u7rB0HNUWf2lqrHutVlDz4M2qC2krzbX9VPJR
         aYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=W729Bn+LTs0u+6L623l0j5I121AVJyo9t5OEH45VpECwnuGYwV3CzggcFEDE/KWRDC
         DYTCJiy+ttESfQnx4WkGWYgUrINZ7ixuAZ8VVrWt8oLaWwOuHt85rxLqe0fIy0tytWPs
         ITDf2kvw04KyaEyRWru2oAyljHurxmul1iz5WB7CfduKk/z+76CnSzrG9YOBfWVPt/zP
         qHOaYyOgUtcQ7zhLAkAJkA4mS6wb2ePeclgaDyZCaqGhI41IH2gfrYdQvamk82BPQlRg
         YWN6Ucx0HBEz45wgEG6vpw7/H5Mjt+zAlxnnkP5gPr58LVHLmQAdt8JyrI4JB5qjoFNu
         K64w==
X-Forwarded-Encrypted: i=1; AL+hErHbBiVu7f5c71M5tGAA/wp7hR6KfRxR8bUcBVt4AzmnrAiSC9HdoXIEAAhHIKIluhnB8wlEZU/1zDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8epM+ZZQvF4lwWkandlkCEvCBBqBon12KlMxKnTKEWCOq+0py
	gupDBVigPNGlM6bteVsYygJFqEQcgneV4pdjEWVjNWufkY7z6jM8wnrA
X-Gm-Gg: AZFdTZfKpIVluGA4l7N72nYB43G9E06F4gtY129nFqP3dVGQ5+OXfnvQBoVMtdzRG1u
	iBJb2YThOZFMhS7uOsPTtsUhmSW7LOPHrIlUwgGUhzKk6su4mrYjL87WQKPs3FnTWdRhD6BeGRd
	biTdil++AUMfVwx7XdSgpIbrlMl0721p2v8EhDVWe69AMlx5fIvUNJjXzD0tEK4fDtoiop5YKH0
	u5aQL/vHjnxmMlwjdj2nDCzDxyT1UOgjHxqZzSHLaqxAKl6HaEzq7a4GPuR212AVGl1tdNFJRB2
	4iLLyg/SnnpptulmeYcvqalilLwQ95ibre0m48EIpBmSShshRUun7ypIsB8K6mtFWTNjK2CzfVB
	1y4/un+w6LuWs14tBlYZ6ERwShRrESkWv/VprPa+J5yPIRtzFU3TO5eZzpzgeptj+yYyDs+dw4b
	XmS6BEgAqBp+L/HqqdXwd/L9NygLBFpKQcOBJ/H1bAcKh6hnuDe9oUFev0O4ONwe9dfmmbIYPyS
	53qHI2KrHsrJfazFFK1X69y+DcYFEJD699LJu9gd+cKKkIKBXeH6Ch1G6D8KYOPRJtt2iCz2Aiw
	8+OFcdysbucXIAd47ghxPWswGU4AJOgkm4VpLr1eLeeEPeDwlVv63Cg6
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
