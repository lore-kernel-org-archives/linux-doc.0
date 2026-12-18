Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595277;
	b=vmolnklgyPGQCV92KHqV+Iwh2vXA89Pc6PtJJ0k7f037njDRlLKzB4MctBzkYpJT8k3b
	 OzZlNwVxlxUTrUO8Uh0Et93PPlrs+g3Lwo9Fp9X3mzZE+2PvGsyIfifcVkAdZVK0TXy7z
	 8DiDc2WW8m+euxU576Ev0KhshvSK1rHm5rq7XD+8/GwM9W+i+L8Zyl0yBwDSDcqbGr1xV
	 LjdE6MOEgUWRws+V9+Oj1Ol0RO6zk3CYu6tk4N+2jXkDRbl4orPaAz+Dl8NF2Yn326syI
	 uANFYcS4ST3vx3FXWToyvvmxHsy7NRxOUvmq9Z2aXvyyq92RrH8k7FWUFqgD+VA2toA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
	b=xjqd/tMnNOb9v3B6KhzM745VdHvzoNr4EeKBrRaMayf45lzrFoa9siJmH7GfXrxnxd4J
	 btPUIy7xEre3mGGU4ZSB53JUcXx8bN7yujpJu57kAS7FYy64I8doi/8iLt6O/c9Z7vBoS
	 PKgsA6rDpj1vva04TacbokE9NNB8PAMlKi1vBIxGVhKgCjKLlZug79PSV7SdaHkqAOgQk
	 IN9fPokZoUsFzQ05CtyQcSQUfKpTg2A8J3/axQ+YvZ1g8JKlndjb2UmOwbSWMXgAsqgVo
	 2j4sbSwQ196yKFhS9ZXW7Az0njm08hmAa2Yl+DRsNp89tlr400r5ayNAJjKceEpFz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D854606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D854606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1618841c88.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595276; x=1798200076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=ppd8Aeb1PBwQrqSLqm1f8bPlft3bQqutUH5zusJOSDMgjxPl8/YAOzg4J6Ob2Ci0+i
         ueWFON3VMAqrjxyHvS1SHOKJygXVLiYpucPTtAuA2SyEAym2uBgirU4KvlTdCmtXsw9i
         uvqmT3keOLkk1BeY+CbmpxckwUmI9mFxiW3NhMkuE4mborK+pPhQc36SLayOzQ6MmidX
         VPtgNHqOMOlgv3xgIkUkJsIJuhVv9nGZnCUX+AnENvawQgP4tL7Ym78QS7d1xe2lqsWj
         HK+NsFlEjND4YJQYSx4AyHkA7uZH9+yEzXzrhcuRXQtmOuaRjbQ8YMdDQK57xziUtLn1
         QdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595276; x=1798200076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=uLJvWd6lasH7Ah7zsep9+64ZadpZJ86dY7muqAr8FvEdOI0XLuFLiKgjmSJtujOpeS
         U9PWSu+I+KeNrgxnGTSabgjzWXqoOBE+51162lWdWN5wihEtz/0yVILUwD6LgKnYPrnm
         wYnpNJxHd7Kpmu/K9P3Ldna3JMkoYP6hSNQG8fgmIlYhP2kP4S5+C8Pd46vPDrUkJWBW
         phnRgfrN6GHKzyuJ7bxBY4wa7JWzKYvhrOux8QwY6oKfuPOdcmfoaVWzCzl9DI4duiZY
         Qltve9+KPpDVqzlsiIjAOT/o3kFWR/8Kx1pS1uehUiNdFw03BPzYcZlXidJ3j7Ik3Rg+
         6PKA==
X-Forwarded-Encrypted: i=1; AL+hErGwDOEDh2/A6OUxOTZvuuUpNVoidVhwzNgSCmMuAaZaNQXjp0cWuWWOkLNVbiGFCsg7mM0FBh8b8I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdDXSq+M2GDwrCJJ+m7CtwISVeFcaGYUQRdkuVHQhU61ob60+E
	Rvdyr3t6DUa2PB+il7T4uapbnVC2Xfaw8XHbmbr7bX91UCp4zr1DBuEAfPALKn/3H9ls
X-Gm-Gg: AZFdTZfR+IMhyL7Qi3b6SWNwBS/zAUcvcO5VaY6Olx5ZR9Fn3YvGYolh5ba/3wfHBWt
	27c7WSQx+ZS3luxxznj5WDPjHtfNX+J54tPHYQyZed7eRt1KtU/jD50vTGhtSbklBp2gaMBvfok
	aqu2QvCCSjtkc781jP5zlPav1W1wy7UlH795xcqxxwoPaUXCMTckQ6fjbMBJeKllGT33gEXQ5aV
	DjNN9HcuHfS6rkRD2y0UJe6eyIRxPuoyooZgZha3s9jXU/4llXuwvl4tdpJvmDqxdE9A/0c3f3y
	AvPB+1raB/uK7Bd4NykNOKnucVavCwBvNIWmLMPPPWuaHo5BrHzmMzYUmpbJNEhjvYvXiaZbZpK
	KJlChbTRsOyt46//Sp+Hof74iTOKam28FcXF+aRtCuMYw5AHVfvckyDMtPY6HW6TkJO29Tejdip
	aj1YPLVBO4Op1g3LlREXZB/fVgB9/YxnYnANiWVegTNDfhrMYwcE/iUbk4iXqeSX8p+h1sxQwXX
	ddWQHs77i+ukksq62yl552WLZUVQUddr9R2/vJink9HB9Euy9Ybz11Ream11l5d8x4/Tzno9WeU
	WqTbNOkAZewxxKwqrjSgo0Eq1u4TQKWLO5ZfpnRkhcPgpq3cHCHQiuJaHJhS6PhLpGFhTlJVhqB
	mK9hSqlvKm3tz6ppQnSRmDh13O3LCIRiU6MR+KcB2EBqp6yC3TAMSc1ocJ7d84uze3GjrEkkRLZ
	9P+1Er4OLFfdGS4DTDmpTPXTUHTlHd0wRxDWVvvSVaTTcr+1vg54eB+QsAMQiVKKZp/SaXaCzzm
	h6xGg==
X-Received: by 2002:a05:693c:2d8f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a725a1433mr6997306eec.9.1797595276177;
        Fri, 18 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.01.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:15 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 6/6] MAINTAINERS: add an entry for the Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:47 +0530
Message-ID: <20261218115947.11385-7-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Add the KAP maintainers and the files they look after.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8..0946d151e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14118,6 +14118,16 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-keene*
 
+KERNEL ASSURANCE PLANE (KAP)
+M:	Ketan Bhardwaj <ketan@armoriq.io>
+M:	HARIHARA SUDHAN. R <harisudhan@armoriq.io>
+L:	linux-security-module@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/securityfs-kap
+F:	Documentation/security/kap.rst
+F:	include/linux/kap.h
+F:	security/kap/
+
 KERNEL AUTOMOUNTER
 M:	Ian Kent <raven@themaw.net>
 L:	autofs@vger.kernel.org
-- 
2.43.0

