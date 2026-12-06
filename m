Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596268;
	b=hNBDQ51YNU1ct+j9kjgwZpVficH3UHPO/cUsb+tA9neyeD9v9mxBPJq8mURKzAt+0TNa
	 5gXPrZLz6G7zfP3k37ERfgAzUlRtIUz99/u7YjC4EZkiK0RrAgPQmuug84WHv/qor8saL
	 RrA4UVJupLYtXHB5aSKG3MS9G1lN5gvOOLuCymOdfYiLmyqxw+WLhKME+t66LKHvryNDQ
	 V+SmZ/sgT5/fD0/SAM+o6brIUtEuyEY8cZDvSQITb/aSx6quwE8oS5M/HPC5t8MPeSCVH
	 d2osF+hUkKPfprqcze9agnnI0K45Npw85zmjaTA/oPWKYNxRBIRXQYNMXSYqq7D+BbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
	b=bXBpbmnRKOAkEve5yX5uUovNw9EytZIK037aKLsvnh+V31bd6SmLIS3Qwi0qJeFActf/
	 LqSzj7QBCf/6vWztXZB62vi16k+YKtCAivmCaE7Zgv3foYIcA18zrGIFdT/iKZwkGu+L2
	 Zc+9d6G2lk6yLmhBZ110h2pA60MQpVJ5N8vIGHzow0YBTHGYcADK85ZyWhB4Cx/QeBGrG
	 5bXEiRhgU2MBFg6BNNqKuF4AtGLrgaOvbXzpqiMzh63eynrUO9+K0LY5CG5UNs470fbVW
	 UYywuN8jwEfcBJdQ3b+MFKPSInWKZVmdkKAIcEOigTsXbKxJKPoQ8LMftC4R9vvcnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlfRQqB7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4341B606A322
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 22:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4341B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlfRQqB7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso15506815e9.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 14:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596266; x=1797201066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
        b=hlfRQqB7xruzirzsrt0E4+THBn9ylrxOhRu9UOUGfUaZmzrW7tWZqyIP4IHWmZ9ZPL
         d1I1FMRBdfPABIky0gx4inM9VAfsCaJP3xdkjDmZnpj9rxp2m2l5ExIXuK0IAF2SNo+j
         GwIZAeqJO2j2EcQJnY53wFeN6TmXyW2sZfmjyvg/D0o372iDBHiqWGyZqTVTDtkpwMUp
         KUTWfI00BWSCfJNnuXzJGsUyhqO52oGiDOrH5C13jOxXtDDFDZp4IzHysnQU8mKTTNe8
         UkVkcSbJHFpFc8+QcKV2Zqz5ZSO/0X8wbphIgjaYAcOVaME4v0j+qmcQlEP9Uzte4ETO
         b5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596266; x=1797201066;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
        b=bdHCMdhSSGKa1/GZwnV1h8rPDuNpj/JaHWTqdCi2FzNbt/hQ4moDfnKqSQgFFch9t+
         z1ka96Ta9Hweqt8tGk5d+70vNII0dDjQ3zuXY4qPbIqI5emoJqKTNv4t5HOuSMtauyRI
         LGCHc41BAso6/LvZl5NeKXzzGzFn2vjnj2DZZ2RTLGgtoJbbeC405oFROPjqyGa8AVRH
         XDFP5aSJnMrofPrr1GZTyCwixDwq7YqC0EY1y1rlyZzk2Y9rQMLypltpnn/DfK3ecLtS
         wQawNS+3s3LIzh5xoFsIhmU3nF5VMWJ3iWfePCSGXnaRJUM7wCqZQ0dxixZsyAWrWhZH
         ipzA==
X-Forwarded-Encrypted: i=1; AL+hErFpA2QvfEtHKpyvGbt+z6+eKI/CXz2OUl9nl3KJgKpxiXpG/OPpJ9cLuqZ3HodKcE14csn8D5tWch4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ugtW0Buxthw3UPV2gEaCLKKVkSlg79eikPrNZVk0jeMsVW2p+
	4T/YGK20MZoOcZvtSRVCevAF3t9/0jEMEiNRcXF+pe+x5Yoz0g6UqdFys6kZTz82
X-Gm-Gg: AZFdTZd/KvZHEyKPzfii29/cPQ0Y6P4FKoWhWHxBrhVxgXEP5kBvBgmkZfczZVIjfOe
	C4teJXPDmQ/yH+7J22PZDImCY6EpJJJX0mQZQVhO5oUf46jY65s7dhJU+s0qvdf9ZxOrw1cKdcy
	inYmTE6TkuY/xmNy2QVRDapJNGrU4U5ZiDGM98dnc2frHns8vhCr8cC2x2n7ZU8OO6W11Lvd4Kz
	NJyMsJz6tp6CTRwLCqq8lv+YNBoQKCOowl3+dkHs111IRAGIuqZqSi676iCb5bLuJXUqRxxnfVO
	3NPjjjNZ20EgjBzSYoLkGLk+mPHCsoUp6tVpEt2K0INeZ11Jh8RxGnXoPJaR3ajt3MJNgBPHKY2
	idxr5xSloebvvMBsTXmLiU44Pr3uOzP6xhGYbxzdjJuSZJyDOB1F01SNQs4sWKSVO7Yz4AuaTeT
	T+Kr3dbRwtNqFukVTCAeWU3cAARyhu7etsxR5c/GJTkPbad67rIJiuU8ZYlF+bPMvFD3tPQStYT
	DEsPpJA3i70Rkcchrwsi1aR/qKeC8i1kSdVcEZ2HT99WLfoJM0RhV5OG+uiUEKC5N49Bd2X2xjo
	o54sLTrLEUBv3CnAy2YUUQhg36HWCikG
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr177625745e9.19.1796596265509;
        Sun, 06 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost ([2001:4bb8:19b:27fa:69d7:65fa:80bd:f7da])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf172107bsm67536215e9.1.2026.12.06.14.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:31:05 -0800 (PST)
From: Elias Sayed Jamshedi <eliasbrrbrr@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>
Cc: linux-ext4@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix various typos and grammar issues in ext4/journal.rst
Date: Sun, 06 Dec 2026 23:30:59 +0100
Message-ID: <20261206233059.82791-1-eliasbrrbrr@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a misspelled field name and several minor spelling, grammar, and
reStructuredText issues in Documentation/filesystems/ext4/journal.rst:

  * "commmit_block" -> "commit_block"
  * "is normal (but hidden) file" -> "is a normal (but hidden) file"
  * "kept within are size of the journal" -> "are the size of the journal"
  * "CSUM_V2 or CSUM_V3 are set" -> "CSUM_V2 or CSUM_V3 is set"
  * "revoke_header_s``, are at least" -> "``, and are at least"
  * "in the beginning which stores" -> "at the beginning which stores"
  * it needs "enforce" this state -> it needs to enforce this state
  * "Consider following sequence" -> "Consider the following sequence"
  * "replay of last inode 11 tag" -> "replay of the last inode 11 tag"
  * "It returns error" -> "It returns an error"
  * lowercase "Ext4" to "ext4" for consistency
  * drop a stray semicolon after "s_feature_compat"
  * remove double spaces after periods and trailing whitespace
  * fix a too-long section underline

No functional change.

Signed-off-by: Elias Sayed Jamshedi <eliasbrrbrr@gmail.com>
---
 Documentation/filesystems/ext4/journal.rst | 44 +++++++++++-----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/Documentation/filesystems/ext4/journal.rst b/Documentation/filesystems/ext4/journal.rst
index 6e8fb2d..b927291 100644
--- a/Documentation/filesystems/ext4/journal.rst
+++ b/Documentation/filesystems/ext4/journal.rst
@@ -12,7 +12,7 @@ data transaction is fully written to the disk and flushed from the disk write
 cache, a record of the data being committed is also written to the journal. At
 some later point in time, the journal code writes the transactions to their
 final locations on disk (this could involve a lot of seeking or a lot of small
-read-write-erases) before erasing the commit record. Should the system
+read-write-erase cycles) before erasing the commit record. Should the system
 crash during the second slow write, the journal can be replayed all the
 way to the latest commit record, guaranteeing the atomicity of whatever
 gets written through the journal to the disk. The effect of this is to
@@ -28,20 +28,20 @@ metadata are written to disk through the journal. This is slower but
 safest. If ``data=writeback``, dirty data blocks are not flushed to the
 disk before the metadata are written to disk through the journal.
 
-In case of ``data=ordered`` mode, Ext4 also supports fast commits which
+In case of ``data=ordered`` mode, ext4 also supports fast commits which
 help reduce commit latency significantly. The default ``data=ordered``
 mode works by logging metadata blocks to the journal. In fast commit
-mode, Ext4 only stores the minimal delta needed to recreate the
+mode, ext4 only stores the minimal delta needed to recreate the
 affected metadata in fast commit space that is shared with JBD2.
 Once the fast commit area fills in or if fast commit is not possible
-or if JBD2 commit timer goes off, Ext4 performs a traditional full commit.
+or if JBD2 commit timer goes off, ext4 performs a traditional full commit.
 A full commit invalidates all the fast commits that happened before
 it and thus it makes the fast commit area empty for further fast
 commits. This feature needs to be enabled at mkfs time.
 
 The journal inode is typically inode 8. The first 68 bytes of the
 journal inode are replicated in the ext4 superblock. The journal itself
-is normal (but hidden) file within the filesystem. The file usually
+is a normal (but hidden) file within the filesystem. The file usually
 consumes an entire block group, though mke2fs tries to put it in the
 middle of the disk.
 
@@ -64,9 +64,9 @@ Generally speaking, the journal has this format:
 
    * - Superblock
      - descriptor_block (data_blocks or revocation_block) [more data or
-       revocations] commmit_block
+       revocations] commit_block
      - [more transactions...]
-   * - 
+   * -
      - One transaction
      -
 
@@ -94,9 +94,9 @@ superblock.
      - ext4 Superblock
      - Journal Superblock
      - descriptor_block (data_blocks or revocation_block) [more data or
-       revocations] commmit_block
+       revocations] commit_block
      - [more transactions...]
-   * - 
+   * -
      -
      -
      - One transaction
@@ -158,7 +158,7 @@ Super Block
 ~~~~~~~~~~~
 
 The super block for the journal is much simpler as compared to ext4's.
-The key data kept within are size of the journal, and where to find the
+The key data kept within are the size of the journal, and where to find the
 start of the log of transactions.
 
 The journal superblock is recorded as ``struct journal_superblock_s``,
@@ -215,7 +215,7 @@ which is 1024 bytes long:
      - The remaining fields are only valid in a v2 superblock.
    * - 0x24
      - __be32
-     - s_feature_compat;
+     - s_feature_compat
      - Compatible feature set. See the table jbd2_compat_ below.
    * - 0x28
      - __be32
@@ -249,7 +249,7 @@ which is 1024 bytes long:
    * - 0x50
      - __u8
      - s_checksum_type
-     - Checksum algorithm used for the journal.  See jbd2_checksum_type_ for
+     - Checksum algorithm used for the journal. See jbd2_checksum_type_ for
        more info.
    * - 0x51
      - __u8[3]
@@ -324,7 +324,7 @@ The journal incompat features are any combination of the following:
 
 .. _jbd2_checksum_type:
 
-Journal checksum type codes are one of the following.  crc32 or crc32c are the
+Journal checksum type codes are one of the following. crc32 or crc32c are the
 most likely choices.
 
 .. list-table::
@@ -489,7 +489,7 @@ following. The size is 8, 12, 24, or 28 bytes:
        field.
 
 If JBD2_FEATURE_INCOMPAT_CSUM_V2 or
-JBD2_FEATURE_INCOMPAT_CSUM_V3 are set, the end of the block is a
+JBD2_FEATURE_INCOMPAT_CSUM_V3 is set, the end of the block is a
 ``struct jbd2_journal_block_tail``, which looks like this:
 
 .. list-table::
@@ -531,7 +531,7 @@ mistakenly thought. Any block being added to a transaction will cause
 the removal of all existing revocation records for that block.
 
 Revocation blocks are described in
-``struct jbd2_journal_revoke_header_s``, are at least 16 bytes in
+``struct jbd2_journal_revoke_header_s``, and are at least 16 bytes in
 length, but use a full block:
 
 .. list-table::
@@ -561,7 +561,7 @@ the superblock advertises 64-bit block number support, or 4 bytes
 otherwise.
 
 If JBD2_FEATURE_INCOMPAT_CSUM_V2 or
-JBD2_FEATURE_INCOMPAT_CSUM_V3 are set, the end of the revocation
+JBD2_FEATURE_INCOMPAT_CSUM_V3 is set, the end of the revocation
 block is a ``struct jbd2_journal_revoke_tail``, which has this format:
 
 .. list-table::
@@ -635,7 +635,7 @@ Fast commits
 ~~~~~~~~~~~~
 
 Fast commit area is organized as a log of tag length values. Each TLV has
-a ``struct ext4_fc_tl`` in the beginning which stores the tag and the length
+a ``struct ext4_fc_tl`` at the beginning which stores the tag and the length
 of the entire field. It is followed by variable length tag specific value.
 Here is the list of supported tags and their meanings:
 
@@ -703,11 +703,11 @@ state as a "series" of outcomes:
 - Unlink dirent a
 - Inode 10 with valid refcount
 
-Now when recovery code runs, it needs "enforce" this state on the file
+Now when recovery code runs, it needs to enforce this state on the file
 system. This is what guarantees idempotence of fast commit replay.
 
 Let's take an example of a procedure that is not idempotent and see how fast
-commits make it idempotent. Consider following sequence of operations:
+commits make it idempotent. Consider the following sequence of operations:
 
 1) rm A
 2) mv B A
@@ -733,12 +733,12 @@ If we crash after (3) we will have file A linked to inode 11. During the second
 replay, we will remove file A (inode 11). But we will create it back and make
 it point to inode 11. We won't find B, so we'll just skip that step. At this
 point, the refcount for inode 11 is not reliable, but that gets fixed by the
-replay of last inode 11 tag. Thus, by converting a non-idempotent procedure
+replay of the last inode 11 tag. Thus, by converting a non-idempotent procedure
 into a series of idempotent outcomes, fast commits ensured idempotence during
 the replay.
 
 Journal Checkpoint
-~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+~~~~~~~~~~~~~~~~~~
 
 Checkpointing the journal ensures all transactions and their associated buffers
 are submitted to the disk. In-progress transactions are waited upon and included
@@ -749,7 +749,7 @@ the journal_t structure.
 A journal checkpoint can be triggered from userspace via the ioctl
 EXT4_IOC_CHECKPOINT. This ioctl takes a single, u64 argument for flags.
 Currently, three flags are supported. First, EXT4_IOC_CHECKPOINT_FLAG_DRY_RUN
-can be used to verify input to the ioctl. It returns error if there is any
+can be used to verify input to the ioctl. It returns an error if there is any
 invalid input, otherwise it returns success without performing
 any checkpointing. This can be used to check whether the ioctl exists on a
 system and to verify there are no issues with arguments or flags. The
-- 
2.56.1

