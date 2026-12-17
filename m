Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472889;
	b=2RXqKaKiLW5K4H6Y0OBkaVMLsvU5KaTtBhXM97/2im8hlugn3z40Njif0/BiOetrAKI+
	 SpujPyMld5H8KTWWFypIxNvVzQuXfIjoANFUIaY+gh4qOYG9tQgzwjZ1x5y1MiWWYUXiP
	 uTIiYyKoHLp++biOv5VzrfRrFcVhIMuY9H3t035nIAAi2CyE14Sx7BKn9/CFLR3zQkqXz
	 AnEAop9GGgT59/2330bazDROqI7/smw1MSvGMHaMHreW6bQZC5U5MAycBnMkOnLX+snIq
	 jG1gWdpPkWfi+nkwn1R+mHK7qzWsl9knlsd2G1jd59I7Q7PsfGdXubmdaknlM6RhZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472889;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yX4GC7VAWzw6iGyUm8Nvhq8q00RUnAiblB8ZnGt5CsU=;
	b=t+tZ5pdCo+177x18bw01XxKNvQzDUoZ8LY+vf7T1DJyU8hCjr1cnEtzreDW3GRI9+rDt
	 Uh4yHDD9req85n0xwYSb8/FNEDeXNQIyC6XWbyCVm3pZiwZ4zSvTdt8l5Xh+0y2jLh8om
	 QRR66/QHKDCUI7xqS9tHysf2C87awwgnM0DQ1rIT/n8aHPNFwQTRgh12chR4GANPc69En
	 mHpVPPkd+kmAQcIYZQhBirQN1MWW48A3WtwNLPkdKPxNHCiZM0m8OZxbxdLi5Fs4w7xk8
	 gAkZnr5nMr684Lg5TvFPDepAbVBsymanJYo5QUKLcrjrjk4m4GiF7EIh3dsTZQWg0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nk6eh9zc;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814A0606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 02:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nk6eh9zc
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2+9dRWM4eGFZx/s8jlprqOlvRaIRfXpthfJaG5LI+qE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797472886; v=1; x=1798077686;
 b=Nk6eh9zcDIG4TBB0F+xH/RfUktjhg/JP/tTfNb7jHTYYRTrJ357So4QLUC9jZ36coAFcnSQr
 TsaiSkamICcXA6BJ3ivGXwj7A2y8ONZJ9WJEdsvZy53rWleUpzNwPU3fa6lbkksPdqSGEVmCC+X
 CHFOs82P8huk+ksL5DQ1NFyE=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e7005b5201bd5b40;
	Thu, 17 Dec 2026 02:01:26 +0000
X-Mizu-Trace-ID: e7005b5201bd5b40
X-Migadu-Flow: FLOW_OUT
From: Daniel Pereira <daniel.pereira@linux.dev>
To: Jonathan Corbet <corbet@lwn.net>
Cc: linux-doc@vger.kernel.org
Subject: [PATCH 2/2] docs: translations: pt_BR: update the maintainer's email address
Date: Wed, 16 Dec 2026 23:01:13 -0300
Message-ID: <20261217020113.75906-3-daniel.pereira@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217020113.75906-1-daniel.pereira@linux.dev>
References: <20261217020113.75906-1-daniel.pereira@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the same address as the MAINTAINERS entry for the Brazilian
Portuguese translation.

Signed-off-by: Daniel Pereira <daniel.pereira@linux.dev>
---
 Documentation/translations/pt_BR/index.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/translations/pt_BR/index.rst b/Documentation/translations/pt_BR/index.rst
index c33a6f6954c0..035cee1743fc 100644
--- a/Documentation/translations/pt_BR/index.rst
+++ b/Documentation/translations/pt_BR/index.rst
@@ -10,7 +10,7 @@ Documentação do Kernel Linux em Português
 
 	\kerneldocCJKoff
 
-:mantenedor: Daniel Pereira <danielmaraboo@gmail.com>
+:mantenedor: Daniel Pereira <daniel.pereira@linux.dev>
 
 Este é o nível principal da documentação do kernel em língua portuguesa (Brasil).
 A tradução ainda está em seu estágio inicial e incompleta; você notará avisos
-- 
2.56.1

