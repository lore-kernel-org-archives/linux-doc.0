Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997835;
	b=qqxObWyg4i+VyXUrLNliFkMBqcevymBwYNSDGyYTX6HqYXVQuzJfGhnthdWFHGk+hIvq
	 WefGC2MfgFEi68CHUdlVq0Md0tFTVpo4Nh4hA1OpUIogVj0266tqHMq8cSpZDDqVTlT2u
	 dRnsrIPe1rF6R6Tw74n4S8NTgdo7EUsV1Y2KcbT0AcyoUkzTZYHFGpFwnaxa7pxsPBaca
	 LfKqYrPNbkS3nHzwaRLxMGn8W7vRM/aaasM5w+V8D+RLRahOPg71BIM/YYHobe6Xe4f9R
	 6RwfKetPOns8V+UptiR/W/NqrY4xS9x77IkoxKozWl23JDUvpaE3iUrQfc4eA5DJxag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
	b=jCm1LuJFEZCjmvdUXT7pzYrbNTT2527RqxU8DINjqwB9Yq576KUhJZFkleOOB7tovJ1x
	 PRbH0IHi74sVHJsYaUWYzkPULiEcxdKzsOb2LJ10KztH5WASwUr690bicLrlRSbPCK8qz
	 KuK10PzMrkB7zgt9bmefqJJm2fcmK0AUsBxnWah+XMq99M0//HsY7fFSPBrtzWkNJeM4b
	 xeYg+l05hTTvHwaMn5pYayBOWcLU9Qmahb6G2VhtlS4qG0Hao6NEEdIFZhzCNQboNmccW
	 cai+8NNcaC3UvBWRTd3yQoSc3yFaqWdQp7bPKx7zWJRFrKRV6SiCjuPA1y5M7lk4lnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQuXwSVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3536606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 00:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3536606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQuXwSVN
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso4940197e87.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 16:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795997833; cv=none;
        d=google.com; s=arc-20260327;
        b=i4N1F1KSlhKZAMG21DnP2xcC318VJhyjU8hDXj+uDlkhWYx0+qKukfQUBJqoDZQ+Aw
         tIeUZKGrwa2gQwW1WPoq1k1PCl2u89eDjo2L3Epzd/MWMRIv+Tg8pOjrJFLkLWCdG7kN
         DKx+SNUZ8HFAbxSa2fp6bX59N/vws2WGVsryZNp0QQ+fZdne4Lo9AC18a+PW7Mqq8bZY
         1xfgfAoaFWh5SIybfnS2xz25o+Keh7i9OZYwxWfJOEiRNpZl2+Y3Ge7X7yqIYrfobRh+
         riz6LposGrknFKazvR3kys620d3JaeyPtpfw01Zxx21TRWf5isdix1vWi9ExhYiiQAPD
         17Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        fh=hItlgmWvwGgGssvvB/spMPCkrDQ4VdtQTIz7ApYIsEg=;
        b=Ghbsce8qbYShiO0s0qcb8SoGn/NDTlGFR+FoukitMgQvRtB+JxZWQZZ9YgzkGKRoaH
         2t84Hy7Lemd3uHTQXq3iDhp0IsX6eX36mPxTvZCBFc2PU4+cG6syg9xq5pcqOYuG4nbl
         hJbusfRdED+t9+YtO3ojHIcjPlIDHN+imQ9n0up//6/AJVEnDBDhbOQ/X3Q6qwOhzjy3
         GMChYnj7GGTqw8EWOpK2P0OCXtb++0LZG5jUNQfjMcGDLuqBOdXDhXM2kuvROPVgbWQU
         G7wBI9RelA4OqMjJdcwgLST85icX3CEdZXpzxT6oPWnpfsUanruHlj+v0wYBPFmwcQk5
         kFEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795997833; x=1796602633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        b=sQuXwSVNG0IyUs4Q/TD9p9pM6cljSdHA5ztvFUJnk+MhdQayEPJN0CIx75TEyJyvmx
         d2p0nzOEEcWdsFnNro7/SyLcIdP9n7UT/iJz8o9dSlclPpS/5J/UOsWtLN74nMlMuAhd
         XQhmsD1ciWvUaoT6WIR8/aH9R6ootjAdNLGae/zWln6Kjrz1maQZoen1tSGzlJfchpiO
         fv0CyyOgdXY3L386SagJOv0WfzpBdZsIX0sOE732zRU31d4O0nWktBccRRrywjj/gE1d
         iEUGtdfgGOBhSqUbmYJQ60uCAfAw0+/y2aeCduPdofr+LnntlWPQ6jq8CjBQVRPbEiYo
         +JJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795997833; x=1796602633;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ir+OiBTkr2VxQtZqMQmREbQfQ9pvVusysbVc8ijcZnY=;
        b=Qx4Oe4PA5te9lcbWxy4GjctEBY6ChGMTx52A3ZKLUImwIi0Vk4MqSBZCVSfbvpoM/7
         f1qm0Oc914eGZtpS+Ezh95MgCfTadnTRx+uLS5Iif1ic+J4XBOl3UGWbqZHmzH6cF8cc
         uG/i+qH55z5XUNoY0uTBlWB1cnlMHglw0kbD2Qrm3exVqIPK5S9/GrfgLsMdQn35Ph2g
         R+nQ61TybSDu6UyIRAK2NNpOPjhpfyHnDJ0BrDY1zZiZMbkT6hEcvpoLYf0aqYxV/Dz9
         4bMhQtCx0QHkmpxSMKycVEnjH9LTZigCnCi8traCYs8X5iG/RxVSkoH1QRb4ClXejDXB
         zcmw==
X-Forwarded-Encrypted: i=1; AL+hErHqZUUOPm32VpAyJf5ktUI+gbEd/EPKmhuClFdDxItX5UnjCC9OvkJxgT2JCbSNQ46T1oh9tIv5dW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SQQyS+4Am8iAZD6eBXnu3nXUTiTaYTXNoTB+ic/eBkJuwI0Qf
	XGqWqG4VT6G8wEbpV5VC7yDLWTkVHQ5MoDC8gInvX8yyhFGRCLkSQ1NTazgagbwZ/Ov9ktuAEwW
	s1Eocah/qPebVD+w6C0638bW/TnwYbL4=
X-Gm-Gg: AZFdTZdaSeLRL9LsCG6A2Abfsx9k8upPevc5fKdqd2R/cRuZJpp9NKgCNPPXYdCl8VM
	mY3yyzRxWjGu5xcFJHq0EdNYwebvk4asnquw6X4PpyMP2mRSrUJ85A24Zy1pAJ9cj3hXq43ZZ0J
	2guuVxXOZGrx0Jk9QRRCVb1CCzjEJGJ4eP28exrV5si2NAH1lZP0ZC2VkyQvy/rpdxJbS1UIzmG
	2JLnvWjV55R9xVBdLTUxSzq7mKWY15HaG850RxGmGtkJ6MXLnSytPafY9pmekpMNe5fnIJ9VHD6
	x4X8G3hIgkcqqwDayyh9dq2d22x2mpzeCD8uBNHb5FLMl3sdw+I5ioOAEH849hmTLltOhhPPSVm
	uoMPO1PNkaPrLxSM7p6MkMqv+s6VUzeXfPGi3s46NUFbZGwcu5rvVRCTk7K+q1Ix+fR0xQFwaws
	iYg15tE/mjYTC8YVORDo8/qOt+a1SulvpF4A==
X-Received: by 2002:a05:6512:3d8a:b0:5c3:24fe:2e27 with SMTP id
 2adb3069b0e04-5c324fe2f2fmr4548650e87.50.1795997832852; Sun, 29 Nov 2026
 16:17:12 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 19:17:11 -0500
From: prashant.aithal@gmail.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 19:17:11 -0500
X-Gm-Features: Aa3M54re4DnC4zkva_5xnFZv211aRCW0HA83vfJLFbdOXZ6hn8svkehuM7wo_y8
Message-ID: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
Subject: [PATCH] Documentation: sound: fix "binded" typo in utimers.rst
To: tiwai@suse.com, perex@perex.cz
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	ivan.orlov0322@gmail.com, linux-sound@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The past tense of "bind" is "bound". Fix the typo in the
userspace-driven timers documentation.

Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
---
 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3..c9280e972 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the
timer would be:

     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.43.0
