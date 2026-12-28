Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461513;
	b=rLaGkO+RwWFs5JE+JuF3ETLJT0P6Y3mNnQIgV3uhXE0YSld4oQ011qx2qtaWipeu6vDb
	 6NpVRhBS3QJRTG7zd2jBtbaR6KqtSGJ23rZvF3jFfPrrRBK+mznX5hqrUas/PCsmXHvZb
	 FRFga2SV+vXYcwJVYu6pA61ULx+w2qPRe1pNeahR6NoLFqAndB8bV6a7UswQF6w01/JEr
	 GVEGYw9rf3syCSbv8sBaE7qJKGcRBj1u+7D8zGp5lpfvIKEnyLV2v259PDmNvG8AELxMn
	 ot9P982B2l2Yt3RAOsoL1OsT6BBqPL/Ye2FSmwZI0s/2Ug94Qf5uo0Zzyrf4uHkq/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
	b=FMdYPWfoFy6ypdew8YECPC1DQFNejY1RP9P8OfEgCFV2xyCnyMWfduRio9EFCCY22zFE
	 yTWcHyG/xpF6keAs2/rS/GTKlZXJUcCcPW4KA9tpsYbcP+BYPanYT6tuwFP+L3fbYjq4h
	 //6cn/Yefh4sOUHUVHPZk6k/wG3GLs9CeqRLkIWZ6vA+d5qPUcwNkUIPBp5HTXdvXbzZ8
	 PZT8rPp2c0bvFja90xUkxIA/T1hDyRD5TPZstEr8QyJpbcs3e7CPvHlrv/nQncd7Rhj71
	 VoMwdqXeHzG62977cFdWvBRN4T9HxzeDuWStvT8ECDcVwen8vY45gkwAcUthJmdxBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+vuw43b;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5D1606A682
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 12:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5D1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+vuw43b
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so36603905e9.2
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 04:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461512; x=1799066312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
        b=h+vuw43bQpmoA7s1gj/ykGiDybs6zRvaPykZWxYhbH8hS+Au3V/viOSDQFMMsx2STZ
         /inEqNbUbzAR4jIWFzJ02fp+5O/zgTTwGOgbzRTMwjj4jFUmfUWonsDdnuJ4dNhIzJNg
         K9jQVkpD+pRNFE+Md3ml0dfrxa7Abk6i2ZCp0Lse2KMtzQXNma/3t/ZK4MvRVx2m2bBx
         u9nSeQtLvsesBcFQVS6n7Z5xjw2ehyJnY9O1qbA66CCoieW3sF0lubjdh70veRWyDbHZ
         F7Rqy3eDj3e9S3csjwl4bmwOmdxh2aLk8xFa92EAquG5jab/NWyYoJgy06Sgx09UuSq4
         RBBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461512; x=1799066312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
        b=A83nlJHlk5rICYfgTnqT3X6lOUBNOvg3J+64IqDFcaV238tNSNLPJvuSzc1Ugp8/n9
         V7qVLmTsmyq62bQZWK2mjxX4cY5MJ85CL15JekMIId6oI98AOrLwnVCM1pwOKFdUBoGZ
         OhD41FvoJDktSmR/skGo+Ecl3P8jgBGfpPaOVmLpa97kRphB6Fp7D8TzCNqumCMNlM6n
         Vzucbw8zg+BluGkDC8ZU0eFWwyubeESAjtabzzdlPS42Bk3VOqwFiPfwcw5yHbE31yKm
         FPkHNDK5YmhB+uIN5Dh10j4ifkq5wzQJ54p0T3Cx7nQ4Oc2lARI+QmflcFTrBORBDdfl
         1CkA==
X-Forwarded-Encrypted: i=1; AL+hErFnVVKfx2nuqnBKDBcRypENfV18/D24LwzNI5GD3tUwWmLnQjBnISEmzqvCQ+8+V8+dgDbaTlpSApY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLCVx9VZmpcLMgzT4h2M+CrOxYaYJhIRAv6wnvxYxxrorE+hqo
	t1aCaHXXjHyyVV8DPgLC4YMFcWqHZQLsED+zZeV7tp41AxA9dHgRTMRE
X-Gm-Gg: AZFdTZdFjZMMMzYIcP8cyHhhQUMcCqV9+rqy8TRYWdmkjx8/P0hGAnVpwVaBp4uA+F2
	hGCPS9soGrzGkg8iBz5MswRyJZn7hFmKrX7wSSKGJ5F/VDcRGCJoIJpxOd0qZk3B2Dn1ikRkBem
	lHIT5a5f9SIJwZTa94xhiqtF1G9LYVky30XOyTbqErV6RV6NSsE09x2qc6SZMim6SVlUU9GmT7y
	J8CgA2Fx72Y+IrSlN4mXht74vxN4xSmqGIV2JtxbVpqrLwjNZ0/B0JbxFtn2Ra5V2YzzUM+Qhft
	j0EG75+MyXztqkF/RbaRYG7KEhTM5ZVPJ7T5SsKB/VBnEpp7qQF7YuXgsgEElmhXqEV0QWViQeS
	lcmjjHNVyYOxTsVCEnObMLJPPUj3WqEw4ZagB9BulgXPDEADdkZJRwVo4jX1abcFF1ZWbcyssb1
	4Mc/pI/WfJOHY6pjfardDbFS1EThzNxoeYZK4uThA6lNpnCphE3v1V3uP9Gl5Ten+vM8VWcQbNF
	9VjKUUTqgXjfwVaR+Mpzib53uf3HzCH83KRDRgjVdXiZvPg2RVsJ8X6OeIyFkYF+1Ubl3fgijJV
	q0yxqX2Wvx33IGjojYni86cXvRj1+NL9/9dIMcODCtPWicoZ9uRPX1fBowFiEHNJL5HpldWS3QO
	nmY+LDYugfi4qSSCeYv9smSXz2iAYGu3GjBlNZeYscl4Y9OpU+l1fpzVbAl7W5FV1utm/SagMnU
	Me
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr330748765e9.23.1798461511574;
        Mon, 28 Dec 2026 04:38:31 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm53500543f8f.38.2026.12.28.04.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:38:31 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [PATCH net] docs: tls: fix name of the TlsRxDeviceResync statistic
Date: Mon, 28 Dec 2026 13:38:27 +0100
Message-ID: <20261228123827.2248746-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The counter is exported in /proc/net/tls_stat as TlsRxDeviceResync,
but the documentation calls it TlsDeviceRxResync. Use the real name so
that grepping the statistics file for the documented name works.

Fixes: a4d26fdbc2a5 ("net/tls: add TlsDeviceRxResync statistic")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 Documentation/networking/tls.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/tls.rst b/Documentation/networking/tls.rst
index e07c1a001b21..97cf2f6bc7c3 100644
--- a/Documentation/networking/tls.rst
+++ b/Documentation/networking/tls.rst
@@ -324,7 +324,7 @@ TLS implementation exposes the following per-namespace statistics
 - ``TlsDecryptError`` -
   record decryption failed (e.g. due to incorrect authentication tag)
 
-- ``TlsDeviceRxResync`` -
+- ``TlsRxDeviceResync`` -
   number of RX resyncs sent to NICs handling cryptography
 
 - ``TlsDecryptRetry`` -
-- 
2.43.0

