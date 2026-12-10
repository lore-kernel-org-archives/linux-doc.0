Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928533;
	b=3UvuZk6PA5VyD43e2bXU6hCd8tCBn/M91YQGUkNCURY8Ru4y0R46mmGov4J7DFQKLlyn
	 3WrkIMLy3Ek5Mdf7EIb29zIVU2Z7O/eUKLzti3SPHow26bg/NOWazkDhXkXT2QbRd2jnW
	 iyE4lfk0ndIh4fqY31/SLo/2pd15ARmtODmnPfvYR/e5WSTjCI/2Tbm81FmZLet3vlHYq
	 qsri8pcZhgsv/ePIWMtQuSdvpzXqVfuBuQWixmuclHHJp78iguke4EslTOTfhKvA/2srk
	 /3CEweDT2vWoM2xaDVU5HR5UW6wNXx0dyjuqKd/K8IH+W2/h44x1Iw320+TA9PAKptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
	b=KJom+/MKiOArvjAmPtMytkizEuRkcJHBx+5KJaJhpUGWS47wrTJQgXDECd7b6+MrmbqW
	 A/uj2HLjzoeqxvabU4sC0su07x+azSidFp4PIAI2tx/DciNKG7ZoeVQ7+/K343WZ5amB+
	 4EEbz3I+tTXu7FvR4nozRsEfglv6hAVd0mqFDzBzH6KMVcROCLO8GtYi4xP7o9+SIBIQ9
	 zCtl2IaE0mjh0xKdNEX6K0j5JyX5N4aIZvcyiGBEOGIk96fCGEGPwZJDozYpV5rBvcNfB
	 mOsY2h8QFRtwFg196/ZB/E1/Ta0b6a5TMLd69/rQ7ex9YrSCGLOKLTVyfso8lN6Qpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85B606A6A7
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E85B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so47698a91.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928532; x=1797533332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=fcZLptnhgf8Pp56g1+arFI4IQ5zS5NgiY0s0JSvaT4OuP3xZRctJn5GEC7pfnTYbgQ
         +U8RTvSOoNG70TgVWmo7WrngFTbUXlrHJMmaNnubQZL9ovI4FW2bIRV0Sy+B3HQ9EL53
         ucI1r5805yrfpaVeYYuWAEDMfqtsNpo97VsNbATKEc2Kl9kjkO72igYFGJM/LjROAlLs
         sqwh0mOpEmg7MRdmuEpQxTr9THWGY47ERAlB/bOA4mgMRFdTc1IWkcnK6bZIQG36roOu
         gCgmVUdms9NpVoxie34gjtbQT9kKAI5cKDNofAMmCV8eX5ooWBXCBDDz2x8HwO5EBo20
         xTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928532; x=1797533332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=M/LUVYtuyY/9yjgswdWco8PtBDqrN276T0ogT5pK+h3db3X4z+lA+KVVplxUpap+4j
         TxjFhxedD7m7Kz96CsOMw/+rnMQszUpuE5LGSeATbqkfuov0nX/MjQ07PAvQ4bvgIF+e
         gR3hqDq1bxR5gdRpGQIDi7geinq6T82wfwWTMV0+yUmM4JB1PXSjQV8LNpczYyL6Jkz+
         TUD2KzTvJZAti9lGq5IB16CKi/9rMZ4jm0V0KNydzsqbEIs/DRjq+sWdhH49QsZL6R2b
         OAfi45qm2D4Cn4usWW96n4kcBx1GfRLKx7aPZcqYxC6qSA3hubwJ9yDeur+ed9h5gnk2
         SELw==
X-Forwarded-Encrypted: i=1; AL+hErFZ8H3WvBdoNX4PPQ0Iecu2r4MEMyGdJko+XenETv/RZ83dtCOimBn4/mZDEjdUrdK4yuFIgZgKtdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4vfDmI1ztZXTlqXpPDeX5bQfB6TdMh3rTi9PB4CNJRyjhXAT+
	bYJhH6IRYDg/WbCqcJ/3BvYVkhLpOR38E/k5WlGm5mOZa0Mbxc0N+dTQ7wtm36iHRMMnYlSpK0g
	mnDdVfBzN+H7xr1ctC2tbXVmZLBwbHIg+bh66w9F3qJjj+0lc1Ppq
X-Gm-Gg: AZFdTZcy5fG4yDK1a2XNZcJkWx2vOJrqMsO9mWM9fouy9+vxwQxYZzq7wo/f7E0nnb0
	RB8FtoianNRN76ytPT/Jy5e3CQBiUoon/0Lzx2G8Za2F8GCuoMUSl2TE35SeL4d4BD8Do3L+Z9O
	F8yBLW4ExmB2APSDUUfekk6ToJLCNLa0P8ewxY7H/MteckSs6uhPC3NsMXrnoZCc+lYxqeo9D5o
	K0Fk6Ad3Alf6sb884njUsFugViWJzxbULGOR/f5274ylz/3hqEPgvs0Ea12YI1NRHfLnKfxn8GT
	dPhEBfEohFF+LGcAHYX2nudADOed5207nDOR1cV795lv3EN+K8yDIm89SO0yYPR4t3IqPzapP97
	mUampZLEQYFTr7XkDiIU=
X-Received: by 2002:a17:90b:2d07:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8ba6acd53mr523a91.28.1796928532367;
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8ba18383asm12975a91.1.2026.12.10.10.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id AB88A400B7;
	Thu, 10 Dec 2026 11:48:51 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id A8F81DCE176; Thu, 10 Dec 2026 11:48:51 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v5 5/8] selftests: net: py: add a timeout argument to bkg()
Date: Thu, 10 Dec 2026 11:46:54 -0700
Message-ID: <20261210184843.1791918-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

Let callers override the 20-second context-exit timeout for
long-running commands.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 6863535c24f9..180d26f598c9 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -224,11 +224,12 @@ class bkg(cmd):
     """
     def __init__(self, comm, shell=None, fail=None, expect_fail=None,
                  ns=None, host=None, exit_wait=False, ksft_ready=None,
-                 ksft_wait=None):
+                 ksft_wait=None, timeout=20):
         super().__init__(comm, background=True,
                          shell=shell, fail=fail, expect_fail=expect_fail,
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
+        self.timeout = timeout
         self.terminate = not exit_wait and not ksft_wait
         self._exit_wait = exit_wait
         self.check_fail = fail
@@ -244,11 +245,12 @@ class bkg(cmd):
     def __exit__(self, ex_type, ex_value, ex_tb):
         # If the command already exited, process() still reports its failure.
         if ex_type is not None and self.proc.poll() is None:
-            self._reap(kill=False, timeout=20)
+            self._reap(kill=False, timeout=self.timeout)
             return
         try:
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except subprocess.TimeoutExpired:
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

