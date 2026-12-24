Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078989;
	b=Pnys8DIi/d75vBWTSb/zylLNefK6vRS3TdPp+xY4vMF6aLNDva+1eb35V0m6/qIYAM3g
	 Tux7nOERiAfU38BLEQ9OYamIZq9OQeEPE92SoCYvF1esMokHTlSrurLUNUx4J9UXpbeYC
	 JENf4XvYrRuZREWpA+Jz6whSr5pC8tS2KKj8Q3CYkodfMFv9T1w4PxU7V1lCuC1/ERSs2
	 j/Dnlbm8Wysx61B1YVb/dvXceMgqShUcwaLrmpIOLNkFdXNgAb+GxAhFu+9EnRgJ4CYin
	 4srk1fXOL6jYAJJNEh8U1/PGowBt2hYj1XcBc7wCGHX9BciyPaCKljXgOLcgwmqfx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSORxt3afw/emCC5gEcn26buj76sfn+dxj3zQ/ropVA=;
	b=gY99qRCU355Jdb8Pdicd+Z6pRF90M2uGZXabdb+nrkAn7LlX5Q2brqwpnlK647bQXawy
	 q91TwsXllN28Uidxk5WpMcr+NubHkhL+KyWEj1yzvnW7AIM+YrHkB2TOkg2yTxjs6CTIu
	 QkfrJMphknE8WiRpw53f13Ucs1MxPLRM6APTX+Gzx7LadoFA+zx9rlPbaD6nyvFXETI79
	 /GWNMl0wgCbt8453CGlGYH9FMtJ8T3l9tLjC1TAcIR8Tn+jOuwIgN2FyOdXS/KgwJ6oN7
	 vfRMniR6VbX8+5zaBAtGAK7PQe0JZrFlYnYVQEKLDznaDQW+tReBN0jEAUa2FGZsI4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TN7JMJFq;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E303E606A337
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 02:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E303E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TN7JMJFq
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1270543a12.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 18:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078988; x=1798683788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSORxt3afw/emCC5gEcn26buj76sfn+dxj3zQ/ropVA=;
        b=TN7JMJFqif+TkQ4x3GMA3QFggG4dPTxs6CSivw4cNm4nrrTYtNqheSsaZKfn+nV/5F
         chl8AIojvJS+IPSejm2gebI0K2wpRWhuVwgUlsqxfka+/t1g1/axOZci3znCN/DWoJc8
         E8M0hxyM/TdwvhqMNb9OmtbyLlTq+TLewfC2K6Y6xJoU47lnbM6wPbWU63ipemLpGnYS
         cTBwXf0JYougvm+/lZ0vWuRge75A9Wo183K3hReQwT7AvJPuoGw9vhmm1YyAMIdLAgcC
         HSFrubiQeQSm07LpZU2Q8e/rjuYpnaGUcmFIqbeTjDoWlxmPsfSBGM/AIeoqPY/79fdx
         ZhGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078988; x=1798683788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSORxt3afw/emCC5gEcn26buj76sfn+dxj3zQ/ropVA=;
        b=RwojB6lO+wIi4Nkz/bUVgIbEjpv2CO7SlMS+fJO/ZN85q1W8A7bK86bDE/b6YEYdM/
         zN4fh3fSuWiAcF11SfZ5ptG1wzkpuYOafdSCqhONJt+8Id55u1Dhr2wbNkytIguSxagR
         E5VEl+/Z82r0GJ64KqBJX/L6BE+4dd3O29lXq4sCBhnupJdi/lK3m6KlLWDKYZsgQIwE
         5QfNC7vBtHU0++XWDFDoKzNGXRTR1ncfDQO+emF4e9kUKny7OXFphkN8XDC1jhbLNwGm
         BWSm/H7r4kIp1Sh5DaADLjzxgXRz6QXMxunFtEGdBDDFlnlsSUeJmQ9FBlPCADKCoN0L
         ci3g==
X-Forwarded-Encrypted: i=1; AL+hErFO8+llmpr1KLAzDMmhkK/vXjmaQVI/3cUKYSKPYyg8k8QFhxk2kaba5SIxW73pRk+RzxUb5qr3bvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJYbrVxkQdGthn4HyyyAm/kZUy17q0j1fqj72t3NgVfGIlHGi
	Cscswa58sl5/yO4XXoNlVbHfiMzIBvtdLAzw7l07C8NjEfEbNCxjqWMq
X-Gm-Gg: AZFdTZcF5sl6orhaJ+DwUA0kXyE0/2HGUMP2WLfzlHRIygFcCm37+edBXBu9nfen8H6
	Oedtv/rmlBb86nfbC61hBAKP2z3qUE0QFJV/FYkuU5CzqsHCE/TJ07H+cc2qSCt/aWgaPHXiTL6
	SVBrS+BPiP1cRCQOmwa0McrgaBrbAZCbZ9ry+BeLr5eFjbU4zqw+mht9H1OXPVuE+rWSWdnHtlf
	c0rPwtKcep9jsSnvM1gkwNz8+BZ2QloAhI/q8it83wQYI5r19WjiJ+PJFyziAcHKcpo5opg4Acx
	XAKYxmqeLYGT8xBe8U9GqJAk9+UxpJbioiGmKGRGJmlpAzv9HXl2wWq2ScAuO5IxwpPkY30tRLH
	mPjr09aSK5Bjfw190bPV+Jh6lVj9mdZOqe1G5Oo/Uy7gfVo1jo2RrpcgXNQ5u/H2u6e49nXQq8u
	ZB/T6AFYYMeAIJD3dITgy+laue8JK6g4lB+Nicmtg4qRkg5K+j6cJBuOpa5bOzD9yQm6H+1SKRN
	Hjv+6YCC6U7gMXYjWc41mFDH1uIzsmIeJ5Xe8xy9KVgJMWFoUmvIa1Nj7ZIiE3vQeKwRDK6NpNN
	a+7ZQhh66q9vfu33UZVp9hQElW6j03Z0x7OMqI/K3Fw91dcl0VrzBtyn81R6e3sRgAN0YRbtRXa
	nRTPz707m
X-Received: by 2002:a17:90b:2641:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3bbbb487c6emr5507176a91.20.1798078988193;
        Wed, 23 Dec 2026 18:23:08 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:07 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 4/4] fs/ntfs3: remove unreachable reserved_bitmap MFT fallback
Date: Thu, 24 Dec 2026 10:22:42 +0800
Message-ID: <74a01e0147e54b29ee1afe0098ee61b01e4c47a2.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Because ntfs_look_free_mft() now returns -ENOSPC immediately when
mft=true and wnd_find() finds no free record, the reserved_bitmap
fallback for records [MFT_REC_RESERVED, MFT_REC_FREE) is unreachable.

Remove the dead fallback branch, the corresponding bookkeeping in
ntfs_look_free_mft() and ntfs_mark_rec_free(), and the unused
reserved_bitmap, next_reserved, and reserved_bitmap_inited fields from
struct ntfs_sb_info.  Also update the stale comment above
ntfs_extend_mft() to reflect that nested mft=true allocations (such as
$MFT::$DATA) no longer recurse into ntfs_extend_mft().

Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Note: Removing the unused reserved_bitmap fields in struct ntfs_sb_info
overlaps in context with Sasha Levin's pending MFT bitmap lock patch
(https://lore.kernel.org/ntfs3/20261216155352.896326-1-sashal@kernel.org/)
and requires a small conflict resolution when applied together.

 fs/ntfs3/fsntfs.c  | 129 +++++++++------------------------------------
 fs/ntfs3/ntfs_fs.h |   8 ---
 2 files changed, 25 insertions(+), 112 deletions(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b1d4e18f5f9c..264b13490ac0 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -515,18 +515,19 @@ static int __ntfs_clear_mft_tail(struct ntfs_sb_info *sbi, size_t from,
  *
  * sbi->mft.bitmap is locked for write.
  *
- * NOTE: recursive:
- *	ntfs_look_free_mft ->
+ * NOTE: nested $MFT::$DATA allocation path:
+ *	ntfs_look_free_mft(mft=false) ->
  *	ntfs_extend_mft ->
- *	attr_set_size ->
+ *	attr_set_size_ex ->
  *	ni_insert_nonresident ->
  *	ni_insert_attr ->
  *	ni_ins_attr_ext ->
- *	ntfs_look_free_mft ->
- *	ntfs_extend_mft
+ *	ntfs_look_free_mft(mft=true)
  *
- * To avoid recursive always allocate space for two new MFT records
- * see attrib.c: "at least two MFT to avoid recursive loop".
+ * Nested mft=true calls allocate from the MFT reservation zone (or an
+ * existing free record) and return -ENOSPC rather than recursing into
+ * ntfs_extend_mft().  See also attrib.c: "at least two MFT to avoid
+ * recursive loop".
  */
 static int ntfs_extend_mft(struct ntfs_sb_info *sbi)
 {
@@ -592,13 +593,7 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 	int err = 0;
 	size_t zbit, zlen, from, to, fr;
 	size_t mft_total;
-	struct MFT_REF ref;
-	struct super_block *sb = sbi->sb;
 	struct wnd_bitmap *wnd = &sbi->mft.bitmap;
-	u32 ir;
-
-	static_assert(sizeof(sbi->mft.reserved_bitmap) * 8 >=
-		      MFT_REC_FREE - MFT_REC_RESERVED);
 
 	if (!mft)
 		down_write_nested(&wnd->rw_lock, BITMAP_MUTEX_MFT);
@@ -645,99 +640,29 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 		mft_total = wnd->nbits;
 
 		err = ntfs_extend_mft(sbi);
-		if (!err) {
-			zbit = mft_total;
-			goto reserve_mft;
-		}
-
-		if (!mft || MFT_REC_FREE == sbi->mft.next_reserved)
+		if (err)
 			goto out;
 
-		err = 0;
-
-		/*
-		 * Look for free record reserved area [11-16) ==
-		 * [MFT_REC_RESERVED, MFT_REC_FREE ) MFT bitmap always
-		 * marks it as used.
-		 */
-		if (!sbi->mft.reserved_bitmap) {
-			/* Once per session create internal bitmap for 5 bits. */
-			sbi->mft.reserved_bitmap = 0xFF;
-
-			ref.high = 0;
-			for (ir = MFT_REC_RESERVED; ir < MFT_REC_FREE; ir++) {
-				struct inode *i;
-				struct ntfs_inode *ni;
-				struct MFT_REC *mrec;
-
-				ref.low = cpu_to_le32(ir);
-				ref.seq = cpu_to_le16(ir);
-
-				i = ntfs_iget5(sb, &ref, NULL);
-				if (IS_ERR(i)) {
-next:
-					ntfs_notice(
-						sb,
-						"Invalid reserved record %x",
-						ref.low);
-					continue;
-				}
-				if (is_bad_inode(i)) {
-					iput(i);
-					goto next;
-				}
-
-				ni = ntfs_i(i);
-
-				mrec = ni->mi.mrec;
-
-				if (!is_rec_base(mrec))
-					goto next;
-
-				if (mrec->hard_links)
-					goto next;
-
-				if (!ni_std(ni))
-					goto next;
+		zbit = mft_total;
+	}
 
-				if (ni_find_attr(ni, NULL, NULL, ATTR_NAME,
-						 NULL, 0, NULL, NULL))
-					goto next;
+reserve_mft:
+	zlen = zbit == MFT_REC_FREE ? (MFT_REC_USER - MFT_REC_FREE) : 4;
+	if (zbit + zlen > wnd->nbits)
+		zlen = wnd->nbits - zbit;
 
-				__clear_bit(ir - MFT_REC_RESERVED,
-					    &sbi->mft.reserved_bitmap);
-			}
-		}
+	while (zlen > 1 && !wnd_is_free(wnd, zbit, zlen))
+		zlen -= 1;
 
-		/* Scan 5 bits for zero. Bit 0 == MFT_REC_RESERVED */
-		zbit = find_next_zero_bit(&sbi->mft.reserved_bitmap,
-					  MFT_REC_FREE, MFT_REC_RESERVED);
-		if (zbit >= MFT_REC_FREE) {
-			sbi->mft.next_reserved = MFT_REC_FREE;
+	/* [zbit, zbit + zlen) will be used for MFT itself. */
+	from = sbi->mft.used;
+	if (from < zbit)
+		from = zbit;
+	to = zbit + zlen;
+	if (from < to) {
+		err = __ntfs_clear_mft_tail(sbi, from, to, !mft);
+		if (err)
 			goto out;
-		}
-
-		zlen = 1;
-		sbi->mft.next_reserved = zbit;
-	} else {
-reserve_mft:
-		zlen = zbit == MFT_REC_FREE ? (MFT_REC_USER - MFT_REC_FREE) : 4;
-		if (zbit + zlen > wnd->nbits)
-			zlen = wnd->nbits - zbit;
-
-		while (zlen > 1 && !wnd_is_free(wnd, zbit, zlen))
-			zlen -= 1;
-
-		/* [zbit, zbit + zlen) will be used for MFT itself. */
-		from = sbi->mft.used;
-		if (from < zbit)
-			from = zbit;
-		to = zbit + zlen;
-		if (from < to) {
-			err = __ntfs_clear_mft_tail(sbi, from, to, !mft);
-			if (err)
-				goto out;
-		}
 	}
 
 	if (mft) {
@@ -796,8 +721,6 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			}
 			goto out;
 		}
-	} else if (*rno >= MFT_REC_RESERVED && sbi->mft.reserved_bitmap_inited) {
-		__set_bit(*rno - MFT_REC_RESERVED, &sbi->mft.reserved_bitmap);
 	}
 
 out:
@@ -825,8 +748,6 @@ void ntfs_mark_rec_free(struct ntfs_sb_info *sbi, CLST rno, bool is_mft)
 			ntfs_set_state(sbi, NTFS_DIRTY_ERROR);
 		else
 			wnd_set_free(wnd, rno, 1);
-	} else if (rno >= MFT_REC_RESERVED && sbi->mft.reserved_bitmap_inited) {
-		__clear_bit(rno - MFT_REC_RESERVED, &sbi->mft.reserved_bitmap);
 	}
 
 	if (rno < wnd_zone_bit(wnd))
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index f400cf94d05b..80892df8eecf 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -261,17 +261,9 @@ struct ntfs_sb_info {
 		u64 lbo, lbo2;
 		struct ntfs_inode *ni;
 		struct wnd_bitmap bitmap; // $MFT::Bitmap
-		/*
-		 * MFT records [11-24) used to expand MFT itself.
-		 * They always marked as used in $MFT::Bitmap
-		 * 'reserved_bitmap' contains real bitmap of these records.
-		 */
-		ulong reserved_bitmap; // Bitmap of used records [11 - 24)
 		size_t next_free; // The next record to allocate from
 		size_t used; // MFT valid size in records.
 		u32 recs_mirr; // Number of records in MFTMirr
-		u8 next_reserved;
-		u8 reserved_bitmap_inited;
 	} mft;
 
 	struct {
-- 
2.43.7

