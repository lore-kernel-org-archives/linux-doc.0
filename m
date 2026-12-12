Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069937;
	b=a1fk4/FOJpW/fPne+PnTOupt4QiZXLrNGQlvP7NQCbEt9so66E9YoofDNPUzWLrlsZR6
	 cnpeUljNubKq8oNzcIqqNtBouYRfcvpKy0KwnWq5qu6cFomgMfnRVixmWlqtVvQ+q/U5H
	 gdx/vrUeNmp08O54q5QaeYj0ix1AgzQ3Y+EwogsUc1I+2OxhW19OJMjzEqSJIAVRwzm51
	 kB4x+AzGqc0ltjpsug4v24wSzWeAAPCHLalgHa5MIYo1WTAJaAMGaZYBkI37AyU8xduZ+
	 Y/4G63xLeiG1SLDiKj2dMFllEiQg6b58maYjICxGlZUE2r7fFfBULpsDoxP2TWzzTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	b=YqI3LhkKRZ8zyllzKI9GSB9zwVASCZ1EEh7xYHFmdK1LKQoL1AsY6mc24QuqJsUSOQWG
	 +wAc+j2V4NBbHR6EHQLpI938Gv3nvGTZgNzQzTWuc5N3KSmAACUtZU4vNQgNNeHpga5yd
	 fPtRUZIh3AQ6WUFEJaZltIf320TQuIN9mOyHRWcEewhG5WBEn33FkLb+Rspe78M+s+0Qg
	 9QAAPzzHnI+MCcd4wj1RdI9Hb0EutlH8OV9zwtJWX2zAMVwsxDHi7/ntZ3IYXqtWFYv2e
	 3Ezoh+g6n1K7+s2Xx2t4U8TEezXtSBa4kBfPTFS+uF5kdlh+eN124uwk1Z596GEpH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv;
	arc=none smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A956A606A31D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A956A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1b6202bd026so143186c88.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=yL1y9zxvhrUKHtrrnBTAyQa6Xjo1UvhP8uxIObTbH8ZqJl+s6sSjSpo015CljHNHMc
         RuI7tw9VcXTM9jy5tUsjLVaf9QlQfXGDYlmbNvi97SzfxSi66JhkFqvj9DC7rfIDt/5T
         hQj3XcIrdr7BM0u/vMSaR7EEzWh84Nib2fwlIyL6SQjiDVWsJUbSp1psH8cXqpDqY9Bl
         iRH0p6MmwgW3g5bODQ0i7oe56xbTbrn95bmHfufPOCfY4XrzkGQGUFM1FoafpmO3CO7a
         ycskFAayQUBFuMUCtEeYFO2n5MOz3Pvfl49P+3l6P7kte+bhEVv7yXOWcGPF8VDpPTNZ
         aFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=Bx+97K4tX9+Nds6pntCyIUZX15IC1WhHo7bHkssgfKRMojR48dGh9MlE7LrKnkNg1T
         vFLGMSzvhua2f6IC4MivJ+nFHHeQt4fwl0vjQDlZ6S+lqLTQ3OMnBtAUypwvvuHMqBG8
         lDfw92bFiBClBLOlRG+j6NEt4MB0SPtx191xbd4n48FJR8IUtSyXGOzf/8GPjs9xME2K
         leye79zVwPi3Ys0EfspUOYK9yjPNmkKjulx0PP/7BNlWDlc/wxtT+Gz0sYZFLGKrJRYi
         k3OSDlSFAvZTYQKT0OiXRsdch9Y3w+mc3SWBW0xLuG/YvO2CPVliWZaOzwod7tCRIlWN
         jL/w==
X-Forwarded-Encrypted: i=1; AL+hErHFwZ5honhADE1zv9fXuVUWRBoqoecVAho60SKgwQpYmxHc/jZc+m03YXYALJ86DlFIaSyx5TIHNmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bhf4ov985TYqlKrTgLHUMGbhLE61gXaasQ32DZjNaRWiw7tg8
	Snh4o5zaFS5LhWWpmOOW9TLaz+4hVIX69Q+iHw5yh0sooRfcrCht2dfj
X-Gm-Gg: AZFdTZca18KsxX5rqSVRThkcHrZ3Z/70mjI+hiPtAcmt5E/MpScYpy4Vi4eYPS5viBc
	jrtPkKy7Jn3sWNTMynvUdGaitrH7O4akDFSz709TTIOKKgeBzaoDwjbHR9pNeHUHuwAd/MRrqUz
	CAnwjuJu0WtMdN3WfEfP2Pr05Eegm1ez6EbH+Szmj6JVDx8FYn/WwpVT9APi40JleBYw5oKJ4GG
	DkA9Ql49u6dy8ta5m/5uABP2lOZvWBmLYF1SyyEz59aIud2qCS8VUKpJqgPV1ECXUYBYdQi3IeC
	qFwtqQraDq3FPM54godVThm/u7KJk/P6SPijlmJp+uKLRT0So+ECsponfgFr3y/Gj6W2zfGLzmo
	SjbwsbdPxsVU06ogsEmHvqnmJ3+WLjWxoKdn+ArydR5noJKJWOFm9pYSOtGFot5QTkzYPmlZSFV
	cAWYGmD8DCaKKBYfXTbDiem7a+BUa5zNwBCkSdUQ7H0rtW8qafdAu3WDDLNUzTtVW/1/tAEmYDM
	E8WokvvbcHKci5GdbY8U+0RxXFyKj0tyolSugClZoBq2kCQADmBUDAXvCL+oN0oNxDpJAbLmSKv
	QX+JX6DJZ9B477K7a0jKIbCNQbqXlZr6FIb1iH6flapHSOPnG8HOypcTzOg5zRQcPYcWNDJ9X3e
	Tz+Td48RpmamjHQcjq61Jzqh7ON7e/AxAO+tUM2kTGJ3lixF3OGkgOqX+rT4oXsRXpZjswrMk8f
	+6NjY0thAL+A73JR/qmUk=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0

