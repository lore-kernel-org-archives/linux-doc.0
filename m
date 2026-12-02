Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242698;
	b=MdNWceNLYWqpb9cd1Vy6xORC3LwMKPqWBVn4ND71Fd8mumu51h9izKDISe74r0QBzlu9
	 48Q4JyOyjANL7rJXSTIcgvsbNsSBgzMMfAWIuItNSU0cQt13dhtHo/ZyPzldQVswyID0S
	 5t0M3CoMUL+f1Dc5+iPxINFXprszCmLA6fTj5jCQP4U1Rtt+cmdxPiy042mB1osoAIs44
	 Z5jK9yJg8InNHHeQPncQNdjjne0QhHTz2Z5Toon5U/HQ5SF3kyGwnTW5ZNXqkS+CK0Ju4
	 h+pKTBzUdjgvpzttfWjArnlMOhqammCiQBp6szWndRgUctd6EUIqUHhhgJo4FSFk0eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
	b=zvUbnn+a+uh2P+D49BOuSnAljn9fp+nKPGS8UZ2sg+zJhWxN95LQjML5sgjYO8DwY/U3
	 7IuyvY7RCBS/t4s3SspBUIvv00tgCGIjx1Tn0uxVklpdQDLv60EnzzTdslMghGmAHEXiP
	 Im8ru3m/zlYObXAW9dkMn4QAcGBHTuuK++dCk6UEEB+E/mTmTI8ovw3G9CAd0yPasPtCb
	 +HMp8y5BR7y8vVlqVSdZskXmN2VJLUA0DdH3miiSJxv4G+cMT4SE91DhsVSj/7kO15Omp
	 DigzObf3SsCCXFZUkXnVAkX3uxnWuqG7Y1VRgZqRJA7YO3WtBPkZ20KiNnoOiZcESMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRb92rhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CAF606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 20:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRb92rhi
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso298001e87.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242697; cv=none;
        d=google.com; s=arc-20260327;
        b=I2X4fDaUbx1BZn4C+RGzBBf1srlaTdqJIHbkI7D0pKepkA7KwgsN1/+3c64GvqU0UG
         i+Rf9B43ufyFjS75jVhDLuiXRqTEJBj7RutTobtYwJZiVmvs7oMev3etVI4hk873cal1
         vV41pF8LXjnAkYYkxYiS8mpbVAWoFdmieFCzJqrssj0Jij3Eju96w7B1SbEpruN5MdcC
         JZlzn/z+h3c1ca1KdwqzZyVHM+YjDBeKta5RObTc4yCZAYKbQAm27FrteQVGX0vb042X
         mDSNzUGcPMf8rbfXKOjlqIrQl4TubQOM+W85WHrQxPqQD9VQo1arffZU3FVV27qJpxT2
         0n3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        fh=cGzn8wHfcnntqODCibKOW8QVvrNfYSEEz1OsahUf700=;
        b=aIS6P+qCwcBmGULHPcPYgVxs74XYVeEZ3GJtzpPQ6n3UF1fagVp8ykKZpiOJ4tzByE
         IfozdFN6g7P/UFBc0Ky0KJctDYe5S0g1bDidEs6ZUmKekmE2tl+6EEiEZW3QGtRQ1o4y
         vivLJC/2NnAL0mbNEZzKnpYBqjKqUmWM64oeCh2zxoiXqFwM9jF3cgICR2vk3UdQzzf+
         3utFnz+gRbOo9SgT9CrrZy2TpvgIX2Gqq/4HHp5NkWCICIrXDzKWhyRMc+68XZiUHMID
         dyuZ0oS6sUW/2dIfSHN9ScGUDljg+bI4TuwHmwq1bUqx4SqmN4ZvJqXdfzXSf8YYCaWS
         1aGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242697; x=1796847497; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        b=tRb92rhi0FRfma82uBYqqy11jE9Ixsmbu+huX8VeZTkbdvSl3VYUghBva/MT7r5TqY
         +TIRe8WjY35TCzYjlgBYf22N/KQWeKwj2Bth1QyV/v2qoBzGa7x90uS7E6JdTK9p8r5E
         zA7feiApYdKOKaFjWYRpule5u9KUFoWeXAE0j22fCmhxeJf4PTMT8EZisV20yEU9YCQK
         cz2kSKPEGdW6ZOKWPys3Q1Ouag82Mz7BxmZHDKB9/U24zqvKy2ygGKBmQN8pG1kwgadz
         v1uh5WM68wUnZavYie9tdt7X0cZYx/Ef3u3dLwIWPcMz/VSSigFlZghM8qccH2sUWq9y
         iOhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242697; x=1796847497;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        b=q/6X5vuEQjvtKg6W4sY0ZFB+78MylrxYyioprrMoXbLA0yN5RYpFF+2xTYBlFCST65
         nKxtHXcbLR+m0tn9yGdGpFxeHD5ysNyOaZBNSq2IIS6+GY6Xad8N3e0gJW8DsvDFTSFB
         WdzpMrAGVmbKKjpveeNEOKnZ/4odCETdUOQVkOXlYCK9+auV8C+Vhgeto0MPizm3oSAE
         y1rahyhas1PCxL4tvMflsoACM1cIFmu4RM7AAzW8ipL79BNlyzkb78cEY4z3eTo6NOe5
         n95/s+N4Br/Vh76Srs1hk1yNiTg6kco32N13mHsv044Wq0u7VPVg1L1TsiH4gfKQ9/oU
         i54g==
X-Forwarded-Encrypted: i=1; AL+hErEZxTpD5eTP0iKRnRfMrTIg034yWcp/92rRImXOWs3FMGmtQoWkE+IRvSNd4eoCnzGo56tLF4zJOYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pyeMTDlSwQJDfbYLp5FniPyU8svjlTeZQp5/n7OSqvic5IxlB
	BiJ7IO0ipXvj9AoYlAcdxbT4ogG2ReoT527e0v67VMFz6YMRpub1+KPQzKJaWno4PGolnXJRySJ
	xiY6LMLA5JKBLrvTAQW92p8RXmJ7xocg=
X-Gm-Gg: AZFdTZcCIBGJXO27aDlDYOEsZiewRLxbLo0NkU9BoWl1lSWsntJUoJY45egEvtBVZrK
	t+B0qEV/gP9btte4gGTGCE716LPhNqBy3psh4XGwRzHRF4Ck4uWYVf03wrMmb3X8lp5PejQgBJl
	SC78KVSKqjaSB1cRylHdqX7St9NYubj7eENdHRyfFEKnyliAFIe3Vo+hrAf3c4opmvC/jn90TZs
	pAoslmevTJ8WEY9YKI8ErySPJccnmKrVvZLyFThOSslsOyHVqPgcD4EGaBtJtSZ3t7CrGBXc6B8
	erWkB5J+oYtB9gwOKyllF/j8EaTBoe8BVUnLY73awifph/unV3DkLca2juaQ2o3P9zP25UGt31h
	Jt7tKpERJoGVwAC0VFL+98hFfGVI9IKYupm1H9L0x7YAU2+9+mYrE0H3VAoiVc+F0OED91Q+nXe
	BFqYSx6AOtfTN19gwzInxzm2qhrS41deGz
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id
 2adb3069b0e04-5c1b7c45af4mr11481437e87.28.1796242696530; Wed, 02 Dec 2026
 12:18:16 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:18:15 -0800
From: Prashant Aithal <prashant.aithal@gmail.com>
In-Reply-To: <87cxrl1lsn.wl-tiwai@suse.de>
References: <87cxrl1lsn.wl-tiwai@suse.de>
Date: Wed, 2 Dec 2026 12:18:15 -0800
X-Gm-Features: Aa3M54rXjNC-ttpWxKW5XupUs5gVjGW63M_HcIdk0GRPwckZRHg6xBTsBcwXPfA
Message-ID: <CA+tAuhM-jZ2ivUzcPVSQO9mGv0fH0LnnivT_cp_2r9odfgW_8g@mail.gmail.com>
Subject: [PATCH RESEND] Documentation: sound: fix "binded" typo in utimers.rst
To: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Ivan Orlov <ivan.orlov0322@gmail.com>, 
	linux-sound@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The past tense of "bind" is "bound". Fix the typo in the
userspace-driven timers documentation.

Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
---
Resent because the previous submission had a line folded by the
mailer and could not be applied. The patch itself is unchanged.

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
