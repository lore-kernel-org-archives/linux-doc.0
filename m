Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480368;
	b=Av9kRP/ZhZifaDetqXvYg0f+YxVT68vapOGgAOOD26B2heSxtw4pIjsQ+VHDGwtblBYr
	 1O9a/f9wwBC9RWTfJ47RHkAoMNcdrd8M6Z7+ncCAy+Lvmdvjlr/UOZJqSjLAC9pVBBn11
	 qxOQHslGlbbuFpYV7qWnB8bLAdix8yfjw467+JoWld6p3cc/z13MTLtRx1yAozRCGqt0b
	 ze+eJYYuKECjlAV8ow/SkOdVHZcPICrQWzboTf+TO7RymaCI5Rjtl0mXxIb/CDJcGtl1Y
	 6YuNLmW6m1m1QOl72F98DJRopSjLqYxy1tyYII6D72xWTgqD5aQYxFcbOV/Dz4CZZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480368;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wtmmMVSp/EI11Kx+unyHfVx/qvmDe+TlvitHpac5bTk=;
	b=1mY415aK0XZCVvBncbuNnJTU2/BUDIwoWxZPUxgadYdk2ffzVKxYG8ekRo92i+Dk5LOc
	 OuFix8UaZ2EomfR6eUrydk6239Kdc3v4R1agAFdyqbih6m0aaYllvtAeOKLAvL8NJNAan
	 JNFdUv1cnDXnbc9PL7gqG4m0zT9THenMuc07Y7UjFqgd67vn3lmO46rBaYywMDwg0c+bf
	 JhLQFpYD6xSsZZOT4FS59zw+I7F68I2/J5usZpZmDwasCBQE4pEA4uK1YmxQkWluup9e4
	 OpNm6t760F9TeAsvWwhJJZQqVMXjzH5bGnl3yVhcdV3yZAQQVegHWXjEzNVpi2DQjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AYp6McQV;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06B3606A695
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06B3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AYp6McQV
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YQZ1X5AFnclstFKjro8x+QEl8rMBSCUbD51+UcudmoM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796480366; v=1; x=1797085166;
 b=AYp6McQVxzP5KaVnxDxWKhEjDlQzLb4zFwJqI0wL73jkPQNC8KglGpnVdD7mJD8fP9NeY7WR
 2KUjdVqsXok88EjHRhtfi5WXsHVsywCtaZ1GpbUX6npZzlaNrkjGecJIi48LUSey9/pH3uJC299
 7PWZdigOOcLzQLJLukizdDqU=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d908ec47e445ffab;
	Sat, 05 Dec 2026 14:19:26 +0000
X-Mizu-Trace-ID: d908ec47e445ffab
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH for-rc 1/3] block: fail a delayed bio if its disk was removed
Date: Sat,  5 Dec 2026 15:19:10 +0100
Message-ID: <20261205141912.37608-2-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205141912.37608-1-haris.iqbal@linux.dev>
References: <20261205141912.37608-1-haris.iqbal@linux.dev>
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

A bio delayed by an error injection rule is resubmitted from a workqueue
with submit_bio_noacct_nocheck(), which skips bio_check_eod().  The
delayed bio holds no queue usage counter, so del_gendisk() does not wait
for it.  For disks that don't own their queue, such as sd and sr, the
queue is unfrozen again after del_gendisk().  When sd is unbound while a
bio is delayed, the resubmitted bio reaches scsi_queue_rq() after the
driver is gone:

  BUG: kernel NULL pointer dereference, address: 00000000000000c0
  Workqueue: blk_error_inject blk_error_inject_delay_work
  RIP: 0010:scsi_queue_rq+0x5b2/0xb80
  Call Trace:
   __blk_mq_issue_directly+0x3f/0xb0
   blk_mq_try_issue_directly+0x8e/0x110
   blk_mq_submit_bio+0x6b0/0x710
   submit_bio_noacct_nocheck+0x2da/0x3c0
   process_one_work+0x19b/0x370

Fail the bio instead of resubmitting it if the disk is dead.  Rules
that fail the bio after the delay then also end it with BLK_STS_IOERR.

Fixes: 6bd856cc9996 ("block: allow error injection rules to delay bios")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261111215838.103356-1-haris.iqbal%40linux.dev?part=2
Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
---
 block/error-injection.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/block/error-injection.c b/block/error-injection.c
index a6de52229ef3..88544eb41c08 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -66,6 +66,12 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 
 	kfree(d);
 
+	/* the disk was removed while the bio was delayed */
+	if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
+		bio_io_error(bio);
+		return;
+	}
+
 	if (status != BLK_STS_OK) {
 		blk_error_inject_fail(bio, status);
 		return;
-- 
2.53.0

