Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951526;
	b=c0Zkh6NAEb5A9t+9+f7S+ue6DPR8YlSaeAlxcTgX0Ekyo+pVVl0IncIx2SSSg6Fa+lsp
	 xRTLaDHJl55wch/Sl/CkQEr+mcZov3DfexAnnwvv5RVKyTrRpqtyaoghWsIWFrP2EbSTB
	 kGcYdTT3SzU/t6HXWS/pfMF4MCbRpXOaBAHkbGCvkFrRABMG3fxfkuDX6UBL7AkWaOpgk
	 Ju0yUZrCORpBb+iUIkzPEBSAw7RSorG79DV9bnn+lg/Zfj9d/1PzoCQLSJ4IVYbCn1T/j
	 5BMoyyUYeiEWzOpo2mS2xpzq6xKSIR81z++UddsQLuUxJG7HlpwbG5SfXqTFmppuM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
	b=qv637TTKdyjj9o3+y2DpKzcdYExE3o8vmhc7ekAN9MTzx329FIRz/RunPqHPfZvBtDT5
	 SUw2n4PSKVsrVl8a2fHq/tZWdEFL3eQgb0TrvsGX/wbnJ8YLZuDgpl74uiojXbhGbvFDq
	 pqD27Zfp6GOEZ425h8+H8xpyqiOSt/jSGLFBYSMTi+yJGtpZBIcaxj8fLWs1YZRAPtfLr
	 cr9DGz/Awke+A8drlBcorssiq1t3ukm2G6UR8YXbN5nfYZnS6RQoceU+nzFLSdfARWuku
	 7k1vx/OMv6zTtjjzcXJCbb/ZAQdvQ1U07Z2HG3uijuEu2IhHaUmAqt/qVZtPCNw004g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuzOQFnl;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA6E606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuzOQFnl
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so166450f8f.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951523; x=1797556323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
        b=QuzOQFnl2L1OwQVka1Z0fHBNxwQBlHDrcHB+N68AoVjPCPeDRgF8KDrb17YIxTS2Zm
         iWFB4C9CqRaLazn6RJ9jcPs/2kaDfjTNAv0ZSjEDhZBaG4byVhAyFEzTQ1n0zFtUpi4f
         /3lKX3xKZQyszMd3ruij2EkuCo3lu/NbyM2Wws5Tt6O3efxuz3+0HDNVpXKJop3Yedbb
         jYyItERoOwLXJQ6jaLKut4gxx56LFoOR/4b9iyJhYvOlhjYHO5+cRYscvZ1KxRCHWtp7
         pnXKpVkdVXDcGePHu6OJINLccYYRkiZ1uiqLcyGOT/S3r+LL2/GAlOVIA/G2TL13EaIQ
         KGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951523; x=1797556323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
        b=uosnY2EVg+7DQyp2076bNtn4B9o1EPJwb9pamMjyiFNSYTu08qodXujpBKCa9i58Hm
         l3szbYI18M3lm0uxJBSgLOeZkha5CSfggesSwtzASwaNfzmq41ck816vvcsjMkXNtybm
         DwrBGk7Ifsz8doQO93FNXAPpTdTPGOj+eZQF9GYXzipe7Jj6uSDQmqOtzpf+XnQzX9oq
         OJdATJRwZ2kMqRgDdIMtXDxLJqOXJZOOCbcVp1eWWZC01hRvIVxO96cexCq8VzqwZGKu
         VlYrmBj5IJrvZzXXecveKXhg7kHfGGgESiyvJ0LB7vaig7v0L+5Yh3VgHRqqReYanHQ8
         PD6Q==
X-Forwarded-Encrypted: i=1; AL+hErFIPF4Y8RzR/oiDPoz6Ire5qK5EVA4drnyAN5Sn4a4sjnHPUA5yd4ZWZZJ1F4jF9xoxiVUUoGwf8PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMw0csi9ouW/Eb8M3K3+jnTcLDzoUDG71vl0mW4d0S+PmpPoKG
	x3Xl2Rh1gC5iJmP32hkmARg3UE0PawtbQroPOkwGn4C5VfFYxtLpNFpE
X-Gm-Gg: AZFdTZdz2DaUC7LZti0LHQsJ9TD1WSXuY9ROerFP6NtQbMkWEU/XIQRV1DNhIV1H7K1
	Mo556ukgY/kxiFrZSerYVztDOhBUhsBUQXRu1QH6Yj/kjeCE4qcFgQP4MexNlg6nKE9x4bYi6wd
	fWMAEf5jn8If9bUAtjium9rfgWK/1rwS1ptdF76amrQXjIAYXBoTSl3R+CGGu48az3bsy63cl8N
	d+aeh4jdDz8/7/2RrdLdmLeQEo+2yK/8wNFSeDZAfsZI0Owtx4dwZh/K2145FvDIqk13UscuAWW
	wDNj1FYOZotnI1cO8Z3geSnqpAESdgAhRgj0CcLxUaZmCTA3OxSSZOaWTD8PdOPh79TtVtnWHbA
	yG9aNnWCx9327vPMijFZ1qe5HquovwAjnyaTpYPa1wQMYyMdkP0HLxHyrJKISjsGecM9Ovc8G/D
	1reBBgegMvB7WzjwZYyAI9jW7ATNwnE6kfEXh904vBB1DoInNeT6PISx3pvg6mMHETZo/iYKiZr
	9F1LAbRKSHkWMjYESiIeJGA8SmV9H7S7L2y6MsBSjjR/ND82NgAjAKUf0QLpwgfXEIpHPJoeMVf
	GbP0ca+AeQ+Eky7HVU95wbniGsUgS6qvtoC4c+hODHoAoY4=
X-Received: by 2002:a5d:5958:0:b0:4e0:876e:fa18 with SMTP id ffacd0b85a97d-4e33f314ba3mr979343f8f.19.1796951523347;
        Thu, 10 Dec 2026 17:12:03 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cabasm2017623f8f.37.2026.12.10.17.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:12:02 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	linux-doc@vger.kernel.org
Subject: [PATCH] ext4: reserve EXT4_BG_IOPS block group flag
Date: Fri, 11 Dec 2026 01:10:40 +0000
Message-ID: <20261211011048.223247-1-artem.blagodarenko@gmail.com>
X-Mailer: git-send-email 2.52.0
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

Lustre ldiskfs supports hybrid devices, where part of the block device
is fast storage (flash) and the rest is HDD. Lustre e2fsprogs marks the
block groups in the fast region with bg_flags 0x0010 (mke2fs -E iops=),
and the ldiskfs block allocator places metadata (directory, xattr and
extent index blocks) in these groups. Filesystems with this flag have
been in use since 2023.

Reserve the value as EXT4_BG_IOPS, so that it is not used for another
purpose, and add it to the block group flags documentation. ext4 does
not set or check this flag, so there is no change in behaviour.

Link: https://review.whamcloud.com/69716
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
---
 Documentation/filesystems/ext4/group_descr.rst | 3 +++
 fs/ext4/ext4.h                                 | 1 +
 2 files changed, 4 insertions(+)

diff --git a/Documentation/filesystems/ext4/group_descr.rst b/Documentation/filesystems/ext4/group_descr.rst
index 9a0c2d92c2ef..87ab5a7e2a5e 100644
--- a/Documentation/filesystems/ext4/group_descr.rst
+++ b/Documentation/filesystems/ext4/group_descr.rst
@@ -170,3 +170,6 @@ Block group flags can be any combination of the following:
      - block bitmap is not initialized (EXT4_BG_BLOCK_UNINIT).
    * - 0x4
      - inode table is zeroed (EXT4_BG_INODE_ZEROED).
+   * - 0x10
+     - block group is on fast (IOPS) storage, for example flash in a hybrid
+       device (EXT4_BG_IOPS). Reserved, ext4 does not use it.
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..bd0e8fa2129d 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -447,6 +447,7 @@ struct flex_groups {
 #define EXT4_BG_INODE_UNINIT	0x0001 /* Inode table/bitmap not in use */
 #define EXT4_BG_BLOCK_UNINIT	0x0002 /* Block bitmap not in use */
 #define EXT4_BG_INODE_ZEROED	0x0004 /* On-disk itable initialized to zero */
+#define EXT4_BG_IOPS		0x0010 /* Group is on fast (IOPS) storage */
 
 /*
  * Macro-instructions used to manage group descriptors

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.52.0

