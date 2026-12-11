Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014059;
	b=PHoai+LYtfE8+9pgQH9vxgLvkGcr/n7ImmO5NbWyWDoyApYMcNSerEWkCWk8cVhUkjn8
	 afdkDYNX5PwrrQDH2/sKIJ8i6mhYIdtHxCXbiwdxOXEufXiRjvZnDPNu03HPKcOLw/f4a
	 kq+y8QafC3qlGRqsTeRX63D06JeQ+03CDSZ3+9uHRpPETtD8TNOHLEPLeWAW6Y7RpWf0V
	 hDYkc5/MlvPKfu5owfPwx92NDifrlP+RWsOnf+wYDYc4wBE3SqXZ+uZwzz++TkCwYacUd
	 R7WOMGy0eICVTn/eMXUhGrw+iRL5JfnB3yz5VChiZDMJct/PI0BoYzD72M3/lUlMarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
	b=oAsVIDqzMNH3RnYEJKG1TuEsQ9b2kZWuzwOV7Tv1Z2iqfRjyHakylid5lH2M+uv+GvgV
	 b6VoDSnlLF1h4gz9kvdU2f39lhJ5s1G/VZWuYaf5YA2tTafzdmaa2GLwbA2FAA6hdHzbl
	 EBoNVCX2G6ppfVnDpMuvoeHAMefC47+/8vLhV2M0UdVBna4Y90V2pqOABwqtDxJ18IoYS
	 VzEcWyGVUTiEHKhxVasT4OTgIlHMYNnx0UwAAnLd6f1QU1biZFjC5BfrBcUXVuzf8+CGy
	 ZvXWwfgt3/PPq+tvo5OvqSYnWHlz8Qv38Tr79RZCkY3CJ2Cr0U8/FwmGNDZuc3NxLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35992606A33A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35992606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so12576987b3.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014058; x=1797618858; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=f0Nlzr34jE+BOHua1tGnOIhKqJyXxO6eillnXYuu4WvTXWg1O7CeD6GVPpDGwDf/+K
         m+f8UQNIGu8QWb4/mCDH5Blw8/U7ng8vcanLiOu1V42jK9+RlvPhmIRdop6vXc6Edwxa
         p7qbC9bcXtwmtTb67m2Ggm+R3bUp5x5V5/Z6o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014058; x=1797618858;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=NAaRv+2ukKIrVJkD0HAap6IG7E7ezJnio8SwVCFNRRZfRn8yikYJFZWRrIdochhS/2
         wyCD9/UngtkC1X/h43zbvvYz/mrxARUQhIWVI386l6uy3yBtkl4JXZvpdD+5lWMtewHV
         rLFKVrAiEE+i9MD9g1/0c2AUBUN3Y48IumFsDCTTFtBgwJFGk76LWeXsk1mrqsczjqaf
         4uInGcea4vVJF+VhLdyajAzLQIEYz0iVpqBP1HID0gV/VbAXMPJvzJ19NM6aYGWqevi5
         n+BHuzATp7Iusb5cz/ujfE7nOvj2aeAnEefyZNMHUtQ3nkQeyc7GisnUrm1VucOUI6my
         IU7A==
X-Forwarded-Encrypted: i=1; AL+hErHNAukf43S/XxzywVNnrlPPXdagOdDkLNZ01b8i8LfeVU0J3cxHsAcD9m5jvsa3oR44tVFXGTgXGKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUV9idrmFoxrBkKPyNSlk2UEHRi54ZvE3pnD0PvpNrKmInLaWg
	tzL3nFbXgWR+vgQB3A5BBGGF6KJ6l3fK/NFCg+56m1UBPaBaZTI29TkgK0tQZHB1DLk=
X-Gm-Gg: AZFdTZcP84Pc8R1va70P1lJLWVczgjPjroJi9e4FnxZI1e8cX0EY8EhrtXijbhC4a4K
	5/yKhZyJ7V4K9X9k0DjsZhHvgON5CHEdxY02Sp0Yzm+6YNA/8iOuEKwWgEDBjzeioGlKOI0kH/R
	x7IGVbGlzxQUfNDAVB6KVzRlGRbAwJ8carsBihSgL7mNvGUwpE4sVhl1Ecm1/7EEwFLWC5Y/Fgx
	ux/z2kpxFpooDrO9GvT8TA3JFdokmZuIKfZh/kHbQQoL9sMRo58vV8JGYVaerYNzF/8lDqEJ0yb
	rcYvv4K07b86t2SOZc9ouWrIULuExOROqrTOavDQLkDXsYWiZsRgIlcivYoouUGW/cKnR3W7nCo
	RGC7eiIVBhBQhxYEAOOzecUy7dx6sfWg3eqDOw/E00zb+4c6ATPlx+G2HxBXe8twJySpAeME2ak
	QCxwRXH10iK8BTZHvYPAQk7nc1Ou08jL6ZdCLAsh9zlQcu8ttgOD0FZcMqNBi7LNyIcnz5U9O47
	rrSeQ6wFqgDkNy0Mrd9Q0NCUIbPsHSKvlzvjNt2jxQrOX1E1fokpU6EIC2aJGlJQRGRoFAskRs2
	XF8ga7IMmWLBEJaLeutTpHcpQDGL2n1tywKIChYBNbX5O/cwPuKuId6j8bxh6F12vdCIqXp6DmN
	NPQEKIY5GwzWTJvdcM4z/AJ43UMlOY7mIFVtWw/ab+KIOxoRjephxmbZHFftE/iyWa7mVie2OM/
	9kXnNKIHrv2K30gXxR4zf7v6BH1F8vWeerCDQvPkd2d3FCOLUXypwINEcqmAKkiXcL8Wk65b4Hb
	73b4t6l+7fKQKwmMSuzD3UcNl2OpNTEi/ke+JfG
X-Received: by 2002:a05:690c:85:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b75eb0b915mr21353187b3.83.1797014058138;
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm13803287b3.44.2026.12.11.10.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:17 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:16 -0500
Message-ID: <503f061c416eb822b051dc2e8607954970c8c6e7.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: filesystems: proc: Document the nbcon flag in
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

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

The example output also never showed the spaces for unset flags, so
replace it with what a current kernel booted with "console=tty0
console=ttyS0" shows.

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..1afa607a2152 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC Np a)    4:64
+  tty0                 -WU (E   p  )    4:1
 
 The columns are:
 
@@ -1685,6 +1685,7 @@ The columns are:
 | flags              | * E = it is enabled                                   |
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
+|                    | * N = it is an nbcon console                          |
 |                    | * p = it is used for printk buffer                    |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
-- 
2.56.1

