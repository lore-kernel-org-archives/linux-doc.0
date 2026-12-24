Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078986;
	b=3QJ6QZHza5yyDPkeCTqlp9HNd+f+717RTU9OL5QKufHcuwmqPiJ8McxO/PUOveA57xQg
	 9ngCic9/u2joGTTj0e09SDwbyzOLy0UI9CXeA5vkoG0BxOom+r+OmiTubtoA/VfNySLPi
	 cf2hak0Q4FOO4TXAao3fLz33rMcZIXk8S8qno4Wg2Q/K0fU67WA5BxIj1wYV+tsvsyeMc
	 76HgUOMC/EzREXks2MqlyPljQr9lI1DkHAexXF5gBmGpOXVsCE8R5vUzXylS7W1Gkrcd+
	 4Zf1DOonR9EQ6/kSO79SAvW22esDW292DkvAhhf6c5/MemSlDrC6A65LSdKTbJTCGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
	b=AtGa9spL3w2sPNN0NxzTvM7JUbyxwIz+i5CTHoJ6wRTXuHHSa134Ec20jaeu3vFPd5my
	 vCdtUDzx2c33wyGFovzNQdBR1a2SbMeM3zD0qPNgnQpNt0fHsJyCKrqxg/23K/lnGUcT+
	 fNkIt8K9CwtOJ2tQPQlX5eCP8w9T0bJvDEMc7OGO/SKeN2Uvl4zx2t6zPhuFq3D+80Mhv
	 JT0iYIjItH9tlxPrej5nBtPDYKGZ5Rd8uKhlY2rfKm42LxikA9aFdcWyrqAONfMbzrKQe
	 7yKzgJmD4M5fZ+Fwd6oH6j16K3kAlyfy5Ypd5qTYLe7FkFJRbnjHi0GEf8w5FiKYDJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvkjcbco;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4C8606A684
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 02:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4C8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvkjcbco
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so913220a91.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 18:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078985; x=1798683785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=Dvkjcbco2d+ndKelwlLVRR2JSsniw/OeCliUOgOp/amqYAceJVjXNHuEfe+krMX70/
         CINcKzPgOK6De+jTW/2TRcFLSInEGIJKddMvAcLPZWDR4XSJW0J/g3O/yAehfnC18n7n
         5bBjpCAdiVr440QRGttvxCmiNBcMhyXD32odYNb6+1+irPj+i+0L0XTLSs/6kFkut7sn
         mK+n0565t15XF7ZrBLa9CLiENYSbrCIen7S8DLMBK2Cqz26UI4us0aB9XaxNbcQdCZaG
         gIAWK+sMJ4mxMn+o3lmq6g0hw7dIJBxrdnn+8isoDyvm8XX4HDBlR+kaJlZIaQ3NdZWu
         f/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078985; x=1798683785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=oZAu6E2icEe9p0BEjfuAL2HkhxWVcKhlrbJcJB/AUTlPXRbQwTUJ6LIC+oNFZtKTJ/
         HS9eQ/brZRM2J8EIGxb2P5w9snkRJ5l0EyyVd0h23+ik+mCM5ytL93LRUFVa/YhAmyF5
         aPyi/flsKPafAtnAHmVZlBkjAK/0uTu6v8JjTt8Z6iQhQoo/66+aQMpZx8n/NvDvF5ns
         o0LdGZc7u7g5PZTaPfUAdmrh8fV6dnhH4CoeTKnTWeM5b+7UuqX19eHXZWQW37jqe73b
         xLcXHf/IThqxNrs7LRLg4BVFKrpublSM+z06dWJjrRR5kTQoiXJgd+MNgFIYmWoI6umU
         2Nhw==
X-Forwarded-Encrypted: i=1; AL+hErHOsxmQMBNGVS/6AFrGJqik8zTqCzVo8rZdfE7576ZhpEGPKtiYCQ00felzIO8QIR2FIqD4LXPh/XY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEht6RmIqwXsbm6fgxGPIfD7ZpAuQnABJdLhvHg63xxYrq6oMCY
	SrfbPCzwQfbcOZifqHdJt0f1NK4qsVx2lcsRkoAB8kX9n2kaLIStB3Yt
X-Gm-Gg: AZFdTZcYYj1jMoh2OskkEU2T7W4Muo3jnRTybBHuv8pUVut+hjRYAE5b2jPCFZVGEeJ
	MF531+vAOsixAlRwm71giROehN9ytFAyF7BZEPlKd7DxumUibjtPlevfEzwz/6jJ7LyxLo1SqPe
	nuWp0xZEuvrJTf633Ls6zLw7e4GugFzuxzVrgWelSxCLJFEmeLntGN4lPoDVPPod0Wnkjh6CeOO
	RIBW1XllJm83tAWYbMWykzMcHq6RnUb7AILTS/ehbp3lX+swxnus5gNN7ur8xzJtExqTPGHA3pU
	ndmDSjXTl9QH9Pcwb6JXwfxytqmdqJxomn3J8yZS1tqx9k9gX8UbmcYuKinQfEV1jq89Y8BZUzq
	i7Zx2ZGMjncIP0PtdxdrIL5k8Vk6F+rgrK/rBhumZ6GM3VHwBgD8HX+hEII4nlO/HnDwfdhvOvJ
	vnkh3+zrCYqtP+B4xknuykKSDJKIF24Df0VxmDyDlbS68EAgNbNLVMEaU7yX4+4RYApFoQV07ky
	B4nmODabUi2FYlBjzyWMqnW3UM1YQCUSEBLD3lo9l6lZsu6Ot1/RypVdKk46c11WIrw42TIrUSB
	+E8xHObVlhv5EXvZR4SuZTQMXi4GzzJkX6tzGpUvqjGOENUDHtga6aZd91U74+ixrLaFU9PWAsd
	kLMPMPyR3
X-Received: by 2002:a17:90b:1847:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3bbbb5bf959mr6143015a91.51.1798078984919;
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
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
Subject: [PATCH 3/4] fs/ntfs3: replenish depleted MFT reservation zones
Date: Thu, 24 Dec 2026 10:22:41 +0800
Message-ID: <b11b4c8b3e35bad544f247addc7a547d70027c39.1798077277.git.zyhengzhang@tencent.com>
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

Building on the preceding patch, nested ntfs_look_free_mft(...,
mft=true, ...) calls now return -ENOSPC instead of deadlocking when the
MFT reservation zone is exhausted and no other free MFT record exists.
Keeping the reservation zone stocked before the MFT bitmap fills up
helps avoid spurious -ENOSPC failures during ntfs_extend_mft().

A single ntfs_extend_mft() can allocate multiple MFT subrecords (e.g.
$MFT::$DATA, $MFT::$BITMAP, and an attribute list expansion).  However,
deleting any lower-numbered file shrinks the reservation zone to a
single record via ntfs_mark_rec_free() -> wnd_zone_set(wnd, rno, 1), and
a prior ntfs_extend_mft() can also leave the zone with 0 or 1 records.

Attempt to replenish a depleted MFT reservation zone in two places on
the ordinary (!mft) allocation path:

1. On entry to ntfs_look_free_mft(), when zlen == 1, search for 4
   contiguous free records via wnd_find(wnd, 4, MFT_REC_FREE,
   BITMAP_FIND_FULL, &zbit) and jump to reserve_mft:.
   - The target of 4 matches the existing reserve_mft: policy (which
     continues to reserve MFT_REC_USER - MFT_REC_FREE = 8 records when
     zbit == MFT_REC_FREE).
   - Replenishment is restricted to zlen <= 1 so larger low-numbered
     zones (2 or 3 records) are not unnecessarily relocated toward the
     tail of the MFT when wnd_find() falls back to the largest free
     extent.  Relocating a depleted 1-record zone to a higher free
     extent within the current bitmap remains safe for $MFT::$DATA
     bootstrapping (vbo > (u64)rno << sbi->record_bits in
     ni_ins_attr_ext()), because any record rno < wnd->nbits reserved
     before the next ntfs_extend_mft() satisfies
     ((u64)rno << sbi->record_bits) < old_alloc <= vbo for the new
     $MFT::$DATA extent.
   - If 4 contiguous free records are not available (e.g. on a heavily
     fragmented bitmap), the existing 1-record reservation zone is left
     untouched and allocation proceeds normally.

2. Right after ntfs_extend_mft() succeeds in the found: loop, if
   wnd_zone_len(wnd) <= 1 and the extension added at least 2 records
   (wnd->nbits > mft_total + 1), reserve up to 4 newly added MFT records
   starting at mft_total, leaving at least one new record outside the
   zone so the enclosing loop can satisfy the caller's allocation
   without extending again.

Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/ntfs3/fsntfs.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 827f0ad517bd..b1d4e18f5f9c 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -613,8 +613,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			zbit = wnd_zone_bit(wnd);
 			*rno = zbit;
 			wnd_zone_set(wnd, zbit + 1, zlen - 1);
+			goto found;
 		}
-		goto found;
+		if (zlen > 1)
+			goto found;
+		/*
+		 * A single-record zone (e.g. after ntfs_mark_rec_free() or a
+		 * previous ntfs_extend_mft()) cannot satisfy a multi-subrecord
+		 * MFT expansion.  Try to replenish to 4 contiguous records
+		 * without relocating larger low-numbered zones.
+		 */
+		if (!wnd_find(wnd, 4, MFT_REC_FREE, BITMAP_FIND_FULL, &zbit))
+			goto found;
+		goto reserve_mft;
 	}
 
 	/* No MFT zone. Find the nearest to '0' free MFT. */
@@ -753,9 +764,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 				break;
 			}
 
+			mft_total = wnd->nbits;
 			err = ntfs_extend_mft(sbi);
 			if (err)
 				goto out;
+
+			if (wnd_zone_len(wnd) <= 1 &&
+			    wnd->nbits > mft_total + 1) {
+				size_t n = min_t(size_t, 4,
+						 wnd->nbits - mft_total - 1);
+
+				if (n > wnd_zone_len(wnd))
+					wnd_zone_set(wnd, mft_total, n);
+			}
 		}
 	}
 
-- 
2.43.7

