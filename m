Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014061;
	b=Bp7caOdYwQ1E5ON3ZufW6+FW+i5gnZ3kjLqJJHs60CL70986291NQ8pRCVleoE6E0OL5
	 6k/blQ05BBRXJdZadzCDA8QVKgPPvoRLOBCUNCFtVPcX2isPCeJiU67wzsuRxyVvHyq6K
	 4JD8aqWLCIQVtUSOw1qTh8ilhbbT6AXvz1dObz2hoyNXW50mOyVxPabLtpO9iio5m3Xgc
	 SC3etPDNb840pY+QWTf3m/eNtDd9Cokh8s2+seSat52xt2RuzzRpbsLz1Hwrii6zDNWdn
	 mDekbew5uzOOju3Luhnp5DpijIXXzhmDlgcophWRx8wndBtMFdoAP1989cpsvGyXcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
	b=Dmeqt0U0u3LuHjdi2SbmbyTQoGjjIRv4897POV4h2GeaxdK/pmVG8jOSvB+CKy8LvpMg
	 b38w313EYKg/Pp9TPIOt1m7SBaJQXNryiiGDpBV0ZvYIrF7VzyXUbcPdkCoJLVn0o2a8E
	 I5uXohN2p2M9Mxxftvb8udLNEGWLWzHVmsUTFywxIF1M+/MIye3mFl7av76Hcco+o0jId
	 gyBGXflznLHxA2Ty0mgWA7l+xGrZe/2/GQ1WehtLFQpXrfdkzWXJzkpqdSm5CSu5/7SKv
	 TDxkuYldUO1GKeqToyckwPCRdrsIn7BThnHTyMM89kAuGlPI8HBaDYLbA5Zev0Jtjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DBA606A695
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DBA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b360828905so10984027b3.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014059; x=1797618859; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=uAiRM9dYdmRb8i8sJWqNfvonwncfGMu6S4WfZROBiEEnwpgy5RlDMmjT5GsrS8F6TW
         3wHsnxDkb1Y8pCQwvuDnxaW1B34RUjS0icmBqc6q06y0jhqUvE/DHzZN7OJJ29bn3Ryq
         f+wF15xjIq1g0Lg2pUjmPqbJddLC8rD0i2Hn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014059; x=1797618859;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=D0ze5uupg136p4uUepUi0GQZ6v7d3ImDSB4/wPBJd4ZK/foW7+V0ig9uAD8Nyvwj7f
         5i9O7RdTm7ierTjF8RhqzNnJU+JryWhwMFQUFcrx3bVlTy77OPHLd+CUeg29xuh275zy
         V2zaL0no63CLRxtSKxauNN8TK4PEiaLoS+a90NOr8sjrVod3F5kNbfNykSKlpjrYTeol
         yZKYkRQRSg3RgZ+lVHYymoFltPIqJjebwXcX4Dzx1A8QCaS1HQbAtDi5/snBPP/PaUaf
         WS52WQXeOmRGHHdR4HZmN+0jJmPfF5/GUkdBNAIrcuC8G+Lt0aCP94KqYjIWCZfreJYn
         PO1Q==
X-Forwarded-Encrypted: i=1; AL+hErFIhjbWIo7TJRxDo37ZO4Xc4OiXPZBozgGYhiZumI3WqIGEkECMYowJMhF+LKEQekAaUtd1ucF9aB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFqg0XLYlZAkwVMWOUPUATssDtkigjWBquJLzqAWijs/BD6GXd
	d2QsTsxcxCjUQGJhuerAQn9l1nyysyJc+hmFC9wRdb11sRYBn22qdXhbcghQBLM3rCk=
X-Gm-Gg: AZFdTZeqOgbDscwCEawhDZm2AVnbCc+IB+a4c0P5AcGce26+14vW98/YU4JkNQGD2x+
	wahLot39IQOj4KXiqYYpGOltIATXJ7pOIf0g60Vzkhm7cbo5Cr53hgv3bbAgpH7ftuSHt/uqVlV
	Y2i7e3i6EzRuRgzSK920MK+F1JJkGly2Id99EL6pS3r66JWcI2/8dAXnFvmumP44KRUpLskLhCm
	AHD4Wqo/GC8dBO0LfVhMy0WFxs6NvRiS6JOKGeYUbTishlzhbqEvQyEjuCjRUQLI+xn4RNKHZz4
	0jT5sM0wTWSkUQPlAkLo6b1ND/m42DIz20D+KkcVo8+REykK296EfaZcaBTDbj+zq7cefSJ0w8h
	rsi17Y6fD01IdxwuMBTzeliZmQScgvQhVEe3UicsEgRbdUR7SWycFfCKBb7M/2wAIKVfEMTycKd
	xph8B+QHV1+OGXljaJyVP8Z1+nCuOAsWWMqw/u5A29TS1fYA+WiLbUkL2q4RF6OdsQb5iI8WZCp
	CpBgulxZYPGAhDEVh8KDHjVyhljp3BJl7oMIgHvpyPJB+nLaCtx2xovIFfB2L2mHLp79csjhOv9
	fJSExaZtpoZK9bHGeYicDyKlxH/bi+uJ8PTyOinz7G96/aNMWiIRfggWTgeRKUHEHcpvm5ZWjn8
	xkNE1VxZfUTYdQXvjUOQlllBSCtz/7gevXTuCjSgS1c30frqeED3/s3Mrysjc7z8mrNsjsN1jeb
	z2D+tATuQXeFZ+qg6ByGIUHew8QEHyGCiO+NiWFCLxtc2jzb/76r3Te4dl8AbiA/atu/ynixi3I
	YSSBqUQybZ455Y/3gQ=
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr15737117b3.12.1797014059457;
        Fri, 11 Dec 2026 10:34:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm13872807b3.40.2026.12.11.10.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:17 -0500
Message-ID: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

The current description doesn't say what CON_PRINTBUFFER does. The flag
makes a console replay the existing printk backlog when it is
registered, and register_console() clears it on the preferred console if
a boot console was already registered, which is why p can be absent.
Describe the behaviour instead.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 1afa607a2152..fed07ca3263c 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1686,7 +1686,7 @@ The columns are:
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
 |                    | * N = it is an nbcon console                          |
-|                    | * p = it is used for printk buffer                    |
+|                    | * p = it replays printk backlog on registration       |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
 +--------------------+-------------------------------------------------------+
-- 
2.56.1

