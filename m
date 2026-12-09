Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803060;
	b=I0sPDkFiWZE+ZWayaKrWiIF7Gh8phf3C1gZLzzW7nUHwSHwr4ZFPqDpKxEVxJaBNxk4y
	 GAZE+N+11HDqxVUblAYHin+fQHCqMhLQ5jVVLsVpdbArK2d+2EouA5TxAqObSfZDAKngG
	 ZEcEMm6ieK+GTJ1D0E1ZNfJSoW+jctmUu5Sv9vIfJTsDLEIcHjZDDdLhvuDK/ZbJXD2Za
	 6fku0/ZgXoe+jt5aBzELH3HJJLET4itff2+LbgiwXEvJ4We7PYfX8qox0s65TuS7vpUS6
	 FKF1gDyf0uNRvs8xcrB51LMlxHVoY5f8MS7OL6PbN0GvpcnQout41MToTv9Xgi1y6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803060;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Wt2itYmhWg+roj3i+fuTLnCGkV9I26qz3lvp8wuwpos=;
	b=ErAnQoMDDfwZYVqecONsxdw8/bBhDXQ/3hLLQTmDkol0UIikGCc7RnHuAwrZVcmzeyRQ
	 HvUZAP5VkvVt7vqFIgdWCeaSiCjrbD7kHwupeoOMg3qaF2tdAl+NE5thXTKVm6RM9s0Nz
	 ekdIUA8MkpjN5X7i6Xa6loxxs6abMXADKat/kkUbc/2MEg8ZnoBLtkpvH0VNP7dhzzuVc
	 s0p0cf0vT4r9iGVzUhjTgW35gYO5+R1I7G6+wGQeSjwTc65xamEkBCfpnXuNTIoJkR7m7
	 dcENtZGISsmzFLaNcKiiGh1lIPaqIyFUzdmVzL10qYUAgKBotoFYapN6+y4EMl86NTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Y9q4fpex;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA02F606A685
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 07:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA02F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Y9q4fpex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796802994;
	bh=Wt2itYmhWg+roj3i+fuTLnCGkV9I26qz3lvp8wuwpos=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Y9q4fpexNL24WktJ6SYBl3MH0DVkzYd35ZLJ3X5dN83ARGFv0EDWHOM7Kaaz6RRos
	 0HX2iMU1ee95O+N4Z0D8pK0Z7UFBABFMZICUWFdizz+XhNw2O58WLza/ITPGJkEoPF
	 vPd4xbVYQcEREWNTPid2mcL4tVhhTXwf0Y2A84uc=
X-QQ-mid: esmtpgz10t1796802978t3cb5319c
X-QQ-Originating-IP: 9DG2lkvEMCcV9iMV4K+ZfQKWyXu+zZ3NoyaHshqsLyY=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 15:55:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 12626041704753252107
EX-QQ-RecipientCnt: 7
From: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
Date: Wed,  9 Dec 2026 15:53:45 +0800
Message-ID: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NXS2va6tlRxUGy5JjJ9S8rQuEszsx104CbfoOGHoS3XlmAlhl3inbyx/
	buySbgqyO1ozX+1a0Hmf2fXAbxNe+HNBUuzIfpZ1OIh1BV7iSZfvYLEnYrQCeqFp1boX5Ye
	0XzNSYKYU2vJaKXHKleziwooAf0lUsiARbP7wbjeUrjDmE0VL4zMX+tHc19Ia4HUR7guFV0
	O/9Zxj5anXMT5yEwh4S6wb8p2b1Xg3VZkhv5M1wc1+u3DEijRUpunYqLQvMnawMv1g9pLpr
	GFsVR5PHChCeRFT+QXuDtuFgcpJpsla9x89xz7olS34CEiU27LRdUfAi+WkzDOY9/HdbEE2
	LSCevYla2ursjEqjuubWKmztQx8Gw5VrxGNXkbJ6W6lBtJIeLvevJfUFW+IUDg+oO3CmIje
	r5ZoMyprZJv8WvpGm0UO7GdFeiUa07PrmAzieBfRdtFJnBX35WUralIgyXBjs8rUrsv7cLq
	Kr9iZAKdovofujGPQgupinP6YrncWxyu88p3eYyZqgDTF5gYSQ1RG5uF9/cbonK2ZwsTv55
	7bMyKDazAIz/gOerHDDfQAbCXtwfuP4Ep4Vw08bpDxyqkhjdzow3xqYvdSOBd8XX2xMy0e4
	oyWTa4L4jnF0H8AO3WeEmUQylSzx78fwKBMLGELOV/M4C5Ye3BKMisswwrJWPGqoG/9uyPD
	tqH//qqkQbZ5sjRw2Hv7Pwl3SeTtGq+wKc6YOKF0eyHdvSQBrlo7ROKfrqfzQwp1/09hMgz
	7mR4xvQFbU6wjVMmas1UdK+TAQ0KO6+y2IOr/NvLmZJvluuoKVKV97HO356Pi5HxUq5iqeJ
	sH2fCacuUr/VrRO9oVSEhhEfU/Dzk3NduqCeCiLBpSuLlQkHgwrgiskH/2GnzDrvB/TaiAg
	M3uTz9g6yGst9n6H6yObfgngoCxrh93u//vVuN/7YLVh25JzXy4kiAYaMDCmUGzP7Qq5gnu
	c1c0cXRvpk5oidDLo/zKBjPI0ikm22n9JJCu9z5KGfOtcmnkQtc1RUtvAhGXOvb+YLY947u
	QNWrp4k4derEG139KFtkHuaLms9Qv54Rke+4RR9frRU1EPlRQr5ka2B6Vm258=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

The paragraph says there are seven valid policies for
transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
accepts exactly those six (always, within_size, advise, never, deny,
force).  Fix the count.

Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
---
 Documentation/admin-guide/mm/transhuge.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..fd427d44f822 100644
--- a/Documentation/admin-guide/mm/transhuge.rst
+++ b/Documentation/admin-guide/mm/transhuge.rst
@@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
 Similarly to ``transparent_hugepage``, you can control the hugepage
 allocation policy for the internal shmem mount by using the kernel parameter
 ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
-seven valid policies for shmem (``always``, ``within_size``, ``advise``,
+six valid policies for shmem (``always``, ``within_size``, ``advise``,
 ``never``, ``deny``, and ``force``).
 
 Similarly to ``transparent_hugepage_shmem``, you can control the default
-- 
2.50.1

