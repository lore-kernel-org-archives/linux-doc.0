Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102289;
	b=S25HiPhe3PDVcowMv0bfUlfGe8t9TTx8PJhdB9EDtEy1fI1FF+PrIC7YLy0CXhxVVSCg
	 hkzgeszdv8XNNfMAz7IHFWoaJo0NptcrhSZSQxnDTMgQbpigO5k7pZeOXOgsRHPVmFavk
	 3jspQfGPjb0FNF+kpAzVUa+x0sa8g2DOqKvClSHAq+4mHKg89dQXVpXkakh0dxU/AGD3h
	 S0YkmO5uIEYpgVdIggPyK+0lwEMWPUCWNFk0T4SSuApzF5viI4pQch9gwcth2lZ2dC1/v
	 yheCB4bG5A1ohhzbT6GQjIoI7v6+9ajRqIvHvs9Ba9iInOHbmfZci9W1TLCoFiqnBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102289;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=mKSyuEUMqTlJF9A5Vr6ESDsWhUY0HISbASoQOqUGbNA=;
	b=qiztC0t5QFGjue1SthKGAMvUYUanODXExOLSco7/GrpfPPwizvIaqmasyAIaKlnO6bdM
	 dIe8c35ExsC9fa6rgMIwyDCRiHS/9A9hO7TIZbpSEFNbSwPrepXEkbEFPAElQwLyV61Yu
	 5kyrgFm9kh3mDCikRhpgIEn1/FByuPu/0NewX8QrCJti2hOOdpOD1ZFozbvMOgPxQCEJb
	 cJznF5eJv2ZodDMC1lt/U/xCoR53Lrartzmi0uH4BQB9fqwFgUfED2sZ1rhvgpYHIa2KZ
	 gtKDroK1cVB3F4qmAaeSDbeGwrFYNd8SGVU2nzcabFxgR+GHzX4IgeA44IHB3x238ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ODrU5CwG;
	arc=none smtp.remote-ip=91.218.175.229
Received: from out-229.mta0.migadu.com (out-229.mta0.migadu.com [91.218.175.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E086F606A31F
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 08:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E086F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ODrU5CwG
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gFkCfCpj2k6tlopnlIJVGZriIsH4hu4QVWNw3JHKHfI=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798102285; v=1; x=1798707085;
 b=ODrU5CwG1bZmZaGb+78SR4IKT2xiyvTKjffcLG6jAZ4QY9jllkfyvZ5c2MQBWM3EXIJJetny
 LnvGFsTxkmZbayzeLbMhBAm5Mb8YPCa5K5dZrwzL95DYUKWhMRD9z5NDLPU3qkmtSjIeaHg7Fjs
 auEmTqs0htT5/I+eyzJ+tU+0MecaYTXu2V/iI2EhaTv3PxABMEF1EqgOeCa11A1MGdFqV++dKIj
 /9CTl/LkXGU2nFD0hn4bfrnKBjRqcJFyuwhFqvamr2q2z4wM9x95BVXkGTArnF+cPe+8uYU671/
 K8mWHvJA298KSGHWFmegrq0GG6MmUF/oglN2y1G9XRLHg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 13240805d6e8afd6;
	Thu, 24 Dec 2026 08:51:25 +0000
X-Mizu-Trace-ID: 13240805d6e8afd6
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 16:51:16 +0800
From: Weijie Yuan <wy@wyuan.org>
To: linux-doc@vger.kernel.org
Cc: Alex Shi <alexs@kernel.org>, Dongliang Mu <dzm91@hust.edu.cn>,
	Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Subject: What's cooking in Chinese docs (Dec 2026, #02)
Message-ID: <ayzdBPxpY47UYPM0@wyuan.org>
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

Happy holidays!

-------------------------------------------------------------------
[Cooking]

* Chenjia Lv 2026-12-23
  [PATCH] docs/zh_CN: sync mm/ksm.rst with upstream

  Needs review.
  source: <20261223140435.15195-1-lvchenjia@163.com>


* Yi Dongquan 2026-12-23
  [PATCH v5 0/4] docs/zh_CN: translate key management documentation
  [PATCH v5 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
  [PATCH v5 2/4] docs/zh_CN: translate keys core documentation
  [PATCH v5 3/4] docs/zh_CN: translate key request documentation
  [PATCH v5 4/4] docs/zh_CN: translate trusted and encrypted keys documentation

  Needs review.
  source: <tencent_718370F09AD53412DC2FA403E012DCA13009@qq.com>


* Yikun Wei 2026-12-19
  [PATCH v6 0/4] docs/zh_CN: Add four process translations
  [PATCH v6 1/4] docs/zh_CN: Add contribution maturity model translation
  [PATCH v6 2/4] docs/zh_CN: Add deprecated translation
  [PATCH v6 3/4] docs/zh_CN: Add backporting translation
  [PATCH v6 4/4] docs/zh_CN: Add botching-up-ioctls translation

  Waiting for response. && Excepting a reroll.
  source: <20261219053319.6-1-YikunWei@126.com>


* Xiongwei Song 2026-12-18
  [PATCH v5 0/2] Add RCU docs Chinese translation
  [PATCH v5 1/2] docs/zh_CN: Add RCU/index.rst translation
  [PATCH v5 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation

  Needs review.
  source: <20261218132107.5357-1-xiongwei.song@linux.dev>


* Wu Ming Yi 2026-12-18
  [PATCH] docs/zh_CN: add real-time core-api translation

  Waiting for response.
  cf. <ayUB7F-dQZSdnJ2x@wyuan.org>
  source: <tencent_6A0C3F5F1675105A0D451A7C4A3F6A964108@qq.com>


* Ronghan Yu 2026-12-17
  [PATCH v2 0/2] docs/zh_CN: translate perf security and LSM BPF docs
  [PATCH v2 1/2] docs/zh_CN: translate admin-guide/perf-security.rst
  [PATCH v2 2/2] docs/zh_CN: translate bpf/prog_lsm.rst

  Thread broken.

  Waiting for response.
  source: <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com> #[1/2]


* Zhao Zhengzhuo 2026-12-09
  [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst

  Reviewed by Dongliang Mu and Weijie Yuan.
  source: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>


* Yaoze Wang (Yunyun) 2026-12-06
  [PATCH v2] docs/zh_CN: Add i3c Chinese translation

  Can not be applied.

  Needs review.
  source: <20261206132736.31-1-wangyaoze999@gmail.com>


* Yiming Wang 2026-12-05
  [PATCH] docs/zh_CN: Add locking/pi-futex Chinese translation

  Needs review.
  source: <20261205215929.97891-1-yiming050305@gmail.com>


* Shixiao Shi 2026-12-05
  [PATCH] docs/zh_CN: update parse-headers usage and example

  Waiting for response.
  cf. <ax1tAMdVjB1TLT52@wyuan.org>
  source: <20261205153211.12748-1-shixiaoshi@shixiaoshi0417.com>


* Zixin Wang 2026-11-28
  [PATCH v3] docs/zh_CN: Add core-api/irq managed_irq Chinese translation

  Reviewed by Dongliang Mu.
  source: <20261128091723.983803-1-w1355457260@gmail.com>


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

  Will be replaced by a merged series.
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

  Will be replaced by a merged series.
  source: <20261123110637.172045-1-chenyou910331@gmail.com>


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

-------------------------------------------------------------------
[Stalled]

Some of these topics were listed here as soon as they appeared on
linux-doc. Some have seen little progress since the last round of
review. In other cases, the authors have rarely replied to review
comments.

These topics will be dropped from the queue soon unless otherwise
noted.

* Jiaming Ouyang 2026-10-28
  [PATCH v4] docs/zh_CN: add Chinese translation for usb/ohci.rst

  Waiting for response for too long, stalled.
  cf. <fcabf691-cca4-477d-b387-e50467a41408@hust.edu.cn>
  source: <20261028072643.32250-1-jiamingouyang13@gmail.com>


* Yikun Wei 2026-10-20
  [PATCH v3 0/5] docs/zh_CN: add fault-injection Chinese translations
  [PATCH v3 1/5] docs/zh_CN: add fault-injection index Chinese translation
  [PATCH v3 2/5] docs/zh_CN: add fault-injection Chinese translation
  [PATCH v3 3/5] docs/zh_CN: add notifier-error-inject Chinese translation
  [PATCH v3 4/5] docs/zh_CN: add nvme-fault-injection Chinese translation
  [PATCH v3 5/5] docs/zh_CN: add provoke-crashes

  Waiting for response for too long, stalled.
  cf. <6baba360-6ee2-4195-91e4-d22c97d3c146@hust.edu.cn>
  source: <SI2PPFCA6543649A166AABA54D11A931F7DDD672@SI2PPFCA6543649.apcprd04.prod.outlook.com>
