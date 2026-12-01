Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109967;
	b=TIW0ovVbBQ1N511nq6vp0KN+qShEv7GpKPLEy4wAyh43p75JmHz3rffw4LDXOkn7RNsN
	 zvzuZaZNmim5aSbNInxMtYjwmdJookVWWqSNfFg20EnRRIdbej9lkZnrmC+XcAZwNJP3z
	 i/+/nQb5ijfmQkW6HnhWcRmSkMDsQT+PhFqgORgiP1xJeDCOwjsiWR0yAWmNJ6b4aOy3H
	 F9VePcf5Hqu+UAd0maBPQnDQujsbCx1H6wIAD5OmypmlenATcnrh9ujpyRTHYCynbt/VS
	 psNZYUSEtr/52yJ+rPPCQpwGIvp2Y/3Y+UICQUZsTLHhTB+ts56jCjnpzA34a95qu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEnf24U2mT6tZrHG29KQwmiM30qUfM97saaEF4hv4TY=;
	b=MYDurfJuK/UBQ/IHq/axIK84NgJuEEyMXljwZNmsoZbsvLbIdsKjzgOeYsbs0OHOvYzf
	 SzjrDyKN2bvgenfUwFmuiAmZwQxd7BrHnKNBGrgvTKZvQRKbAUdbkekk7JMlY9ifmPaA1
	 8/9AmQEDf4lbTCP65jZ5zn/SyaJ+Y6pLjvgJqBU198+JfN8dKWgrPRyloxTB0iY52uusQ
	 BFIwfVbuIj9RRhZdzX3SFbZOsFAaQxHQx4gv9MnBmoHi7yfnFUaTMa4uvxr3uTuXMxpgT
	 CAlYOvJ2MlrZu4QJdBIM5TyiGx4O+z2owgMUpVundVm86TWMwLvsi4I8htbyDlkflHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B2MsV/B4";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CEE606A697
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 07:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CEE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2MsV/B4
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso4385698a12.2
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 23:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109958; x=1796714758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEnf24U2mT6tZrHG29KQwmiM30qUfM97saaEF4hv4TY=;
        b=B2MsV/B4CCA5tHYnruIEw//OGXhxaNqkCkCe9kFYtL9F+dlSEFnu4bOkTrahHMFqNs
         pFw0ZHSdMH6MgCtnHWdvUoKT+nEBMownys8Xh03CTTpf6b3unEqLPpmAJo5z/ZSXQZ/d
         A6RIMULxPv/vhkEz1hTq8ByxwjahAL/t9VGZsBPaGunWZ/x4wuoEYJXBNPKTE2suRcDJ
         iM7oB75PLECNGxJ2XVRXQ8mkvow2Dx2K+qFph9LHDuIzGpZqC86RkmIeU4EN/rIefntI
         dOlPhEAn50a+wGcBlu+rfjNWJQrAm7SSjNJucfoT0Ttowvza/F3YnpBAPln9VxIE/ZUt
         Q84w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109958; x=1796714758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEnf24U2mT6tZrHG29KQwmiM30qUfM97saaEF4hv4TY=;
        b=04hrmn5JsNauUEQwpIbNPPACEkaoyrrlTA1aIiPUhdTuNCFnuJrq6XlBSxnBvTq4h0
         JfNYOH9xN5r80rVkAdrLIwBbDwa0/UlxjJLwaQzIMkRcSNg6/+swCLkWWRu6QWuOcT+p
         PA3UAQb56r0JH4lNNpCiwTsS8tC/voLWnczR9MmK3jItwtrQUaCYLGB3tmXVrfjg2oJL
         FSnP+NKNyWludYu4U/auyXhbllNMQwSQgbiRA3KGX+kQm0yYyZP+WYHzQ5+2G+lFMivE
         C25sEFnQntb+fr03gkcmDvxlgELKLkccua2RyYA1CihzrWvN1KKhoPES2ouUuD3/XS62
         HF0w==
X-Forwarded-Encrypted: i=1; AL+hErEKcrDpl50qFpPRkPft2magOJ3h2vVL7DH1kUUaRVXqmTrQDyyNAe3dnjCagMgOX3DszHf0KK/YCLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zZ/rtnTpQzUk8MumpyGE+GOann0mv4GLPpFJ9kNKtp8583O/3
	gClyeOhZtb0ClZcCONO2WNKr+iVuuWDhohamqWacwdATW3hEKsXTMfqh
X-Gm-Gg: AZFdTZdaYFdhZTtLCjfeUGzyoSe8BgqyfazSdGRW25Q1cRtXU23Hb0sWzhy2qieeeaP
	oDym1724m8lVAwcaTNfkzt1DzjZ+I4bHPz3sy9+oQBiDTJCrB0fiGLHMJ2+xvSRR/JvLuSNHivD
	iRRjJ8PhdkKO0Q4Vh505FGTRaCNdWEDJeGGNSC7VT8YGp4WJJS+HnyFIiVULSCm6mk/tSBsfsSJ
	RKUdcylXh8mix/30/N21qvEGE48Y59F/1H/O2+DwkbroPpg59UTBrVPE9O8uZ0Fgv8SUfIGZuGj
	/56f5eXSBEO9gDeJGmXWhRD1h/Xu64dVpbuXdWf/citW9zhGEO7WFcfDY5FUz90isunXEMBZHOQ
	wJzs4D6khIg3AmM+z1Rrm7cZmJESklYphbjEL1WyucK2aCNeogKj+uQ+voBf6URPtpGx8YUZtvu
	JBgpqwFsSbTMXbPmdL/WY4p8qNqmbQ1HzCkjKD7sAiouRI+B6GyX2VCqzwxbCRd3lLPW7nfKcsS
	DrrrrYMUMJzUDfKYlFaPcN4YAry2Z4ykMwv8FHKfb04I7s5GYmVz+VYVq15dYE3Dmtwu52tbxdQ
	irUurqfSggZJX19EUyYD/njVYM0ThYmBGFsNOrvafP3TU0eMDBdMZVSuAzKW1/7Z46jwfMp6hq5
	y5yXDXhla30uAcehYNkLw1R4oGUoysPC+pLvkofEUrhudlvjVxSpF/6hHDGaAJHk7oUh+2ho+KN
	9p/WfI+dlNkWNEbuNuy64xR+UjK7ospmz+BTwZ4lK7oMcEBKnldWKMqCXu1AqJyf2U5XyfbssGu
	G/aircXuJyhsoUqTRp2k86mZFgmMgGzKg==
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b41c7b56c9mr37529553a91.8.1796109957450;
        Mon, 30 Nov 2026 23:25:57 -0800 (PST)
Received: from yupeng-Desktop-AMD-Ryzen-AI-Max-300-Series.. (c-73-169-192-12.hsd1.wa.comcast.net. [73.169.192.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm22660472a91.6.2026.11.30.23.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:25:57 -0800 (PST)
From: Peng Yu <yupeng0921@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peng Yu <yupeng0921@gmail.com>
Subject: [PATCH v2 2/2] dm thin: add wait_for_commit pool feature
Date: Mon, 30 Nov 2026 23:25:32 -0800
Message-ID: <20261201072532.68398-3-yupeng0921@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201072532.68398-1-yupeng0921@gmail.com>
References: <20261201072532.68398-1-yupeng0921@gmail.com>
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

Add the wait_for_commit option to the thin pool. When it is set, a write
or a discard will be completed after the metadata changes are committed.
We perform the actions below to make sure of it:
* In the worker, a plain write is treated like a FUA write for the
  commit.
* Add a new `changed` field to the struct dm_thin_lookup_result. If
  the `changed` is true, the write will be handled by the worker.
* A write that covers a whole new block still sends its data at once.
  Its completion waits for the commit, similar to a FUA write.
* A discard will wait for the removal of its mapping. A discard may
  remove multiple mappings, and the discard will wait until all these
  mapping removals are committed. The discard keeps its cell until
  then, so that no other IO to the range sees the discard before the
  commit.

After a failed commit a plain write fails where a FUA write fails. This
relies on the previous patch.

We change the version of the thin-pool and thin targets to 1.25.0.

Signed-off-by: Peng Yu <yupeng0921@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
Assisted-by: Claude:claude-fable-5-2 [Claude Code]
---
Findings of Sashiko's review of v1 patch 2 that did not lead to a
change:
* "__issue() defers plain writes after releasing virtual prison cell",
  and the reordering half of "intermediate commit in alloc_data_block()
  reorders or fails writes". A write that waits on deferred_flush_bios
  has not completed. Until it completes, a read may return the old data,
  and a second write to the same block has no defined order against it.
  Mainline holds FUA writes on the same list after their cell is
  released.
* The failing half of the same finding. If the commit in
  alloc_data_block() succeeds and the pool then runs out of metadata
  space, the commit at the end of the pass fails, and so does the
  waiting IO although its changes are committed. Mainline does the same
  to the FLUSH and FUA bios on these lists. The error is on the safe
  side.
* "process_prepared_discard_passdown_pt2() skips commit after passdown".
  The feature promises that the removal of the mapping is on disk when
  the discard completes. Here it is: the removal was committed between
  pt1 and pt2. What is not committed is the decrement in the data space
  map. If the node crashes before the next commit, the blocks stay
  allocated without a mapping until the pool is repaired. That window
  exists without the feature too, and holding the discard for one more
  commit would not close it.
* "process_discard_cell_passdown() completes unmapped discards early".
  The example is an earlier discard of the same range in the same
  transaction. That discard holds the virtual cell of the range until
  its bio ends, which is after the commit, so the later discard is not
  processed before the commit. A discard that finds nothing to remove
  for another reason changes nothing.

Sashiko's review of v1 patch 2: https://lore.kernel.org/all/sashiko-outbox-232600@kernel.org/
v1: https://lore.kernel.org/all/20261125043325.138351-1-yupeng0921@gmail.com/

 .../device-mapper/thin-provisioning.rst       |  18 ++-
 drivers/md/dm-thin-metadata.c                 |   1 +
 drivers/md/dm-thin-metadata.h                 |   6 +
 drivers/md/dm-thin.c                          | 153 +++++++++++++++---
 4 files changed, 156 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/device-mapper/thin-provisioning.rst b/Documentation/admin-guide/device-mapper/thin-provisioning.rst
index b2fa49a56..f46acb0b0 100644
--- a/Documentation/admin-guide/device-mapper/thin-provisioning.rst
+++ b/Documentation/admin-guide/device-mapper/thin-provisioning.rst
@@ -138,6 +138,12 @@ means the thin-provisioning target behaves like a physical disk that has
 a volatile write cache.  If power is lost you may lose some recent
 writes.  The metadata should always be consistent in spite of any crash.
 
+When the wait_for_commit feature is enabled, if the thin device of a
+write or a discard operation has uncommitted metadata changes, the
+operation will be completed only after the next commit, so the mapping
+of every completed write is on disk.  It makes every write and discard
+operation wait for the metadata commit like the FLUSH and FUA writes.
+
 If data space is exhausted the pool will either error or queue IO
 according to the configuration (see: error_if_no_space).  If metadata
 space is exhausted or a metadata operation fails: the pool will error IO
@@ -291,6 +297,13 @@ i) Constructor
       error_if_no_space:
 	Error IOs, instead of queueing, if no space.
 
+      wait_for_commit:
+	Complete a write or a discard only after the uncommitted
+	metadata changes of its thin device are committed.  A thin
+	device without uncommitted changes is not affected.  Data
+	durability still needs FLUSH or FUA, as for any device with a
+	write cache.  See "Updating on-disk metadata" above.
+
     Data block size must be between 64KiB (128 sectors) and 1GiB
     (2097152 sectors) inclusive.
 
@@ -302,7 +315,7 @@ ii) Status
       <transaction id> <used metadata blocks>/<total metadata blocks>
       <used data blocks>/<total data blocks> <held metadata root>
       ro|rw|out_of_data_space [no_]discard_passdown [error|queue]_if_no_space
-      needs_check|- metadata_low_watermark
+      needs_check|- metadata_low_watermark [wait_for_commit]
 
     transaction id:
 	A 64-bit number used by userspace to help synchronise with metadata
@@ -354,6 +367,9 @@ ii) Status
 	value internally but userspace needs to know this value to
 	determine if an event was caused by crossing this threshold.
 
+    wait_for_commit:
+	Present when the wait_for_commit feature is on.  Absent otherwise.
+
 iii) Messages
 
     create_thin <dev id>
diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index ecea21dd1..f72b2809e 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1538,6 +1538,7 @@ static void unpack_lookup_result(struct dm_thin_device *td, __le64 value,
 	unpack_block_time(block_time, &exception_block, &exception_time);
 	result->block = exception_block;
 	result->shared = __snapshotted_since(td, exception_time);
+	result->changed = td->changed;
 }
 
 static int __find_block(struct dm_thin_device *td, dm_block_t block,
diff --git a/drivers/md/dm-thin-metadata.h b/drivers/md/dm-thin-metadata.h
index 2f64f48b5..717822c13 100644
--- a/drivers/md/dm-thin-metadata.h
+++ b/drivers/md/dm-thin-metadata.h
@@ -136,6 +136,12 @@ dm_thin_id dm_thin_dev_id(struct dm_thin_device *td);
 struct dm_thin_lookup_result {
 	dm_block_t block;
 	bool shared:1;
+
+	/*
+	 * The device had uncommitted changes at the time of the lookup, so
+	 * the mapping may not be on disk yet.
+	 */
+	bool changed:1;
 };
 
 /*
diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index e695fc356..6485c1950 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -220,6 +220,7 @@ struct pool_features {
 	bool discard_enabled:1;
 	bool discard_passdown:1;
 	bool error_if_no_space:1;
+	bool wait_for_commit:1;
 };
 
 struct thin_c;
@@ -262,6 +263,7 @@ struct pool {
 	spinlock_t lock;
 	struct bio_list deferred_flush_bios;
 	struct bio_list deferred_flush_completions;
+	struct list_head deferred_discard_completions;
 	struct list_head prepared_mappings;
 	struct list_head prepared_discards;
 	struct list_head prepared_discards_pt2;
@@ -741,9 +743,19 @@ static void remap_to_origin(struct thin_c *tc, struct bio *bio)
 	bio_set_dev(bio, tc->origin_dev->bdev);
 }
 
-static int bio_triggers_commit(struct thin_c *tc, struct bio *bio)
+static bool wait_for_commit_write(struct thin_c *tc, struct bio *bio)
 {
-	return op_is_flush(bio->bi_opf) &&
+	return tc->pool->pf.wait_for_commit && bio_op(bio) == REQ_OP_WRITE &&
+		!op_is_flush(bio->bi_opf);
+}
+
+/*
+ * @hold says that the bio is a plain write that the wait_for_commit
+ * feature holds for the commit like a FUA write.
+ */
+static int bio_triggers_commit(struct thin_c *tc, struct bio *bio, bool hold)
+{
+	return (hold || op_is_flush(bio->bi_opf)) &&
 		dm_thin_changed_this_transaction(tc->td);
 }
 
@@ -758,11 +770,12 @@ static void inc_all_io_entry(struct pool *pool, struct bio *bio)
 	h->all_io_entry = dm_deferred_entry_inc(pool->all_io_ds);
 }
 
-static void issue(struct thin_c *tc, struct bio *bio)
+static void __issue(struct thin_c *tc, struct bio *bio, bool may_hold)
 {
 	struct pool *pool = tc->pool;
+	bool hold = may_hold && wait_for_commit_write(tc, bio);
 
-	if (!bio_triggers_commit(tc, bio)) {
+	if (!bio_triggers_commit(tc, bio, hold)) {
 		dm_submit_bio_remap(bio, NULL);
 		return;
 	}
@@ -786,6 +799,11 @@ static void issue(struct thin_c *tc, struct bio *bio)
 	spin_unlock_irq(&pool->lock);
 }
 
+static void issue(struct thin_c *tc, struct bio *bio)
+{
+	__issue(tc, bio, true);
+}
+
 static void remap_to_origin_and_issue(struct thin_c *tc, struct bio *bio)
 {
 	remap_to_origin(tc, bio);
@@ -969,12 +987,14 @@ static void process_prepared_mapping_fail(struct dm_thin_new_mapping *m)
 static void complete_overwrite_bio(struct thin_c *tc, struct bio *bio)
 {
 	struct pool *pool = tc->pool;
+	bool hold = wait_for_commit_write(tc, bio);
 
 	/*
 	 * If the bio has the REQ_FUA flag set we must commit the metadata
-	 * before signaling its completion.
+	 * before signaling its completion.  With the wait_for_commit feature
+	 * a plain write waits the same way.
 	 */
-	if (!bio_triggers_commit(tc, bio)) {
+	if (!bio_triggers_commit(tc, bio, hold)) {
 		bio_endio(bio);
 		return;
 	}
@@ -1065,6 +1085,40 @@ static void process_prepared_discard_success(struct dm_thin_new_mapping *m)
 	free_discard_mapping(m);
 }
 
+/*
+ * The metadata work of the discard is done.  With the wait_for_commit
+ * feature the discard is completed, and its cell released, only after the
+ * commit: until then no other IO to the range may see the discard.
+ */
+static void complete_discard_mapping(struct dm_thin_new_mapping *m)
+{
+	struct thin_c *tc = m->tc;
+	struct pool *pool = tc->pool;
+
+	if (!pool->pf.wait_for_commit ||
+	    !dm_thin_changed_this_transaction(tc->td)) {
+		process_prepared_discard_success(m);
+		return;
+	}
+
+	/*
+	 * As for a FUA write: fail the discard if earlier changes to the
+	 * metadata could not be committed.
+	 */
+	if (dm_thin_aborted_changes(tc->td)) {
+		process_prepared_discard_fail(m);
+		return;
+	}
+
+	/*
+	 * process_deferred_bios() commits once for all the IO that waits
+	 * and then completes the discard.
+	 */
+	spin_lock_irq(&pool->lock);
+	list_add_tail(&m->list, &pool->deferred_discard_completions);
+	spin_unlock_irq(&pool->lock);
+}
+
 static void process_prepared_discard_no_passdown(struct dm_thin_new_mapping *m)
 {
 	int r;
@@ -1073,12 +1127,11 @@ static void process_prepared_discard_no_passdown(struct dm_thin_new_mapping *m)
 	r = dm_thin_remove_range(tc->td, m->cell->key.block_begin, m->cell->key.block_end);
 	if (r) {
 		metadata_operation_failed(tc->pool, "dm_thin_remove_range", r);
-		bio_io_error(m->bio);
-	} else
-		bio_endio(m->bio);
+		process_prepared_discard_fail(m);
+		return;
+	}
 
-	cell_defer_no_holder(tc, m->cell);
-	mempool_free(m, &tc->pool->mapping_pool);
+	complete_discard_mapping(m);
 }
 
 /*----------------------------------------------------------------*/
@@ -1214,12 +1267,11 @@ static void process_prepared_discard_passdown_pt2(struct dm_thin_new_mapping *m)
 				   m->data_block + (m->virt_end - m->virt_begin));
 	if (r) {
 		metadata_operation_failed(pool, "dm_pool_dec_data_range", r);
-		bio_io_error(m->bio);
-	} else
-		bio_endio(m->bio);
+		process_prepared_discard_fail(m);
+		return;
+	}
 
-	cell_defer_no_holder(tc, m->cell);
-	mempool_free(m, &pool->mapping_pool);
+	complete_discard_mapping(m);
 }
 
 static void process_prepared(struct pool *pool, struct list_head *head,
@@ -1307,7 +1359,14 @@ static void remap_and_issue_overwrite(struct thin_c *tc, struct bio *bio,
 	m->bio = bio;
 	save_and_set_endio(bio, &m->saved_bi_end_io, overwrite_endio);
 	inc_all_io_entry(pool, bio);
-	remap_and_issue(tc, bio, data_begin);
+	remap(tc, bio, data_begin);
+
+	/*
+	 * The data of a plain write goes out at once, also with the
+	 * wait_for_commit feature: complete_overwrite_bio() holds the
+	 * completion for the commit.
+	 */
+	__issue(tc, bio, false);
 }
 
 /*
@@ -2370,10 +2429,30 @@ static struct thin_c *get_next_thin(struct pool *pool, struct thin_c *tc)
 	return NULL;
 }
 
+/*
+ * The metadata work of the discard is done.  This function does nothing
+ * if the wait_for_commit feature is not enabled.  If the wait_for_commit
+ * feature is enabled, the discard completion will be called after committing.
+ */
+static void complete_deferred_discards(struct pool *pool, struct list_head *head,
+				       process_mapping_fn fn)
+{
+	struct dm_thin_new_mapping *m, *tmp;
+
+	if (list_empty(head))
+		return;
+
+	list_for_each_entry_safe(m, tmp, head, list)
+		fn(m);
+
+	wake_worker(pool);
+}
+
 static void process_deferred_bios(struct pool *pool)
 {
 	struct bio *bio;
 	struct bio_list bios, bio_completions;
+	struct list_head discard_completions;
 	struct thin_c *tc;
 
 	tc = get_first_thin(pool);
@@ -2389,6 +2468,7 @@ static void process_deferred_bios(struct pool *pool)
 	 */
 	bio_list_init(&bios);
 	bio_list_init(&bio_completions);
+	INIT_LIST_HEAD(&discard_completions);
 
 	spin_lock_irq(&pool->lock);
 	bio_list_merge(&bios, &pool->deferred_flush_bios);
@@ -2396,9 +2476,12 @@ static void process_deferred_bios(struct pool *pool)
 
 	bio_list_merge(&bio_completions, &pool->deferred_flush_completions);
 	bio_list_init(&pool->deferred_flush_completions);
+
+	list_splice_init(&pool->deferred_discard_completions, &discard_completions);
 	spin_unlock_irq(&pool->lock);
 
 	if (bio_list_empty(&bios) && bio_list_empty(&bio_completions) &&
+	    list_empty(&discard_completions) &&
 	    !(dm_pool_changed_this_transaction(pool->pmd) && need_commit_due_to_time(pool)))
 		return;
 
@@ -2407,6 +2490,9 @@ static void process_deferred_bios(struct pool *pool)
 
 		while ((bio = bio_list_pop(&bios)))
 			bio_io_error(bio);
+
+		complete_deferred_discards(pool, &discard_completions,
+					   process_prepared_discard_fail);
 		return;
 	}
 	pool->last_commit_jiffies = jiffies;
@@ -2414,6 +2500,9 @@ static void process_deferred_bios(struct pool *pool)
 	while ((bio = bio_list_pop(&bio_completions)))
 		bio_endio(bio);
 
+	complete_deferred_discards(pool, &discard_completions,
+				   process_prepared_discard_success);
+
 	while ((bio = bio_list_pop(&bios))) {
 		/*
 		 * The data device was flushed as part of metadata commit,
@@ -2795,6 +2884,16 @@ static int thin_bio_map(struct dm_target *ti, struct bio *bio)
 			return DM_MAPIO_SUBMITTED;
 		}
 
+		if (result.changed && wait_for_commit_write(tc, bio)) {
+			/*
+			 * The device has uncommitted changes, so the write
+			 * waits for the commit like a FUA write.  The worker
+			 * will work on it.
+			 */
+			thin_defer_cell(tc, virt_cell);
+			return DM_MAPIO_SUBMITTED;
+		}
+
 		build_data_key(tc->td, result.block, &key);
 		if (bio_detain(tc->pool, &key, bio, &data_cell)) {
 			cell_defer_no_holder(tc, virt_cell);
@@ -2922,6 +3021,7 @@ static void pool_features_init(struct pool_features *pf)
 	pf->discard_enabled = true;
 	pf->discard_passdown = true;
 	pf->error_if_no_space = false;
+	pf->wait_for_commit = false;
 }
 
 static void __pool_destroy(struct pool *pool)
@@ -3016,6 +3116,7 @@ static struct pool *pool_create(struct mapped_device *pool_md,
 	spin_lock_init(&pool->lock);
 	bio_list_init(&pool->deferred_flush_bios);
 	bio_list_init(&pool->deferred_flush_completions);
+	INIT_LIST_HEAD(&pool->deferred_discard_completions);
 	INIT_LIST_HEAD(&pool->prepared_mappings);
 	INIT_LIST_HEAD(&pool->prepared_discards);
 	INIT_LIST_HEAD(&pool->prepared_discards_pt2);
@@ -3165,7 +3266,7 @@ static int parse_pool_features(struct dm_arg_set *as, struct pool_features *pf,
 	const char *arg_name;
 
 	static const struct dm_arg _args[] = {
-		{0, 5, "Invalid number of pool feature arguments"},
+		{0, 6, "Invalid number of pool feature arguments"},
 	};
 
 	/*
@@ -3197,6 +3298,9 @@ static int parse_pool_features(struct dm_arg_set *as, struct pool_features *pf,
 		else if (!strcasecmp(arg_name, "error_if_no_space"))
 			pf->error_if_no_space = true;
 
+		else if (!strcasecmp(arg_name, "wait_for_commit"))
+			pf->wait_for_commit = true;
+
 		else {
 			ti->error = "Unrecognised pool feature requested";
 			r = -EINVAL;
@@ -3900,7 +4004,7 @@ static void emit_flags(struct pool_features *pf, char *result,
 {
 	unsigned int count = !pf->zero_new_blocks + !pf->discard_enabled +
 		!pf->discard_passdown + (pf->mode == PM_READ_ONLY) +
-		pf->error_if_no_space;
+		pf->error_if_no_space + pf->wait_for_commit;
 	DMEMIT("%u ", count);
 
 	if (!pf->zero_new_blocks)
@@ -3917,6 +4021,9 @@ static void emit_flags(struct pool_features *pf, char *result,
 
 	if (pf->error_if_no_space)
 		DMEMIT("error_if_no_space ");
+
+	if (pf->wait_for_commit)
+		DMEMIT("wait_for_commit ");
 }
 
 /*
@@ -3924,6 +4031,7 @@ static void emit_flags(struct pool_features *pf, char *result,
  *    <transaction id> <used metadata sectors>/<total metadata sectors>
  *    <used data sectors>/<total data sectors> <held metadata root>
  *    <pool mode> <discard config> <no space config> <needs_check>
+ *    <metadata low watermark> [wait_for_commit]
  */
 static void pool_status(struct dm_target *ti, status_type_t type,
 			unsigned int status_flags, char *result, unsigned int maxlen)
@@ -4034,6 +4142,9 @@ static void pool_status(struct dm_target *ti, status_type_t type,
 
 		DMEMIT("%llu ", (unsigned long long)calc_metadata_threshold(pt));
 
+		if (pool->pf.wait_for_commit)
+			DMEMIT("wait_for_commit ");
+
 		break;
 
 	case STATUSTYPE_TABLE:
@@ -4126,7 +4237,7 @@ static struct target_type pool_target = {
 	.name = "thin-pool",
 	.features = DM_TARGET_SINGLETON | DM_TARGET_ALWAYS_WRITEABLE |
 		    DM_TARGET_IMMUTABLE | DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module = THIS_MODULE,
 	.ctr = pool_ctr,
 	.dtr = pool_dtr,
@@ -4504,7 +4615,7 @@ static void thin_io_hints(struct dm_target *ti, struct queue_limits *limits)
 static struct target_type thin_target = {
 	.name = "thin",
 	.features = DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module	= THIS_MODULE,
 	.ctr = thin_ctr,
 	.dtr = thin_dtr,
-- 
2.43.0

