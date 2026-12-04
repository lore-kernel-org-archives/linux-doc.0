Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392009;
	b=G2X/LCrZeIUu57VCCXnxZK9n9fixB66Y45vGWXzhrpi9TOHpauWuBKN+MlyUXjl6yOMM
	 6P+KfRK+rEmk6OZyQNp+6sWp36bBzMe4QIwJzn8kOEO9NICXB7/lcLBaGUSsUtA8BTd+9
	 6Pmlaf1eJ9pr1jq50BI1F3G8weK+6sBbPUp2OUsTDoVFd6le1CxiXTA2m/Qq1+i5r7mxj
	 KwcnlaU5vRDbevX2inJoL0LQtmN5AOUFaKvEysF0xS3SxwEpjh2lQVk0mdY5vI6+cOG2n
	 J4NIa1yqH0cSiO+Y/5zGNq+QLcD61ia6C71iZAIusLwyNMSKhrblQKyEvdVE/CdebvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392009;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=NxtHBD5vB+Jc2va4h/1TbjR3m2CZWs30UI2XkUEaZMY=;
	b=b0LvJehnaqlX38u1xWvUNJVyReUG+c33d9T0l5UIn+IVSyjSCqV1wMFb0IqS4KhWXf9x
	 kdyIfub42qTswnFUL/4qC2vmmRCbx09Q3ptM5lZVTSmcw/Q1d7PN3FzJ9wUUEq6bBNIQw
	 uWmt4F12INLs+nlZ29FHsR/ZDfYxP5GsXIyUlsaWz+T6Dht9/dieTVsGHwTlZrcdfGduT
	 +zoxGHmxMXzHJXWiwNu/Qrr3sM2WOyheoeHfjoR7rFto/B6BJF8ckYpiCkJxTO2KCVxCh
	 wljOcMobSZJeOKVnjkacrRFEEIVO9D7Hj4OAGea5MoDaL5TYUhnxnFotOGijZ9t6/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rxTW+wBa;
	arc=none smtp.remote-ip=91.218.175.202
Received: from mta0.migadu.com (out-202.mta0.migadu.com [91.218.175.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E73606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rxTW+wBa
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=64BPWN1H3LGt09Ri060gtDWWaBxMOTfN2DWF9mbCSpo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796392006; v=1; x=1796996806;
 b=rxTW+wBaziV51kh6GNfUs8rpMxm6OCT0hAq5o5XK76aDJ9bcCoP4/2I6gdjWsoleVNLpCV0H
 rZUmEpUoaWfoI0rgFIRprywI5ceLgIsS0l6v1mbkg5uqC80ZC6mg8W+afgo4JTTFgG/YZgwkVtC
 UdRNBozNOV9BLIz6xoDP8DIfI/wyS8YdGSx8AD+83Y/RCT/YC6EBxJFoGuQWt8MxcuhCEqdSHN0
 +zzDKeq+pwt4l6O9uOW9rF/JCK7Y7c1f6lyQPJ3ye0MLz1LGDznIUsnZv7predPVUPVBahlrS0y
 74nA9I70hPYDElmRf8zoLDXr4+FdDR1tgftrc9ATK9Pbg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b822d54d4fdf7ec3;
	Fri, 04 Dec 2026 13:46:45 +0000
X-Mizu-Trace-ID: b822d54d4fdf7ec3
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 21:46:38 +0800
From: Weijie Yuan <wy@wyuan.org>
To: linux-doc@vger.kernel.org
Cc: Alex Shi <alexs@kernel.org>, Dongliang Mu <dzm91@hust.edu.cn>,
	Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Subject: What's cooking in Chinese docs (Dec 2026, #01)
Message-ID: <axLEPpZ86clPDNYX@wyuan.org>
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

Here are the topics for Chinese docs waiting to be merged.

Copies of the source code to Chinese documentation development tree live
in here:

    git://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git
    https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git
    https://kernel.googlesource.com/pub/scm/linux/kernel/git/alexs/linux.git

Mirrors:

    https://mirrors.hust.edu.cn/git/kernel-doc-zh.git
    https://mirror.nju.edu.cn/git/kernel-doc-zh.git (experimental)

Please report any mirror instability to linux-doc@vger.kernel.org

-------------------------------------------------------------------
[Cooking]

* Yikun Wei 2026-11-30
  [PATCH v3 0/4] docs/zh_CN: Add four process translations
  [PATCH v3 1/4] docs/zh_CN: Add contribution maturity model translation
  [PATCH v3 2/4] docs/zh_CN: Add deprecated translation
  [PATCH v3 3/4] docs/zh_CN: Add backporting translation
  [PATCH v3 4/4] docs/zh_CN: Add botching-up-ioctls translation

  Waiting for response.
  cf. <aa3ddacc-8951-4583-8cdb-8b8f3c13ecfb@gmail.com>
  source: <20261130103148.3774-1-YikunWei@126.com>


* Zixin Wang 2026-11-28
  [PATCH v3] docs/zh_CN: Add core-api/irq managed_irq Chinese translation

  Reviewed by Dongliang Mu.
  source: <20261128091723.983803-1-w1355457260@gmail.com>


* Xiongwei Song 2026-11-26
  [PATCH v3 0/2] Add RCU docs Chinese translation
  [PATCH v3 1/2] docs/zh_CN: Add RCU/index.rst translation
  [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation

  Needs review.
  source: <20261126132802.6627-1-xiongwei.song@linux.dev>


* Chen-Yu Yeh 2026-11-23
  [PATCH v2 00/25] docs/zh_TW: process: resync translations with the English originals
  [PATCH v2 01/25] docs/zh_TW: process: sync 1.Intro.rst with the English original
  [PATCH v2 02/25] docs/zh_TW: process: sync 2.Process.rst with the English original
  [PATCH v2 03/25] docs/zh_TW: process: sync 4.Coding.rst with the English original
  [PATCH v2 04/25] docs/zh_TW: process: sync 5.Posting.rst with the English original
  [PATCH v2 05/25] docs/zh_TW: process: sync 6.Followthrough.rst with the English original
  [PATCH v2 06/25] docs/zh_TW: process: sync 7.AdvancedTopics.rst with the English original
  [PATCH v2 07/25] docs/zh_TW: process: sync 8.Conclusion.rst with the English original
  [PATCH v2 08/25] docs/zh_TW: process: sync code-of-conduct-interpretation.rst with the English original
  [PATCH v2 09/25] docs/zh_TW: process: sync code-of-conduct.rst with the English original
  [PATCH v2 10/25] docs/zh_TW: process: sync gdb-kernel-debugging.rst with the English original
  [PATCH v2 11/25] docs/zh_TW: process: sync development-process.rst with the English original
  [PATCH v2 12/25] docs/zh_TW: process: sync email-clients.rst with the English original
  [PATCH v2 13/25] docs/zh_TW: process: sync kernel-driver-statement.rst with the English original
  [PATCH v2 14/25] docs/zh_TW: process: sync kernel-enforcement-statement.rst with the English original
  [PATCH v2 15/25] docs/zh_TW: process: sync management-style.rst with the English original
  [PATCH v2 16/25] docs/zh_TW: process: sync security-bugs.rst with the English original
  [PATCH v2 17/25] docs/zh_TW: process: sync volatile-considered-harmful.rst with the English original
  [PATCH v2 18/25] docs/zh_TW: process: sync 3.Early-stage.rst with the English original
  [PATCH v2 19/25] docs/zh_TW: process: sync coding-style.rst with the English original
  [PATCH v2 20/25] docs/zh_TW: process: sync embargoed-hardware-issues.rst with the English original
  [PATCH v2 21/25] docs/zh_TW: process: sync howto.rst with the English original
  [PATCH v2 22/25] docs/zh_TW: process: sync license-rules.rst with the English original
  [PATCH v2 23/25] docs/zh_TW: process: sync stable-api-nonsense.rst with the English original
  [PATCH v2 24/25] docs/zh_TW: process: sync submit-checklist.rst with the English original
  [PATCH v2 25/25] docs/zh_TW: process: sync submitting-patches.rst with the English original

  Waiting for response.
  source: <20261123110217.170025-1-chenyou910331@gmail.com>


* Chen-Yu Yeh 2026-11-23
  [PATCH v2 00/13] docs/zh_TW: process: add translations of 13 documents
  [PATCH v2 01/13] docs/zh_TW: process: add researcher-guidelines.rst translation
  [PATCH v2 02/13] docs/zh_TW: process: add cve.rst translation
  [PATCH v2 03/13] docs/zh_TW: process: add applying-patches.rst translation
  [PATCH v2 04/13] docs/zh_TW: process: add maintainer-pgp-guide.rst translation
  [PATCH v2 05/13] docs/zh_TW: process: add changes.rst translation
  [PATCH v2 06/13] docs/zh_TW: process: add handling-regressions.rst translation
  [PATCH v2 07/13] docs/zh_TW: process: add deprecated.rst translation
  [PATCH v2 08/13] docs/zh_TW: process: add kernel-docs.rst translation
  [PATCH v2 09/13] docs/zh_TW: process: add maintainer-handbooks.rst translation
  [PATCH v2 10/13] docs/zh_TW: process: add contribution-maturity-model.rst translation
  [PATCH v2 11/13] docs/zh_TW: process: add conclave.rst translation
  [PATCH v2 12/13] docs/zh_TW: process: add threat-model.rst translation
  [PATCH v2 13/13] docs/zh_TW: process: add maintainers.rst translation

  Waiting for response.
  source: <20261123110637.172045-1-chenyou910331@gmail.com>


* Yaoze Wang 2026-11-15
  [PATCH] docs/zh_CN: Add i3c Chinese translation

  Needs review.
  source: <20261115034307.15-1-wangyaoze999@gmail.com>


* Yan Zhu 2026-11-15
  [PATCH 00/10] <cover.1781105672.git.zhuyan2015@qq.com>
   # Msgid of 00/10 is changed
  [PATCH 00/10] docs/zh_CN: add LSM admin-guide Chinese translation
                https://lore.kernel.org/linux-doc/tencent_5E314704B7770A972FCB82AC81BB91A39307@qq.com/
  [PATCH 01/10] docs/zh_CN: add LSM/index Chinese translation
  [PATCH 02/10] docs/zh_CN: add LSM/apparmor Chinese translation
  [PATCH 03/10] docs/zh_CN: add LSM/LoadPin Chinese translation
  [PATCH 04/10] docs/zh_CN: add LSM/SELinux Chinese translation
  [PATCH 05/10] docs/zh_CN: add LSM/Smack Chinese translation
  [PATCH 06/10] docs/zh_CN: add LSM/tomoyo Chinese translation
  [PATCH 07/10] docs/zh_CN: add LSM/Yama Chinese translation
  [PATCH 08/10] docs/zh_CN: add LSM/SafeSetID Chinese translation
  [PATCH 09/10] docs/zh_CN: add LSM/ipe Chinese translation
  [PATCH 10/10] docs/zh_CN: add LSM/landlock Chinese translation

  This series should be marked as v2 while it didn't,
  and the thread is broken.

  Waiting for response. && Expecting a reroll.
  cf. <axKPO99n2n4Y6XxS@wyuan.org>
  source: <tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com> # 01/10

* Jiaming Ouyang 2026-10-28
  [PATCH v4] docs/zh_CN: add Chinese translation for usb/ohci.rst

  Expecting a reroll.
  cf. <fcabf691-cca4-477d-b387-e50467a41408@hust.edu.cn>
  source: <20261028072643.32250-1-jiamingouyang13@gmail.com>


* Yikun Wei 2026-10-20
  [PATCH v3 0/5] docs/zh_CN: add fault-injection Chinese translations
  [PATCH v3 1/5] docs/zh_CN: add fault-injection index Chinese translation
  [PATCH v3 2/5] docs/zh_CN: add fault-injection Chinese translation
  [PATCH v3 3/5] docs/zh_CN: add notifier-error-inject Chinese translation
  [PATCH v3 4/5] docs/zh_CN: add nvme-fault-injection Chinese translation
  [PATCH v3 5/5] docs/zh_CN: add provoke-crashes

  Expecting a reroll. (thread broken)
  cf. <6baba360-6ee2-4195-91e4-d22c97d3c146@hust.edu.cn>
  source: <SI2PPFCA6543649A166AABA54D11A931F7DDD672@SI2PPFCA6543649.apcprd04.prod.outlook.com>

-----------------------------------------------------------------------
[Graduated to 'docs-next']

* Pavee Zheng 2026-12-04
  [PATCH v3] docs/zh_CN: sync process/cve.rst with upstream

  Applied.
  source: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>


* Weijie Yuan 2026-11-30
  [PATCH v4 0/2] docs/zh_CN: cleanup headers
  [PATCH v4 1/2] docs/zh_CN: remove translator-related headers
  [PATCH v4 2/2] docs/zh_CN: remove Translator field in header template

  Applied.
  source: <20261130092246.922704000@wyuan.org>


* Dongliang Mu 2026-11-08
  [PATCH] docs/zh_CN: add clang-format guide translation

  Applied.
  source: <20261108070826.2000511-1-dzm91@hust.edu.cn>


* Dongliang Mu 2026-11-28
  [PATCH v4 0/9] docs/zh_CN: align translation paths and update guides
  [PATCH v4 1/9] docs/zh_CN: update admin-guide/index.rst translation
  [PATCH v4 2/9] docs/zh_CN: update admin-guide/README.rst translation
  [PATCH v4 3/9] docs/zh_CN: add media administrator guide translations
  [PATCH v4 4/9] docs/zh_CN: reorganize process debugging guides
  [PATCH v4 5/9] docs/zh_CN: update magic-number to match upstream
  [PATCH v4 6/9] docs/zh_CN: reorganize media driver API translations
  [PATCH v4 7/9] docs/zh_CN: move GFS2 translations into filesystems/gfs2
  [PATCH v4 8/9] docs/zh_CN: update networking/xfrm/xfrm_proc.rst translation
  [PATCH v4 9/9] docs/zh_CN: remove stale Original fields from SCSI and IPE translations

  Applied.
  source: <20261128064916.3481435-1-dzm91@hust.edu.cn>


* Weijie Yuan 2026-11-09
  [PATCH v3 0/2] docs/zh_CN: update maintainer/configure-git.rst
  [PATCH v3 1/2] docs/zh_CN: sync maintainer/configure-git with upstream
  [PATCH v3 2/2] docs/zh_CN: improve maintainer/pull-requests translation

  Applied.
  source: <20261109-configure-git-v3-0-d7807bb8e8c7@wyuan.org>


* Dongliang Mu 2026-11-09
  [PATCH v2 0/4] docs/zh_CN: translate AI-related process guides
  [PATCH v2 1/4] docs/zh_CN: translate coding-assistants.rst
  [PATCH v2 2/4] docs/zh_CN: translate generated-content.rst
  [PATCH v2 3/4] docs/zh_CN: translate threat-model.rst
  [PATCH v2 4/4] docs/zh_CN: link AI guide to translated documents

  Applied.
  source: <cover.1794197977.git.dzm91@hust.edu.cn>


* Jiandong Qiu 2026-10-29
  [PATCH v4 0/2] docs/zh_CN: update translation of doc-guide/sphinx.rst
  [PATCH v4 1/2] docs/zh_CN: add process/changes.rst translation
  [PATCH v4 2/2] docs/zh_CN: update sphinx.rst translation

  Applied.
  source: <cover.1793279600.git.qiujiandong1998@gmail.com>


* Weijie Yuan 2026-08-23
  [PATCH v2 0/5] Update maintainer-pgp-guide.rst Chinese translation
  [PATCH v2 1/5] docs/zh_CN: update maintainer-pgp-guide translation
  [PATCH v2 2/5] docs/zh_CN: clarify free Nitrokey requirements
  [PATCH v2 3/5] docs/zh_CN: update maintainer-pgp-guide kernel.org link
  [PATCH v2 4/5] docs/zh_CN: add kernel.org trust repository reference
  [PATCH v2 5/5] docs/zh_CN: remove empty proofreader field from maintainer PGP guide

  Applied.
  source: <20260823-maintainer-pgp-guide-v2-0-bea33b2ece54@wyuan.org>


* Weijie Yuan 2026-10-30
  [PATCH v2] docs/zh_TW: drop unused enforcement statement label

  Applied.
  source: <auQwssHcQiM09SDd@wyuan.org>


* Chen-Yu Yeh 2026-09-29
  [PATCH 0/3] docs/zh_TW: mark translations that are not kept in sync
  [PATCH 1/3] docs/zh_TW: add a notice for translations not kept in sync
  [PATCH 2/3] docs/zh_TW: mark translations outside the maintained set
  [PATCH 3/3] docs/zh_TW: link filesystems/ and cpu-freq/ from the index

  Applied.
  source: <20260929131142.266819-1-chenyou910331@gmail.com>


* Chen-Yu Yeh 2026-09-29
  [PATCH] docs/zh_TW: remove the unreachable plain-text translations Chen-Yu Yeh

  Applied.
  source: <20260929131109.266535-1-chenyou910331@gmail.com>


* Chen-Yu Yeh 2026-09-29
  [PATCH 0/4] docs/zh_TW: relocate translations to follow the English layout
  [PATCH 1/4] docs/zh_TW: move security-bugs to process/
  [PATCH 2/4] docs/zh_TW: move magic-number to staging/
  [PATCH 3/4] docs/zh_TW: move gdb-kernel-debugging to process/debugging/
  [PATCH 4/4] docs/zh_TW: add missing :Original: fields

  Applied.
  source: <20260929131020.266120-1-chenyou910331@gmail.com>


* Chen-Yu Yeh 2026-09-29
  [PATCH v2 0/7] docs/zh_TW: remove duplicated maintainer contact information
  [PATCH v2 1/7] docs/zh_TW: process: remove maintainer contact information
  [PATCH v2 2/7] docs/zh_TW: admin-guide: remove maintainer contact information
  [PATCH v2 3/7] docs/zh_TW: arch: remove maintainer contact information
  [PATCH v2 4/7] docs/zh_TW: dev-tools: remove maintainer contact information
  [PATCH v2 5/7] docs/zh_TW: filesystems: remove maintainer contact information
  [PATCH v2 6/7] docs/zh_TW: cpu-freq: remove maintainer contact information
  [PATCH v2 7/7] docs/zh_TW: remove the last maintainer contact references

  Applied.
  source: <20260929115956.229610-1-chenyou910331@gmail.com>

-----------------------------------------------------------------------
[Discarded]

* Yao Yiqi 2026-10-22
  [PATCH] docs/zh_CN: fix typos in admin-guide/README

  Too small typo fix may cause conflicts with other patches.
  So, not worth to apply.
  source: <20261022135949.361566-1-yyaqia@gmail.com>
