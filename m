Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069799;
	b=jCyWqAuKweDuVq1zv47+7ggNGJzwYQYpsZuw1c5ODm9RfwF8Kq9P2H3bJxu0DPPemwRt
	 0aeA6Gi5O7JA+lJpx1o0Br1opTpGl+irZdYAc8lLiH045QPBQhoWXJs7Z7n28xn5OE+jI
	 JuzOC6Qja1nyfd16RMm7xs1beCZavONQHlBpvndyX1jtnBz4Ps7zqP31/IRBRyUcMLwMh
	 KmwGiXPxdkM5+wgqsi7h9464wfHF586oS/ZNrTc7VZYhKAvbHastLik4oBgqhgkSb9eZz
	 Dt4QNu1XeFmTR03j2LqbagdOWWpqbspDUKQrIXsRDPzc5EhC4FzSgXWk6oQ3I/8QCtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	b=ByLh1FDi69IXFb7ZlKthV4w+PCauwIJ83wFo91sWgT774PyNR5lPj2luxmYoZjGsCwVA
	 jc3cZLrEHiriJHmmMisHg5jqaGdsABP/nbVal9RDnB4aGa6dCuShBL6Sz3ilbcfwW4tur
	 6y4VuolweIt/P0xVngtrrTzzUc6pFx6dNarmFRVUtY9Mu9WjAkARqF6AvAzptBpidUIhr
	 6lL5t25f5cUfMoqOKTyMAXDOzheK5C5fLBXhm7S/xOtLKpxvUKqHHq53a7rRA/BmyF1ur
	 vOWlnWipkKYnJh2ENFOu+BrZIYfZtFdGfZ43Mur9LGgnWmNAvSBdDWaeNxq/23go7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82B2606A329
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so481039eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=wO3dUYfUTBDrmti44shvnGdfoE91i9oNGU1hqKYAwAQ2iXLYtfznJ0i/bH1rGx5oVh
         zpKit5RuZBnfJBY3mpbx0Y0yV5fFiqw7D22teE0YrwgIrl/ZUlxRz/hTmmLxGmX/mVTS
         vRXjiYFvdHWyli+FwG+hrDpnLKLVocnwaAs7Tq2F6chJZefnL5mG/zjeNQLi2Okfwxpd
         uudTwmIsPz1Ys0yqXCWdAdDc1r9gJR9Y+CgRZrkHijt84dN7C4lVgVzMGWfpEeDYWjyD
         ncM/KrWA3iQqIrgzDwna9tiqcsm+1LHCLxpR3yjG3vdYEHopeBVGkCgxHaUG5DL6Jlv1
         xUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=mLpYVx2y4U4sXnjiOAmSyZwcutBJ0OQg4HrDcQusAW+Sgy5n2ja95goES8U624cGZk
         ywVCm2kXBE3UtZmRdsLkoHJ1PZYsZs2Cdvw0uFEJ6wCnWtfqD4F9DLhLO5fAk10Xm2JY
         Sg5E0aQEB9kP8Z5z1rRmLBJlNNqBMobSBk5KvCP+rt2LEnrW6FZqE0S1HLWzYGXcUl1i
         LN7bAUugZvGXB3oKhORLqCDvyLswscCI37vTHW+NjOw1v3KGiS9uEU4vvOCiAz6eGmV8
         3HFoKI1C+oVFQxQhq6wi9PNHgtyf89MD7b1QIgqe4FGgJM7NY3gf1VyltJ4jM0dWJsTj
         GTDw==
X-Forwarded-Encrypted: i=1; AL+hErG+y9CbvdW7PxYKSPkFDkDZoX5R8tnHRLBikWdISMAkIyZJKkPM/HprMY5SJ07v2Zh0AKQqXgylNMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+sVj9095BWv143/3iaXLP8I5e2XQ8GAvlXHkg6T9VGiD74EBE
	wXlG01mhBrDKtApyhK9mBk9YLwOC/gszoKUGeq8J3jzmFAZiniAEvq4S
X-Gm-Gg: AZFdTZfgPgA2gXoJS0VuIJLpsz1Pi9FPsGHEOL5YTNdjT2I7cbPLn9NoNyS5qqwayXE
	Z4iROzrlJvrS95GDNiHtSM4OkLkukipXm2ngHsbLP00aO4um94dt9UpecT3j4h93tL7HzDKIfYJ
	JGhjk91fJ/rwCq7eW4wfkzLXVXoftLC/eh6vXH2YSCfcKcvL/mCZt/hT9QqKYq1rdHhWU/5t212
	flMXEu039OtXrI+Kj27kLtrTaWoFWwna+FysOpI3LMDi2JN4g3yT4w3p6Xqu5RGD2ZTE0dScz6e
	Y/sCE3F6+8AJQkQwGytYhBDcoaIEdsV+2z/WthPnfEaeTDvusIjX6POmyCS/BgdV6cutAwSi3aX
	lrCNSDk0n6wUuqHTKQzvB4FGNzMJR8w0ZOkSa8CaS7riao2pFQ/3NmB61RDfAfoEEApoqvYMr6b
	2H4k0TMjZn3b+xbivP2ZEulx54IuXbC5lF7yW/oHUQ20YNW/i7PsJN3LqSNp7KuBSeNGaW1L/H4
	5ryKfCBDtzYCxW3H6yiGy7qYm4b2NeZLo1yakbBArv3vU8ZmV4IRMiYg5e0Tr3bwkvCqA0uPDvk
	ByjqEhfUu2h85vOgDczcrvEGa/q0iufSKmVx2DdHXj+rjmy085OG25zBOP65zppyo1xMXRzQLbo
	hoOlExt/cfan1qa0NTmuoh9w4Gyj46cOjRCsSPNCLwQIu2lCp2PCUr1+yCsbnKp1Va4Q4MPz4zK
	RhLXC+AXDyzqkM3eQcmT0=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0

