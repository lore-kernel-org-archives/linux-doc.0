Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=tgJi9tjlZmDy6rfQfVyJ7TEqFgtcwheV2bfPEDK+cBaz7Ytvn3ltS2L4z5T6K3AdkS9h
	 hO1IBq3BWRshYheS2ClcjASHTz1/ivfJRoB7eNLaPs6pZWUgAnHZVGfEGXiAJ4GwCax95
	 7yRqVXvaFWscLw/DqChQQyPvIhzzmeY9SD2j7CaaRgdz74As5ZNVDXr3yoz4fF869pf6s
	 P9R5MlaFFQRwmJjz7EUiGWgTwrLl6W+gUCiUwOxjzOJG3opoPeyWyd1h/6NiwwddRPWnW
	 t0w4ItKvwKsYjgizpSWWJuA7w8abtwTwXniaeQvKoK61LpoVNTOcXwe9Qc5i+jNKJ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=pRkbBhPaN+xu1ygHzAs6XRoSw4x8j8x0eflaJhcoWN9sZJAC8rVCGJceTtHq2RqW6cO2
	 jCocl6u8RdO1RYVRdI5KiA9cgTVI5HxBJAjUltnwqIQPx51YUp1KuVXSXfx/pvLWvPhaT
	 535/WIQoONt6XAnhxutI6Iw2jblFwGgacbenc4ij5mhYM0M80HOSPOewHqgbPAOZtxeaP
	 77DfB4rU3xbRSqT+YfjP4Hi9a8sWjuK+CwmY625gcHF1f1iRQqgnRFA8RdDW7DIiGf3oY
	 PMwvJk5o/lUjx3kxTuBbtzvxJzVzwdo+46/CW9TF+xJAscPEtg0RBVWeFVmjIL9r+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E285606A329
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E285606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9912c47367cso214603241.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=kRJr3eZjlZYm1NJ1C/k+1tZbnPkO0llsxVuHV70kIPgKjZkWxrB3q8ll3CRw9IQfie
         ZGBzGJxgpi+A2VooVYedglhzcpLVUK6/hDoHDghgXWFvCdKJ9fjVOW7h5099nXwaOxC1
         GAQPq28v1tQIrq9p6ubo/q+I804M2OAvzGMHAR4eiN7q62Qf4+i+1YfY9NCOCHXh38Fl
         rLCyDVKAvSqYCZCnBdM4av09LVf2RiL16YPhjgGKMlZG2kivuQ9SIRjo8MG4jILUD+qg
         lcDssVoib07KvxRrsR7dd5CKBkQEAtCqLpiDiz2zPM1RHHWItCcHx3hh7SlGwNSsrBdn
         XGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=f2B3+0fr1KTWk3kxZSM51SBfCn+ebZjBNez8VP6GXif02ViVtHZdl6Nb6bCjG13+0T
         2S4qsy03c4StrgU9r6n+mEt6nZkGUak+3ooqmXaaQZyFHlmtUHMSgeLXIrKgr+WUtDJZ
         rDo2tGe8FwVXNpxQhjfqcKlKr/LR9y7zMRLq8I0StP48rkMByfehZ0yDMof7kTzLvnh5
         5phJ0F79lP8kGjXLLh4y/b6C80+uHm1+8AXbmbtnE1jR/lMCF/Q0+IgzNZNVS4zQlwTg
         GEHCbGvgXcGYFJu+LyE7+HmMg5/34zd6eqr9+OrnM45X2kTV6TcqERfEzR7B642/t02t
         TnAg==
X-Forwarded-Encrypted: i=1; AL+hErErBrQkHKB/wNiBbdcbt7ODAGIPdNQPCBwTs7dUUehY9YW5kKkTovbFbrUEAqqO+/KJk9MK3cQNGX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvyf2+O+caPdZG0/oL4gyF2L041r4g9/1xiKgKb60WAt3h7gLe
	LAl1OWXguO6D2hmVnGrUignUJ8CJGjBsece62QcK7fTSsN7JxZSOxyYY
X-Gm-Gg: AZFdTZd8tfoMazzAjwMXmvj+eMUjryQe+Un5Bj5xMxLyGUGSYK4eWP+qczsYeO/ZNNq
	1DvB/ysrHitpKQkjTXTKRvjBXaLOTYLuaKeU6NEFlV1xInQfEBLGXWypvFpZxM9y/ICWSgbSgl7
	xgUcFHWFAfFm6QQzdYIE72wX1NFaeYPHbfh5IIEVmUc5b4OQqWPxnFukhhUWwjagEWCDaMJtYsi
	gIhnNPDD6ZTDWKQ5sPp+6VT8F5Ni6mnQo7k4n0j9ryxKS8tN1xhtRqELvXUKk+imrh1DEFNLX47
	uR9iP7ZRoZjwwiXMVW8WgfaCXlmKtcTsiwXxRzC216HT7d0NsP5tCXWMYlo7sROIO6Sojy+XLpU
	ORVHL29Ma5ugdORs+/SaTjdrY3L69WHdj2x+FJ9DZJyGmLXeCygzuoNM53LM+JOXkCyUyCI2yR7
	CF6I2s050i7lVl+K3SuHOjhPUE9zrCmq/ItZIsRMRIc5Q2u8KzLoL45f8IVmJDj9G4aEQhj7fTS
	TBOmZHTfPEOIAJpnG7wL/gCf49jMnqal2XeqG/qI0erYLJ5jLorWxcNLQYKoIypZ1qgPKg4HQII
	0TmM8X4mhhn0kMhecJzI5DF2IOZnkZBP+O0SQAObVWassnKcKayylqDkv6CiogRtrabfR7bRIIr
	bliYxEqi2awFVvv2p90J1V2zv0u8b0Ifvpw==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
