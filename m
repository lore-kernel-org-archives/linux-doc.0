Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762281;
	b=GDN3o/uLP3+asUa+0hVFNhONgBtEN9TnnX2m3lAAArgr3LW0rl0D+xXePpOIsrxHk7f8
	 HUjE8yoEdJhIG0ZQxteqSw2W5dVdUQ6ONIOw9PyiqqkU3nXGCsU8UJQx+q8nqBFl4AiyC
	 9Kl01mtLv98kps6jEeAvNpIQ1stJXqKnydL9nUk2xLYIy/3eH7nlNhl6124hTGu6qyHdP
	 01OP2deDaUhXUpKFGbuk93ywqvG4oLuDdtmBPcrojRfC+4SnfUd+V9y2fd/hlKOe8ikp9
	 P4FKAWVKsKQ5oqTPlsLT8Vt/DGOSCNwP5RnSnEUUbQElk4S05cY1ruVhGmoAg9RZK2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
	b=fXchSUhYymyi2EZMumStQedeuONLxgVtKOUxsexlqbUTaK/0unUXqCOwHLV50yzs0w9Y
	 JDIdiuVXfDq2NqeGpYlvijecGAUzvm2MNMm2iGXEHXGK9IvHAwEEFKaZncUM/0zeCNYW+
	 VC0HxTPagn6ycSAvk4dJf1SKRjeCOeh8usUL1x56Veg61kgFFz22Ao8M8m3VqbaFLyua9
	 qe+2H4oU9KUbQpC5ilzERYqBegQYOiw9zxQewlpIb6DVeVGaRea+qF0AOPt1hRYDzqqyV
	 95vdeeVKycuFl7u08G2iy8HF5iVgm5tgZaxymJWKqK8dnWYDGkM+v4lZN6z9jFDwaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv0lVUU7;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC38606A685
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 00:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC38606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv0lVUU7
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso2307138b3a.1
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 16:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762279; x=1799367079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
        b=Mv0lVUU7lZjJzirnrok4i0KXbWinZgf48I9g+ApT3Evxr2b4Q+4O6prOfvU7mlYIAo
         N7PxD+nDyNYGdJ5dlxEEhHpIPysH2zPuONPomYCg0O3LbVkVewTwPA24Jz22U6GNqKvd
         WDtJLwlY5Hmam6NDIHufZfOIA89gTEU4rzfzo/NH23biHf+rffRJDuRJZJ14fV+bo4a8
         b1WQdc0t8UE+3qCbxyFRDh6fcYaNe8qDoV/jN/N8Q3I1Koc8p5toURuRmkw3ECheskpo
         F+H/e9k2YGfapyBse0RJb2dsF0UbaXrpEwDAtsPOJR8ePDVnJc2WFYyFhzEPzYQ6HkaY
         Ggwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762279; x=1799367079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8qJJUdw5yYr7dNurkn2c7DIbmlGAE/8WrZbF6EEWbk=;
        b=pWAw2hJO3B2hwaaYPLGbiKWgH+/Lhal1P7oLLkIb6u2wzfHk5aX0dqKw0fQJVNqEqP
         JU4LAUIrUvyqoEVkuyhV4OSjQH0eBzTisWyLQOYJY3PTqwnSL5MJpD9knTfuFOnZM4pn
         fq7XJsJLMcMBFgQU6UtM3/FsYYy2PTUFPcT6uYotbrmyF7+huuMjBeryJPhvVYWwsoqc
         ccBLx3D25X8gKx2OONUNsCheP1p9MCfLF5HuksBEyScRV5brDXEUmQjHChHAiY5CqhCN
         avKR3A4XzpDuaodh4yX+VR1m1OjA/OJ3klHwrLOFOq3n3skQauQeecAPXqVTZVHsq3Zv
         TRmw==
X-Forwarded-Encrypted: i=1; AL+hErFAfkHtGLezdjIqC7oa0hoX3JncIZONditnW6GL0Ozv5A8qz1QRhTcrqau4p56wBxnbeOM+GXJPI0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDZ39sqL1yGFSMCrBE6kH7joekF3aKonY4FJSExHSIEucH6gq
	aPa+BAUcfMGnctSQpfegu+kGFIFdFLeblnTDCBb96o53qaAy4vh13vYy
X-Gm-Gg: AZFdTZc9KbzKiC/SUpcJgWfJI+vqj9APcKqmR/onif2FIhOnXbI618ibsUPV4U02PAf
	MynVqdt7BYOIR4EiANmE2Qk8zH/whM4zVoNCh631WZizeT/rtxucEY+asM7XhqUt1RKr5yBzVph
	SXMc57Huovdhu/6QlOwM3cLdmxUjzq5GD6Ur7pRfRdenBz5QXlkB51ugcWVuZ+BtQelJMewV3Nm
	UMcTS792914gBXxHj0BJhI+iPnL7zdRi3TYZ/NHR1RFsVJFWCFCm9CvCdja8Lsx62EX/Vab8eCr
	WbGMdar9wc2q/k21krrN39hhRkB6is4oQqIxcJ+hPc+6HOeC9R/5msiMylfYm/hENmzSZ+vNFHp
	w41vTwDlrBtuH/86o8Mlai6Nzz3pfrDAlXymA4CiV+IWJXPS5LKJFswIuT9TZr2o5bGMx/7EDgI
	FEg91R1oiN482FmNBA1nZLmZpkLmV55AcElkSaojdGovFiAUZr24K+baHLklzAvIYlh3BEm9N2P
	xSMqw7rZiZ3pXYxaue4opVS8Tm5pcYSty/QX28N1y7SrLSjniPjzmsHHtLFn+yul//xupAcIcRb
	V/RQ6+HC515jPFv+KgNXSKzEtkS6FGRAA/WcJQSImD7pu9h47cg0dnu5uuAugGtABz25PJlYFPw
	xpJZ1VxSng6pv42PorsT7d2M9MUT2t2RGiqyaKxQjrhMDBFzI7ploxq+T
X-Received: by 2002:a17:90b:442c:b0:3b9:4813:a6ef with SMTP id 98e67ed59e1d1-3bbbaeb57a5mr23911308a91.6.1798762279119;
        Thu, 31 Dec 2026 16:11:19 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm68160449a91.10.2026.12.31.16.11.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 16:11:17 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH] fs/ntfs3: accept the removed prealloc mount option again
Date: Thu, 31 Dec 2026 16:11:13 -0800
Message-Id: <20270101001113.18577-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

From: Yifan Feng <yifan.feng@bytedance.com>

Commit 9dfe4fa51199 ("fs/ntfs3: remove the prealloc mount option")
took "prealloc" out of the option table, so a mount that names it now
fails with "Unknown parameter 'prealloc'".

The option has been documented since v5.15. From v6.19 to v7.4 it was
on by default and ntfs_show_options() printed it for every mount that
did not switch it off, so an /etc/fstab line written from /proc/mounts
names it, and since v7.0 "prealloc=0" was the way to switch it off.
Such a volume no longer mounts after a kernel update.

Accept "prealloc" and "prealloc=<bool>" as deprecated options that do
nothing, as exfat and fat do for the options they removed.

Fixes: 9dfe4fa51199 ("fs/ntfs3: remove the prealloc mount option")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
On the ntfs3 tree, master (1d02cfd37283); it also applies to Linus's
tree (60033c8dd82d). Tested in QEMU on x86-64 with an empty NTFS volume
on four kernels: the commit before the removal, the tree as it is, with
this patch, and with this patch plus KASAN, lockdep and
VALIDATE_FS_PARSER. 42 steps: mount(2), fsconfig() and remount with
"prealloc", "prealloc=<bool>" and forms that were never valid; "mount
-a" with an fstab line that holds the options the kernel before the
removal printed (uid=0,gid=0,acl,iocharset=utf8,prealloc); a file
written under the option. Right: 42 before the removal, 15 on the tree,
42 with this patch. The other options of the table give the same result
with and without the patch. No KASAN or lockdep report.
Each use of the option now logs "ntfs3: Deprecated parameter
'prealloc'". Not brought back: "noprealloc", which v7.0 stopped
accepting.
Found and written with the help of an AI coding assistant.

 Documentation/filesystems/ntfs3.rst | 4 +---
 fs/ntfs3/super.c                    | 6 ++++++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/ntfs3.rst b/Documentation/filesystems/ntfs3.rst
index d230311c0877..4151ba85cedd 100644
--- a/Documentation/filesystems/ntfs3.rst
+++ b/Documentation/filesystems/ntfs3.rst
@@ -100,9 +100,7 @@ this table marked with no it means default is without **no**.
        NTFS partition. By default, all meta-files are hidden.
 
    * - prealloc
-     - Preallocate space for files excessively when file size is increasing on
-       writes. Decreases fragmentation in case of parallel write operations to
-       different files.
+     - Deprecated. Accepted for compatibility and ignored.
 
    * - acl
      - Support POSIX ACLs (Access Control Lists). Effective if supported by
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 506409d12742..c684f0f0827a 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -276,6 +276,7 @@ enum Opt {
 	Opt_acl,
 	Opt_acl_bool,
 	Opt_iocharset,
+	Opt_prealloc,
 	Opt_nocase,
 	Opt_delalloc,
 	Opt_delalloc_bool,
@@ -305,6 +306,9 @@ static const struct fs_parameter_spec ntfs_fs_parameters[] = {
 	fsparam_flag("acl",		Opt_acl),
 	fsparam_bool("acl",		Opt_acl_bool),
 	fsparam_string("iocharset",	Opt_iocharset),
+	__fsparam(NULL, "prealloc",	Opt_prealloc, fs_param_deprecated, NULL),
+	__fsparam(fs_param_is_bool, "prealloc", Opt_prealloc,
+		  fs_param_deprecated, NULL),
 	fsparam_flag("nocase",		Opt_nocase),
 	fsparam_flag("delalloc",	Opt_delalloc),
 	fsparam_bool("delalloc",	Opt_delalloc_bool),
@@ -432,6 +436,8 @@ static int ntfs_fs_parse_param(struct fs_context *fc,
 		opts->nls_name = param->string;
 		param->string = NULL;
 		break;
+	case Opt_prealloc:
+		break;
 	case Opt_nocase:
 		opts->nocase = 1;
 		break;

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.39.3 (Apple Git-146)

