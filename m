Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069787;
	b=QZUA77BYC3Dy6mTUpNwRSUSqxVKqWj63jMWKTzDnb3noChXlSqy2QG+tteP5mZcnrcXn
	 gSxzzHVaKaBE/ysw8Atbvf9y4BL5qsSwEtHOCpJRk05IQDKEQWMeGTqC2nPEPu5GH3UB0
	 hvRooB54WFt4LDesJTAD9FFYw9Y3aIExR+xLiMzxHla3KCAYviW0n774LBBNA60BIN1RL
	 xKP+dNyrK7R/zq9K4w6CcPVB/nc4KRh7ybZioigr8LUkvb4Z+pwwdtFXNIovJXxf8w+c6
	 +Pd7PY+u7c4Jt6nufntbj7pqMe36qEuRTvW36PH8N+hvhMoN8ptwlSF7C7qlxtOIA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
	b=n1/u8oB2OtePYJ2DEc8xWJkssr0HlqNlqSlYnEc7WDDeFWYlqTLuKsnvLBv/1+ooK4GY
	 Gzw2mIHezew8YX51hvdrdisa/rawYGaubO0DIIM/PENL2kU6Iurjl8XqeolNBNEGc9RKj
	 yB2Eok7jW5Y6ub0ks17keRDZLRpjUHNaWiBdv4LFYxu3qDr5Io67Yil3Qey6FD2n4H0Ov
	 uA9A5ZQlqoVd7wbKI3C7qmc78NIIYPXRjTWyKZymNXzRxpvfO6WxP9XWKJAfUFES74SJL
	 5CEO/a94bJJmRUDd9y6vxAa3KIyZbT+t/Ncmwa5V/nMg5O+LyyPMYykD2YaNZnfsbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAfbM92u;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B41606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAfbM92u
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so381874eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069785; x=1797674585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
        b=PAfbM92uU2qOXUSpokPZnq61AH6S7vFHqlt2k1X7KhNrnw0eiN0XjO5uI38UXSgJTy
         qBp02eMdqzc8VDNSQyACl2oeRauZybs6F3zBztAO9sLOTMJ2D1WpK0EMZiUoV6cZqfe1
         qE0h1VXZX59+loxlK2ni6RH3mzDaGbD3joYFhXS8gh2heo16I8CcJzYc9lSAYLeus9qd
         q09S1fddYR9E/zFbcV2awAakW6/+eLfmf9YYozgDIt+iaU8T60ppaiRRD/gq1XlzgPsM
         otURUN6ULqFAs8A89OZAEXpL+UcrXTKrXl9ZHMo8uzn2LkxGqpXMOcgS/NtZ3Nhe9gl4
         +/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069785; x=1797674585;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
        b=HP8hTSXMx0dB68OobOECFV/2dlNphr2PO5z6GheglpPh7RrugXqLvmhITs2PKB2RVr
         bAgqXIDJ8b/3kwqZT9Z6PzauqLsUHe1OmRJCRCU4NC5wPvsMue4ZWJvStywIAPr98Ihh
         0hXn35HBZCEAx03FDQQ1so7EgOTgEkGt/sI5b3qo3Gbl6EL3K+MyQ08eLR00/tc5z05+
         q3FX8FiMhixsaQD+4LGdXJzhAoyAtB/je99ympJypoPyGz4hS+A56LlB2s17ZIag+PaC
         x7/QSYX7CnqEaIcT2kGoqthtZ7EoKuYMGw4ovltMGlmzrgTSpYlxYl0U9woHvGzLQuw8
         r56Q==
X-Forwarded-Encrypted: i=1; AL+hErHxBM74Gq6jOsmNZdxVyLNEWq8WucAFron9D2BluWqSpPARPqcJnVsLGlYbiW0bBrIuM2ijR/StCCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AhzhoC3WYC1VOzjVRv/AgvqgFKDfyGkplNoDldjt7ZyIHQXW8
	WpiKRvaNK2mao8xKWFWRSRNESC5W1RLUeQpVtHHIRreoPZE5WDM39YMS
X-Gm-Gg: AZFdTZcPg2QME82uFDVJ4lehfyWxjFB7ySoa1RHFOWGRPBuf5u1lCXTIQRwDIKIBAEg
	OqW2Vi7urcrbjz4wukrNvYHoUsxzqQK+L+v+GR5t3+9j7O2Bg4afFYyuOCTXLzTCa0n1vqQYeGA
	oJagewydyTolfgeSpxQbZXtbz/x8u7cy/cjJS+U8DzoRrGq3D3wB6h6ltTYojuV4InSGQZEhNsA
	DXIahoeUwTKw2FcocgbUggRGTCHeuPToz4a8gYYrvBTKPKm9iPiB1iCqs0g4O9ZoEXL2yR2DkOG
	dfTlqh44S+3EyuBpQimxeyLgOSzLsmVBNbLQFbfsZUE8XR1cGb/QM9lxPjIw894BYyzDOlFeQas
	gpZHgYB+IFDhR93qCBXIKFLocCuxsAPVSb3rV9Ze7Pl/9nyzBtvlUd4XQpiRadkfUM0denRnGUN
	PcpjJPXVMzfTYrR8Z3fVaoA9VNt9obhP7W/jw41XdSETLpkrpnr2YwbZHu3UVsIPONEFRoTViDS
	3087F8JnAOCfxjlsH7oRxsQvrcWmLGlOKfqJPdS9Wh+VO0Vn42uJCFmtiMOdx5qV3Go4A7hL0l3
	TBVmDYZUlR3q5RIKfPD9Lc3dcTHrwBZelZliIa0cLnWcaVQhzbzYfoRFE5EWZGwjU8CmgDG1aT8
	lizewvEsuzeCc1tYrPpgywf8oXOTOT0x4sDfpGQpp5HehnEhcgO722qy192XaOBYmk9MgD9htvr
	bthCuG6NLdcPqg4Zmza5o=
X-Received: by 2002:a05:7022:7f0f:b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b621bc9950mr918557c88.33.1797069784851;
        Sat, 12 Dec 2026 02:03:04 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:04 -0800 (PST)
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
Subject: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
Date: Sat, 12 Dec 2026 02:02:05 -0800
Message-ID: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

Numerous sound drivers contain gameport support code, and the kernel
also contains input drivers for many gameport joysticks. There are also
a few standalone gameport drivers that are not coupled to a sound
driver. This adds up to almost 10,000 lines of code that likely sees
almost no use in the real world.

Reduce future maintenance workload and eliminate this dead weight by
removing all gameport drivers, documentation, and support code from the
kernel.

Ethan Nelson-Moore (30):
  ALSA: ad1889: remove gameport reference in to-do list
  ALSA: als300: remove gameport reference in to-do list
  ALSA: als4000: remove gameport support
  ALSA: au88x0: remove gameport support
  ALSA: azt3328: remove gameport support
  ALSA: cmi8328: remove gameport support
  ALSA: cmipci: remove gameport support
  ALSA: cs4281: remove gameport support
  ALSA: cs46xx: remove gameport support
  ALSA: emu10k1: remove gameport support
  ALSA: ens1370: remove gameport support
  ALSA: es1688: remove gameport support
  ALSA: es18xx: remove gameport support
  ALSA: es1938: remove gameport support
  ALSA: es1968: remove gameport support
  ALSA: galaxy: explain retained gameport-related code
  ALSA: gus: remove gameport support
  ALSA: intel8x0: remove gameport reference from documentation
  ALSA: msnd-classic: remove gameport support
  ALSA: riptide: remove gameport support
  ALSA: sc6000: remove gameport support
  ALSA: sonicvibes: remove gameport support
  ALSA: sscape: remove gameport support
  ALSA: trident: remove gameport support
  ALSA: via82xx: remove gameport support
  ALSA: ymfpci: remove gameport support
  ALSA: remove gameport-related code from <sound/core.h>
  Input: remove all drivers for gameport joysticks
  Input: remove all standalone gameport drivers
  Input: remove gameport framework

 .../admin-guide/kernel-parameters.txt         |   8 -
 Documentation/input/gameport-programming.rst  | 233 -----
 Documentation/input/input_kapi.rst            |   1 -
 Documentation/input/joydev/joystick.rst       | 291 +-----
 Documentation/sound/alsa-configuration.rst    |  48 +-
 Documentation/sound/cards/cmipci.rst          |   8 +-
 Documentation/sound/cards/index.rst           |   1 -
 Documentation/sound/cards/joystick.rst        |  91 --
 Documentation/sound/cards/multisound.sh       |  28 +-
 MAINTAINERS                                   |   1 -
 arch/mips/configs/mtx1_defconfig              |   5 -
 arch/powerpc/configs/ppc6xx_defconfig         |   4 -
 drivers/Makefile                              |   1 -
 drivers/input/Kconfig                         |   2 -
 drivers/input/gameport/Kconfig                |  67 --
 drivers/input/gameport/Makefile               |  12 -
 drivers/input/gameport/emu10k1-gp.c           | 108 ---
 drivers/input/gameport/fm801-gp.c             | 144 ---
 drivers/input/gameport/gameport.c             | 887 ------------------
 drivers/input/gameport/lightning.c            | 322 -------
 drivers/input/gameport/ns558.c                | 267 ------
 drivers/input/joystick/Kconfig                | 128 ---
 drivers/input/joystick/Makefile               |  12 -
 drivers/input/joystick/a3d.c                  | 396 --------
 drivers/input/joystick/adi.c                  | 548 -----------
 drivers/input/joystick/analog.c               | 705 --------------
 drivers/input/joystick/cobra.c                | 244 -----
 drivers/input/joystick/gf2k.c                 | 358 -------
 drivers/input/joystick/grip.c                 | 408 --------
 drivers/input/joystick/grip_mp.c              | 691 --------------
 drivers/input/joystick/guillemot.c            | 264 ------
 drivers/input/joystick/interact.c             | 294 ------
 drivers/input/joystick/joydump.c              | 142 ---
 drivers/input/joystick/sidewinder.c           | 810 ----------------
 drivers/input/joystick/tmdc.c                 | 420 ---------
 include/linux/gameport.h                      | 209 -----
 include/sound/core.h                          |   7 -
 include/sound/gus.h                           |   1 -
 .../tests/unsigned_lesser_than_zero.cocci     |   2 +-
 sound/isa/cmi8328.c                           |  48 +-
 sound/isa/es1688/es1688_lib.c                 |   8 +-
 sound/isa/es18xx.c                            |   3 +-
 sound/isa/galaxy/galaxy.c                     |   6 +
 sound/isa/gus/gus_main.c                      |  50 -
 sound/isa/gus/gus_reset.c                     |  10 +-
 sound/isa/gus/gusclassic.c                    |   6 -
 sound/isa/gus/gusextreme.c                    |   6 -
 sound/isa/gus/gusmax.c                        |   5 -
 sound/isa/gus/interwave.c                     |   5 -
 sound/isa/msnd/msnd_pinnacle.c                |  16 -
 sound/isa/sc6000.c                            |  10 +-
 sound/isa/sscape.c                            |  10 +-
 sound/pci/Kconfig                             |   4 +-
 sound/pci/ad1889.c                            |   1 -
 sound/pci/als300.c                            |   1 -
 sound/pci/als4000.c                           |  93 +-
 sound/pci/au88x0/au8810.c                     |   1 -
 sound/pci/au88x0/au8820.c                     |   1 -
 sound/pci/au88x0/au8830.c                     |   1 -
 sound/pci/au88x0/au88x0.c                     |   3 -
 sound/pci/au88x0/au88x0.h                     |   5 -
 sound/pci/au88x0/au88x0_game.c                | 121 ---
 sound/pci/azt3328.c                           | 277 +-----
 sound/pci/cmipci.c                            |  84 +-
 sound/pci/cs4281.c                            | 114 ---
 sound/pci/cs46xx/cs46xx.c                     |   2 -
 sound/pci/cs46xx/cs46xx.h                     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c                 | 106 ---
 sound/pci/emu10k1/emu10k1_main.c              |  14 +-
 sound/pci/ens1370.c                           | 133 ---
 sound/pci/es1938.c                            |  52 +-
 sound/pci/es1968.c                            |  68 --
 sound/pci/riptide/riptide.c                   | 136 +--
 sound/pci/sonicvibes.c                        |  58 --
 sound/pci/trident/trident.c                   |   2 -
 sound/pci/trident/trident.h                   |   3 -
 sound/pci/trident/trident_main.c              | 103 --
 sound/pci/via82xx.c                           |  76 --
 sound/pci/ymfpci/ymfpci.c                     | 104 --
 sound/pci/ymfpci/ymfpci.h                     |  13 -
 sound/pci/ymfpci/ymfpci_main.c                |   2 -
 81 files changed, 56 insertions(+), 9876 deletions(-)
 delete mode 100644 Documentation/input/gameport-programming.rst
 delete mode 100644 Documentation/sound/cards/joystick.rst
 delete mode 100644 drivers/input/gameport/Kconfig
 delete mode 100644 drivers/input/gameport/Makefile
 delete mode 100644 drivers/input/gameport/emu10k1-gp.c
 delete mode 100644 drivers/input/gameport/fm801-gp.c
 delete mode 100644 drivers/input/gameport/gameport.c
 delete mode 100644 drivers/input/gameport/lightning.c
 delete mode 100644 drivers/input/gameport/ns558.c
 delete mode 100644 drivers/input/joystick/a3d.c
 delete mode 100644 drivers/input/joystick/adi.c
 delete mode 100644 drivers/input/joystick/analog.c
 delete mode 100644 drivers/input/joystick/cobra.c
 delete mode 100644 drivers/input/joystick/gf2k.c
 delete mode 100644 drivers/input/joystick/grip.c
 delete mode 100644 drivers/input/joystick/grip_mp.c
 delete mode 100644 drivers/input/joystick/guillemot.c
 delete mode 100644 drivers/input/joystick/interact.c
 delete mode 100644 drivers/input/joystick/joydump.c
 delete mode 100644 drivers/input/joystick/sidewinder.c
 delete mode 100644 drivers/input/joystick/tmdc.c
 delete mode 100644 include/linux/gameport.h
 delete mode 100644 sound/pci/au88x0/au88x0_game.c

-- 
2.43.0

