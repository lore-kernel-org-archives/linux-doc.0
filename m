Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890455;
	b=gLnt7wQFAesNVaUbgNRmEoZDkL+jVZtcW3ZfYgq+rcrGCrO6llRx/+EBqr5zxkDNHb2A
	 ohcW/EYF6De5WvelhHcKdoeK2+7IGdwXFvvrKAcD8EC++h0dW4mwl4Ic4b+wIUtSvy8Ju
	 ysl+buiB5WLsxx5iWqZAYv1Ydvd9IaG+K5h1lL3ikjZVEK3T0jFabsYs6sTK6/2AD233u
	 s1GVZZ/8Hzpq95J4cWF2X3zpUyYq9xhtOe8q1XVTFngLS43eQFgkwkbROxTd2oz/ywi/y
	 04TYy7l0Ab3GWOQuQ4kpNOxOJRRg8LYNTBFm8cENYu+oOwjsu4PCMvi7wqQrGpBYL8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
	b=VsPG8ga4tR8ZvuSlFVJK/Y6akLfstbop1XUVKYphPIUpeiRQCj1kP1MuahWIw/pji+xU
	 Zgvrd+soY5yOEWkW1gUqMkk3zurYJtTHuE9CAa3FWqRXss+8n2TtiH5yseh6s4JOGVYZP
	 q40zKI9DX/zVTDaCuT01hqeEm838X8cya5vJldGL+33ZWVspzi+vxDK+XdRNMa+QC45/6
	 v8nBMgff5Xt0tOypm55gHcKwITqsFqhotu1/LRh2Opanfy9Ibam5ihjqj8MgazD1k5CmT
	 9ehASMGkM/1kb3ocQS7Z8zbZ5hnaghIUhb9JQJk+hYv8S8uHFq7JqhzxT43LNYpZHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="ozOfjG/o";
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B67606A32D
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozOfjG/o
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67c0bd676eeso6298921d50.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890454; x=1796495254; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=ozOfjG/oVHageniF79fHiekzDSL48Xo3vJKpTz5f4C62l0o3ucr9qXiKZnBV9th7z4
         2kye/y+2JfA3/Ab74y0itqD+6sG/eqDn8tcf+d/6/LopIwaVXMkJQ1cw4BV8sT6b3vOu
         UF6zcmwv8q+qL//50+kkJccT5ns9mdReIiSkY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890454; x=1796495254;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=FlZK/t+L8Pu8k+cN1lvCT1+02W+zY8neMWJOsaDXKcfqN8VjhDg5ChqRtKU55Cu7WP
         JA/c1BEahinaL2Zpso5cMZjwrdkOO0F+VOF/ODMcUNLBwpK6WZH0dHXpz0rw+FuKBW/w
         NMWkfJKgE5x9kCL5ivk2E/PDHGXYLkdTGu/FLFasRQcgaoKaK3brrV5OSHzJcbS34Mfa
         wAoQ8Fkig8pbb85HoO5yve7EsBclLrTiuCI540GeUZuEIHBAJyQ10e4cbRi3HSm+WqFq
         uEAM/wZ8VKRbVEu5hS77IZ24tT/usYh13u4VT4hCYvWXW/vBxQ7ukX7DvhH+tqtWMQY2
         lJOA==
X-Forwarded-Encrypted: i=1; AL+hErGXzwV+7FvS3OGk8mTOM/hV/jr7B0c7fQ/vnO/2bHXvtU1/mCVfMo8+X47Vo6mpLyAjhYbjE9i86Ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fCgi5jS7WcjfqI1to+1XR5XOjLWyOfGcDspV04L5v0cpdY2hV
	tprtkyfyz/UdZfmFWgfq9Yz4Z0GJVTnKu/iJbe2MLClIV1bJRpZW4+XXtrvQCzsMEsQ=
X-Gm-Gg: AZFdTZd5zBbzf3tnYSndy6pZzD5utTshuw8n6zLqSL56FZAwyL5N7fgqj07pF3B3ES2
	gUlD2z1dYflVTcPN+9oQbKjHBrDztHHPoIkt5ku5LttXCYyx5LhqeNS/eU23KQmmWR/kGSQp1BD
	M+RtenCJOVAPvtG3C7/ySlncEDHQJtK1w+XzEDuSdA2V9hUK8aOtdgId3qH8wLx1qfP14WDY3PP
	u21A83VnU9C0SLFruOs9LWmMEX65/bctNtxZhl4MzHVO3i3GgdJlDwh3Reo4fAL65HwAD9GsB+o
	dYPsLlQMPKfZSLnuYZtolEOT47ja9u27kNj6376/LcEZk6vcomdy9qH3qxfHJjlFCAeJ7GIcqQM
	fQ9UMeJHcN6SxLQR+SYW7KXj9ss+QGHjVxLO+21ntugwHLc6TUcogJF1RXe7GwdGr4vYND1PkY5
	T3xIJiNZPf5VRxge0lYt/hmHb318SeL9fXYiC8FY7s6HYTPueJMuqZ2PlkCRwcky/wZpMURhQ0j
	v9VbapX4Qp87lUa0U4Ow+XQ28XZdkdb/5bsFThpUSPvRtgCEXGHIg9IcaowDj1APjZt3MCQh8Zu
	8XU3oxOMuyZgXRWWlrt7Uy0h6Qz4N/tNCoX1lXeXvg5nAMtx2MS0vKz/dfRp2TIqdonlgk+vqtu
	GsQPUV7rWILin1DSBbmFvK4rIwED5rQ8ICnpnuTNhLKqalMRnTXIcBKt/ZxDuoZ3/airIB08Z5t
	223tNSOfRh0YSzqjAfSlEFlA1MONCfWL4HY6kZnba+CdZQ/e0jZwYIOvsep1ODND2vNW++QCv1K
	Ix526j4CGBBSWXDRl0Zk+Q=
X-Received: by 2002:a05:690e:d4a:b0:677:bf19:f062 with SMTP id 956f58d0204a3-67df4455068mr11255646d50.71.1795890453916;
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm13153091d50.0.2026.11.28.10.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:32 -0800
Message-ID: <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved after
 kexec
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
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

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..233c126f6352 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1814,6 +1814,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

