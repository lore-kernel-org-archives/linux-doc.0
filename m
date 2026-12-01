Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107102;
	b=0ZRXGo9Qgev9jni+cnLIbplBv2te3Lz9e8X7x0jSVW1v0c84tQLlghJay/jsGTB3D8N8
	 4YlZnu796xJq3IbLOGDSiUaqKElPgfPAcPLyFV1uAULEGspxe054Hiu8LFIEL+g4LP4ZR
	 jkjG/NLx3dXK/Ks6E3BpcYmW9rIKMp1dOBlC6ilypFrAyEquBWeQeF3g26TuOxEZ5+pIH
	 U3pMjGIFrotTqdT+b1wuU8U9y2JxA7/dIMfX/Uf47vz0sTH9h8lkEJJwzPir+vrFOEcZw
	 LZoFhSWllxn65W4qlOiybRR9VHpKYXPXKyLZO4YHqM0E4qyk8gGgohGBxZJJeGjQNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
	b=BGrbpJ6+K3EKYJLcVO3DU+JrUnng09RrqKcQxYxUEyExnBlxOx3ULoVjdn+3oRDAiohZ
	 4Moe4VZCMj7TbKlLC2gIiT7keOjsrd265ZdG9ytqOUIdn2gvhwHTL3QpBsv0gZgdxJdE4
	 aMWw9tysOOYCL362rvg0I5QX/0k60/xlslgF6z5sMvMdaBDk6/+sgOiFYrmLcUy9H05qm
	 MoNruqinHWpG2bQ+gpkyDpULnAx6ewDiueQg3nM5gaHmMYeADuhrmq4Lcud7HuIUo78R3
	 p1STrhtMnOxjPSwGB7SQaCXFhWOIPK+7+kWXXULd61qzsDUE+XtaINN94WkMiLVnuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=iDsgC33J;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBB4606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 06:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=iDsgC33J
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so56437235ad.2
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796107102; x=1796711902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
        b=iDsgC33Jszsc150A5c9jgMaiAVgWyF9eQmRMQZjZaMrzyR1snfk4+3+BWncCF21xzy
         4RpfmRTGXHwcqO2nNi/fIcQk4wI9GxWmfmBE/H5/5EltNh9HrR+SXuDUqiuI3Sz5RFAO
         JFEanhyd3WyznluTVLQCkp1omV/Svlbcdhcr3M6UNI0CO0sIWUjvdbs3Yyak3zUwhurL
         S3KhGJ9YDHpJDjnOU/KtQAhr9WUufTIlpT6gL7PunWcmygEKCTL+mdNITjs+Ar7cbz4I
         LupKc+be7fke2R0RZbJx738oEt6/UqeJT/Bno3DY5MOm6l6twVWhk1Yv8JSvnfr6rAYQ
         3SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107102; x=1796711902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7K8vyFmWNVG5YDBswcgJVTPC6q7BQGm0Agcg5JocH0=;
        b=kOp8ZGs1WZUafE3gp71bPMc0X6oCBcHMgbYXUjQ8/XPVhptnc0xmPv8vrUyHG/QDRt
         AK8QQ3TlaXTvOcB/ICCm3Cp7UTVNq2CTRrZwGjyt3ANPSkceXZwvCUhAfDdu9eYVvCYq
         Dn1Yi6duons94KWVWFjB2H46TGiAoXJ/dOFE5U5Dn/7w64av1LI9hMyQD2UusZ9lASSR
         REjO1mqqzJZ+mGIeIuaEqSdoLp/PuC1AyjsXMiVJK6kEKlBORWCbUl1fI9C/iBCG9+4Y
         BxKGEGLxq4FL49W3ney6OOgxpR9VS5fIQYH8XB2KJSH2tO462NzLqwGM4Xx7qwkWQpwJ
         ZPGA==
X-Forwarded-Encrypted: i=1; AL+hErE6K0BzplN6X7ALa8tFkq8yB4ZZQvXqSr52L1UCrg6Cm+CRCkv902wuBPc80mICeuXn0cIP0RvWZQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VVqlbsZHR4CfcIlRVHNd2IEvVMApsL4uKrGdyBbFLsmev/kqS
	GP85YRD/bt4DbOW/r/f3bWXZ6ZExFLZ6mQZ17C8kL0HZZp8mMzNmS3i/bNK1e11GRKtT
X-Gm-Gg: AZFdTZeOGl6CD3IoLIvYodLCB7yHbmc/D4Dq2+ABvTfcD0aK0OPCApQVxMH5qEGcgGW
	u1thKW8lPNX46lSni/4zqaAIb4TT8PzfBaSrdQ9lPUkC6MvbmOWmnPwzB1W14N2/trsEjtHPIvk
	xJGGO5W8BNi+s4oCHEGimBiVk/LkjXrHK6aOSTHxxazTD1H6lKucX1A296ptT3V7iaa2Ms+BMB8
	MRKPKbgUPXHprOcQeBxjynnankZUoOFI1Y4tRbsQbaiVoicLCp01KbZbGn3vDfpwtSAbWZvnOrV
	66iQgXwvaifnfuP7HWTKZvwEsG2dLs7Mg9d/WyIu5ANPOPbZzv3PSZGJLVzup3CXfMcRmINXeH1
	IsRPHPiI1iYeDGgdz5CaXkY3N49hdzSzcdAHRDCtpB+UbG2tPglPcv6fVmbtWOltLj6c6plOWfu
	f2jGU91I5449MOGNg/tlGGbxR3Fl8q2F9aYTX84u1/lbJ+5g2u5yt6hVov7+5GOPXKcEIdlKA0y
	mbkFiT+u600fxZStMUbebjYX1JwFyviYx1STOqMC2hkdI1OV5fwll7wD3Qeo43Ibp9DG491B40S
	fpzjkt7K9G0DtTkKMSfeF3WNqlnP+z8Ybs3OWp4IPpy71qYGNpeRNgK6JmHr4a/LnbQoLD03wY9
	ip+a7BzU900bVOZy9G0Am
X-Received: by 2002:a17:902:ea0c:b0:2f0:3123:899c with SMTP id d9443c01a7336-2f03f0c1f37mr356865765ad.5.1796107101770;
        Mon, 30 Nov 2026 22:38:21 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08164dacbsm146250455ad.68.2026.11.30.22.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:38:21 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	rjethwani@purestorage.com,
	zirajs7@gmail.com,
	leitao@debian.org,
	brauner@kernel.org,
	jiayuan.chen@shopee.com,
	runyu.xiao@seu.edu.cn,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net v2 2/2] net: kcm: document transmit memory budget
Date: Tue,  1 Dec 2026 06:38:01 +0000
Message-ID: <45ffb33a96ca45bcef39985177e420a206e0a4cd.1796043121.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796043121.git.zihanx@nebusec.ai>
References: <cover.1796043121.git.zihanx@nebusec.ai>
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

Document KCM's per-message SO_SNDBUF budget, including retained page and
skb memory, EMSGSIZE behavior, and the limit captured when message
construction starts.

Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 Documentation/networking/kcm.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/kcm.rst b/Documentation/networking/kcm.rst
index 07778f29211c..e64fd3c35773 100644
--- a/Documentation/networking/kcm.rst
+++ b/Documentation/networking/kcm.rst
@@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMSGSIZE) is posted on the TCP
 socket. The BPF program may also enforce a maximum messages size and report an
 error when it is exceeded.
 
+On transmit, the KCM socket's SO_SNDBUF also limits the memory used to build
+and queue a message. This budget includes the message data, skb metadata and
+the backing pages retained by page fragments, so the maximum payload can be
+smaller than SO_SNDBUF. A send that would exceed the per-socket budget fails
+with EMSGSIZE. The limit for a message is taken when message construction
+starts; changing SO_SNDBUF does not enlarge an already started message. Set
+SO_SNDBUF before sending messages that require a larger budget.
+
 A timeout may be set for assembling messages on a receive socket. The timeout
 value is taken from the receive timeout of the attached TCP socket (this is set
 by SO_RCVTIMEO). If the timer expires before assembly is complete an error
-- 
2.43.0

