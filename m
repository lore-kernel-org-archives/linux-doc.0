Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262852;
	b=hlQ9UdAyu2Kn/R2e7dy9VIuWKSLTZX06CZaga8vW1autUbn1hJJ+FoIZg0Bq1rDstIZO
	 BKr0p0fY6hdOVKEzhSq8yjMXOR7dbbN9qa+SfDcLVqGJKoY2FpVRuHLAv8vQAadw6sN5d
	 i6uu/h6x0HWQkl3Ir8tEpeXqrH25mtYtL2qJAxcMjF3hA5tgCvjnK6z2UmSO0loaTTZc/
	 O/iMzzVrzreu/B7F8FnaWAI78t5HyGieU8crGAR0rrRzCAzG9axOA7+8EZB8ay5F7kXMT
	 BO0OOl+NkOqwphmbLicinJ/UnVEed+9Qm/aI9UUtttFHv1RPJAPXR6yegcS89iddOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
	b=c2SzelfpJrQVDGBhPgnkWyWxaJjsP0PXwTF1uis2//KJHY834DbKfuPBaLKVVlrMueF8
	 7PMOR7qBMv9c421DOAhN+fefAJoWZvS/qXTfIgMSDScDbl7a4OnEIOg/4aRIw1/mNZcZb
	 GR7z1YbCXtpxnwP52holl/A2SyZz+x1bLWGlTqpg1PNu2K+Ausy0Q95tB/LwdwHH52hAm
	 PYLj3GdkdYTfUFmsUrecOieuMlWkH17YLpPzr//yOEunUWrI4zOhp6QvRgUwazSKQGqdV
	 13w4/tXDe0B9gUaCQTN26d0ac12SY6ajA0goLF/OJxBOJis+g58H8faeUe1dmzRCv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=FG6kOyDu;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96B3606A331
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=FG6kOyDu
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05bc71e01so20320385ad.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797262851; x=1797867651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
        b=FG6kOyDuyvIZs7ZXl5TL66HL0snVwyodlW5ulW6qhqalWWtkoeOWtUQE9eth1+ihFn
         GAmMPCHqnExqg/jaL9cDya0pNtWj49yTMTTpkF5aW3ieX/647NqCa9MbTznt9ZDz1S9A
         YIyXxL0Hn6kiS8D171VQ0TmPTI2u1zS/aWP3t4+8OlBPPbv6K3WolN/FgAZ2Koe6RgqQ
         vUo8xMmx5jboK3UwppqrJcsf4+M4EQsG4Hc5uMYQ7TU6WpLDXgpT57Sn7QzH90Je7JyJ
         Azvj76Q6yDPy8Abhq2l5Epp8VXD1blzvKXJL1L+SEt2K0r02u6mMVxfAEaVips/TJsFQ
         wQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262851; x=1797867651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
        b=lXq8kFQFIE2sU5vacNgeK12OjzoYts0WQ6fLU3uJVlNZaGi5g8IUmkUWHkNMtAHENl
         9yMwF0A6wHWdwidN/TmrYgrnB6UI4LrsUSe5rnfKXKisGC8q/e2xKK9l3x9by1UY7N1X
         0c5C6e1Z4Lyjil/B6O234nnfMK+5DUbTta6EXn4C1fn9c2CcJF61QsOlkaryu/2jN39R
         3X5UzRcatwjfX5PHM1vqqyo43+F2xsMGjl2MzVPzHnCY0/Dm5H6MCJ/Ht4KuxN7AittX
         1SbtxUuYKKBhrdwtVfFAvk0XCP8zv2v4d8eY7XQUkSELPNAIagbR1HA69y0zxFBIrTF6
         gHig==
X-Forwarded-Encrypted: i=1; AL+hErEeNNmBmfbTjWNIug8iYgBioKkqoMrJP9uBFWPRVs9T/T2jT5iNOCHsZAGNv90SE9Ijs5umPR4PGQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYvmI4qsCMnzQc1hNf8RrX3hOyYxi7GHqhTpTsp3cwJTgU+ssG
	i1SEnrRJQOdxJcniv8xLVsrxuq8vSAm4kWAkNKeqBW43XKH9lECCAu53R6dK3vfxFMcN
X-Gm-Gg: AZFdTZfixn95BTAhi4gsN5QmU3JwkGvV9tkuHO5+O+lRdw3EJsYaEA5eEn4oOXrNI1a
	kfuP9g/NorPm6LPZgF92SGElg6Gl5Q5Yf4ZwaaxukHPV3YhB+mgSmD0y5U9lDKoR/j+X3mbPj6w
	2YM2uoUjSX5UO8vmmtM28qjvwaTjc3is9meTdD//m7cKjIgO9Ntk3JBGNI79mTn/3zyvdTzRVeD
	rggiabjqpkw+8gDeG2eBjgFn4CtllVe+Jj+suyZE8lzoY0vjkC2J551QwhVZs7xmGrKLsaUNCZc
	byWbXtwp5FtBFvWpm8RudG1KItNaD/V9/wmAY08Il1pDX2drwHX92mZ9E2n0dtA7QO1M0UWURGM
	Tpx9CFM+rQl9Irj+fBXJ1Ou8YrUib0O4zWDZjh1qJUEzS5qVwxFf8a+EPbkPZF2HAlprKI9WXWC
	9sbi1GDE1eL452mCZda48/DugCd3mlnGh4LvzL4QLbiwOkrqGsyIcOpLLg0pQXuuC9MfZABAxZJ
	jy2LWj6jsyYru8J2rWNBd8c2FvHzgD1r12Oeyzlofgqf2CwAH7mpOB7l4034UgYQKzToCfoVWXg
	rcH02cdP54ZXF/L/zY5KyAksQuWJzgtffA40//Ucfe3dkBp8jnPoZUpcArBdQ3YMuDp0NzQULZi
	aFwAPvn0dkGDyGLEi6Vix
X-Received: by 2002:a17:903:ac3:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f4a93fa8a0mr61072385ad.44.1797262851084;
        Mon, 14 Dec 2026 07:40:51 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm49280425ad.5.2026.12.14.07.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:50 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	rjethwani@purestorage.com,
	brauner@kernel.org,
	runyu.xiao@seu.edu.cn,
	leitao@debian.org,
	jiayuan.chen@shopee.com,
	zirajs7@gmail.com,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net-next v3 2/2] net: kcm: document transmit memory budget
Date: Mon, 14 Dec 2026 15:40:09 +0000
Message-ID: <83ffdfbca6430c6622045f78792339dd589e399b.1796951967.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796951967.git.zihanx@nebusec.ai>
References: <cover.1796951967.git.zihanx@nebusec.ai>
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

Document the per-message SO_SNDBUF budget used while KCM builds and
queues a message.

Describe the memory charged to the budget, EMSGSIZE behavior, and how the
captured limit interacts with a later SO_SNDBUF reduction.

Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 Documentation/networking/kcm.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/networking/kcm.rst b/Documentation/networking/kcm.rst
index 07778f29211c..208b7303ddb7 100644
--- a/Documentation/networking/kcm.rst
+++ b/Documentation/networking/kcm.rst
@@ -102,6 +102,21 @@ greater than this limit a corresponding error (EMSGSIZE) is posted on the TCP
 socket. The BPF program may also enforce a maximum messages size and report an
 error when it is exceeded.
 
+On transmit, each KCM message has a memory budget derived from the socket's
+SO_SNDBUF when construction starts. The budget accounts for payload bytes,
+skb metadata, and conservatively charged backing memory retained by page
+fragments. Consequently, the payload limit can be smaller than SO_SNDBUF;
+small SO_SNDBUF values can reject a small payload when the required backing
+allocation does not fit.
+Backing shared by separate messages may be charged to each message.
+
+Increasing SO_SNDBUF does not enlarge an already-started message. Lowering
+the live SO_SNDBUF can prevent further appends; an unfinished SOCK_DGRAM
+message can be discarded, while SOCK_SEQPACKET preserves its partial-message
+semantics. An impossible message budget can return EMSGSIZE. Temporary
+socket-wide write-space exhaustion follows the normal blocking or EAGAIN
+semantics, and SOCK_SEQPACKET can return a partial byte count after progress.
+
 A timeout may be set for assembling messages on a receive socket. The timeout
 value is taken from the receive timeout of the attached TCP socket (this is set
 by SO_RCVTIMEO). If the timer expires before assembly is complete an error
-- 
2.43.0

