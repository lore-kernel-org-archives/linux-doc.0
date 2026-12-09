Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851612;
	b=qTn2DrAlCH3fOHQXC6/E6+0ohxXjDWgRB/VeqAqcCuX/D2A2tuPKv2Q2VF3u9ZSViAGY
	 US+tpWty+jGjTTlo0qK6X5tkthGsWwBDHHa/zc0DUa8Xhcd3ZGdixrcPy4FtiKhgj1gGZ
	 knbZ8rJx+9z6MVwS0xwzNxjRqSNsn7cOeIUATbR3zpC+Ezuz55fXagk0gfujpdoGJdqrO
	 +YylZavo/nJUpgls9UU1Xkk7ZRcv/VnjI9kKXqxxIZqJ6fWnCm91rFEcHRzIMfxd441eK
	 T0EbzH1t4wkFjEmyg+uaTYG0SW0AVHXrUV8VGsN2+kFjeeQs+EncXf46l5c9mbU/tEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
	b=mXVP0nfuGKT6oJtP/iql46eIhlN3/lzhTtE0YycBX3y7anDVsk+a/eZ3AO77WLAeF2Em
	 pLnbm9BUkDbfeGJ1V3K8q6wmikEENKKYQ6s4QZsoUMIKU6iT6btKG66gkm9uZtF65m4Ik
	 NSxAT6NO8x1kBXDU7ogcdp8ddr2ythwzasV4nDspVRxmdrrREJchifv515vbXifaKZcR9
	 a7rZZIIRAxOh2WIrsMHjYNfAleuCOvgm/O8oEoZUilnvGi55oEqYKzu3Mfx2UzzZYvlJ9
	 pDBWoyRJadJ5406Caix1oUcYyUy+vHMoU6yyDPFzyHZ37ZC7+IU/DVJhQ3XA9xlamuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9D3606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 21:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d86f5328so13300687b3.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 13:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851610; x=1797456410; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=c+qLVruzN7zrqh3fNk5EsVVhkDe2P7D9jtuO2Qk2E4ZuI6weyhMX3Ccr3fbnS4Iie+
         cOX99hbcum0w2ciiA/nnzNZMPnoRfblVGi45WJtJJivtuf9ohtw2frXlccBRww3exNWX
         zlGpMMKpp6WnCGgSFJjNKc9Bp0KPL0TmwweEM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851610; x=1797456410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=IsB3MzP2nj/GLZ+qSCOOMkW7SfkHb+o8J7XC7HrwOIITdVmQPw7zNGXD74LNdcAIbB
         maIDWps/4Z/xHU3NP1oEGC4Lelu53eYi8+6vYTyy+NLlWQ/Yn9c1VZ5nT5yyCLT7AQXx
         169WuoSz7Qz549QiBwHNgtiMBOpoUaBaAVU4S8J72CskYA5M5AvoMxzdzVynPRfOKZS1
         aFISkIN2BqmFg/6g3YQy3Hsz4dATGhdAd3zzWAXN1Z+nqTaj30plwu8eGI9+UH0gEvk5
         xnsN98e4cthHbSmUbuUdlUS6H0ZHvh65vH/OU+mTVyKnBhdqE8dlZYTsDZM/poEwNLI1
         aarw==
X-Forwarded-Encrypted: i=1; AL+hErHC2tSQxlr9iqiRTghQFju4SYKJtKzKkQhIf1gkWHxxZ+KOtWiYpWpqtJPZl/9f+FOn4FtsFNkRvg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oK3NH6FRsftRp9J9NIPX1DQqEjqSfmKUufbETUCRddmFszzXX
	dqrx8eT+87DB1vkZ0x0OdoAkg5Xs/1Rv3gHuanl6SnkKaleWST06qZIfOzpSe4w3Xp4=
X-Gm-Gg: AZFdTZcS0r7ASiFUctz07G0WeL3t1T6CMGgFTQdPP3a6djCUHP1AOny/NEVorIXn5OA
	bxvTUJGN1NViiusrQR6W5oQ1pgFhExFZPYYtdDp3I3PDa8NAIGtrk7g90f1/0CnBoa3PDNUu+Ig
	teJTsX0fuvHXqkOQj832uGv4pq/wWWqt7oScBXgATSit5xrNuNfE6Non6942btg/3lxtSbzLmGg
	T5CBIEqvIqUxlZDP52OzDms08GHpkPnePiEWoS5/G7pIQg5airYfbhpK9Xbtnx43r3FtTh5kV7x
	NAlXqkiYqhPWCgq7RG1puAkGvTtZfk2u7f2d/6yufMlKwcPuAbYpH5jLBVAN2OCfNrPuEEIREwn
	ED/W3KO4SHGPCVHM93ZzjSihKxNnN/TLLq/uzu9MTMXfaIgVk1d5RoR4UiMDD402QhgxzxxvQfB
	35Qu7m9RVJvy4RUAR0A3mV7BwChBxW411oXNLNgCQL22FJO5oJEh9nojxqm3P584EjoSnCL2NIF
	tAIIY7bjG18KZ3ouPzJbJdaaydhDh0yOQMjbFnqZIhr3qqgdYd78D0BaWXdUFmqx+4UAz9sbDRR
	47xDX/BeoT3wJCbp8rmnJHFt91AIQABgSv/lURc8z72xzuXx5Fs3Zv65Pu62CKwenm8CWKU51m5
	JAalQ8DLeSv2CtCPxd8p7l5yqm5C83d2MyLe8At0W0pFuAbr1Bg+uWv8WKhgm/Ye4JEqPz3yoOh
	LUBnYcxcu8U8qivEIdAvCOntddGmpDXe73Eh6XNxrpnHS/Mk30yb5w0+IPEu0koAInP7emIuDzg
	raFkHehk+NwC3X28Rwk
X-Received: by 2002:a05:690c:92:b0:8b4:d584:6182 with SMTP id 00721157ae682-8b735b7a6d4mr21740897b3.41.1796851610369;
        Wed, 09 Dec 2026 13:26:50 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bfbd7sm15472897b3.29.2026.12.09.13.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:26:49 -0800 (PST)
Date: Wed, 09 Dec 2026 16:26:48 -0500
Message-ID: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] docs: filesystems: proc: Document the nbcon flag in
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
    kernel-team@meta.com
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..7286f02369e4 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC N  a)    4:64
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

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

