Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170546;
	b=IBv/BtT1FIAcCMkJ8v8ANJYlLP3J3PZ1v7lC4PJjae9/DbUoqUVHd7WmX4LWYbVb2bBL
	 3NJZ4I72Q0E1ETz+s+DcFbyBEEATIrVd+SGV75z92hMGCqdAoK+sV4hjJsMr1+bIa6SUi
	 EozVa5DosQfB49cNBBt8uhXm45d3togbxg4Q5YazQ6xT1px5dy/o7s1gS7Kf16uuZ9hpC
	 R4DSlDa+LSCAAfURT5PYRF2Fx7TBtcQOTQNpr11AUSpb7azROsz4phz+R9Eq0Ygcy/998
	 zoP5S1s73sXn8zAq7ymKhoUmoCnwXqcGrURek5Ixu41MXOAhHO5qyqh31x3+QXNdM+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
	b=hIST2sO0uNAHChPmb0PNGRB3DoHo1x5mPbcXszsHECT/lZHgz49bvC8uuA30q65vML29
	 vCLlRxeUnkGgcwAIb2Hb5M2nQBzJAQX3ZHAgi/W04P2CjteK8d2dXjL8hEZhYcSZyhArE
	 KoTu+Rc1FSLkTX3peN9qEH47PqC4L5IzxKSSc34Y5v9YWzL7sz+1qdjN9SYNQ9S0ExQva
	 LFc1aXrtQ7uOPRKUgtFXY1aYrVh2RBZQaYzK61aZeZGsdf09CxqUaJY8ngVBzi+Auiwpk
	 OdS/ALj0lrA/2JZo1EKDlK572miof4X8G6h++gPqr8b7WuJowlnEzT6lD60xNZsJT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBsjoWoC;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07309606A331
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07309606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBsjoWoC
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b597143a81so2923394c88.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170545; x=1796775345; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
        b=VBsjoWoCPU80nHt52qtCFqr0ETNwsmyPdGgJFeiaGUQ9V/X3GjFdZPcn7VZB2aLK3E
         9VpTcst0D0Fd7bqtTEVn3WWVchVA8l10aSVcYsCK9m9NqpIF7E1E2dnS7eHFWMjHQn43
         MNxYAQ+YtudMKGrxnWtqhJmWUDNXf1Cs7A5oKEYnZynspY+fX2/BvSdKK4Omy/w17AUk
         o5vgcrntd6yW418Q3uIqjVNGjh2Eb2h5xRBKS7LzlrhM2F5MG9Ig14vutViXPEWecVZW
         1+ef9x7ctAII0Tv6jRv50Vwxc+0cd/wuq5qQRlp3ZrzQHzErM5n2RYxyP14Mjk5rlU7P
         2NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170545; x=1796775345;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LdA1LhUGlD07tF3BgWzLrf9/codsyRCESkGjX3jbdk=;
        b=zaybRh+wW9/nTsTRn22u9jT8YFe67PiYs0kHoGmLbwsgk/Dw4XrY6AHY3IVq2ffK4z
         /kxfg79vC7IOtiShl82l55qLE6GdSHoQBkPA1uVWqo9AWKw6K8CZt4fkJVKMjjXHVsUi
         h2P+6JmW2OZzwhd42afo47AefBdNV33HdZBEpii/GEjqdcSG6KQv0DfQPuJ4grIdp/e7
         fXFPira6L3zX7QUyzUQhDmoQIkwI0974G361FTE9xRqiRBLQlUEkN4fmta2gtoShwHFH
         LjkRmDtCaZW3sDMNUMvlo78smMzWxlyQJNAqk/4wh+SoHT4Do4R9ayheNNzpl4uD2HVE
         rYlw==
X-Forwarded-Encrypted: i=1; AL+hErFMcHJPtMoUoVLcY+3xzVmwRq35EUsdZwDgYDMwRdhUNoxAJHvtz+KdnWjXUaO9HkAgjwYYQr73xZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gEX6B0vKkLwivOgtcoJ97iJcvud+tnniuJU7VKKLt0iA+bMWz
	vjRRPbbiSEIA0PMJDr15MtK80ERb05NnnkXAgtByQ3lj0NyEVLUaniB0zWmsoPKnWsZWzC+HUSf
	b4KSh1Bso76kUFw==
X-Received: from dlgj1-n1.prod.google.com ([2002:a05:7023:e41:10b0:1a7:2bf1:46cc])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:f516:b0:14c:8461:b3ef with SMTP id a92af1059eb24-1b5568fbf43mr32215679c88.24.1796170544759;
 Tue, 01 Dec 2026 16:15:44 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:46 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-17-wusamuel@google.com>
Subject: [PATCH bpf-next v4 05/10] kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl
 to /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Symbolizers such as Perfetto read all of /proc/kallsyms and keep a
sorted copy in memory to resolve addresses.

Add the KALLSYMS_QUERY_BY_ADDR ioctl. It returns the symbol that covers
an address, from the same sources and in the same order as %pS. BPF JIT
symbols are hidden when /proc/kallsyms hides them. query_flags must be
0; it is reserved for other modes.

The command uses 'f' 0x31; register 0x31 in ioctl-number.rst.

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 .../userspace-api/ioctl/ioctl-number.rst      |  2 +-
 include/uapi/linux/fs.h                       | 13 +++++
 kernel/kallsyms.c                             | 57 +++++++++++++++++++
 3 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index f5dbb597257a..d9b66e7a29b7 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -250,7 +250,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
 'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
-'f'   30     linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
+'f'   30-31  linux/fs.h                                                procfs kallsyms ioctls (PROCFS_IOCTL_MAGIC)
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
 'g'   20-2F  linux/usb/g_printer.h
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 19978ee7950b..27e43689d206 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -676,6 +676,7 @@ struct procmap_query {
 
 /* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
 #define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
 
 enum kallsyms_query_flags {
 	/* Match query_name as a prefix. */
@@ -719,6 +720,18 @@ struct kallsyms_query_by_name {
 	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
 };
 
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 /*
  * Shutdown the filesystem.
  */
diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
index a47ffcc73d1f..c5cf75dda3cd 100644
--- a/kernel/kallsyms.c
+++ b/kernel/kallsyms.c
@@ -1204,6 +1204,61 @@ static int do_kallsyms_query_by_name(struct kallsyms_query_by_name __user *uarg)
 	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &bufs->m);
 }
 
+/*
+ * Look up symbol from addr. Copy the module name under RCU, and hide BPF JIT
+ * symbols as /proc/kallsyms hides them.
+ */
+static int kallsyms_query_addr(unsigned long addr, struct kallsyms_sym_match *m)
+{
+	unsigned long offset;
+	char *modname;
+
+	guard(rcu)();
+	if (!kallsyms_lookup_buildid(addr, &m->size, &offset, &modname, NULL, m->name))
+		return -ENOENT;
+
+	/* Outside vmlinux, only BPF JIT symbols have no module name. */
+	if (!modname && !is_ksym_addr(addr)) {
+		if (!bpf_jit_kallsyms_enabled())
+			return -ENOENT;
+		modname = "bpf";
+	}
+
+	m->addr = addr - offset;
+	strscpy(m->modname, modname ?: "", MODULE_NAME_LEN);
+	return 0;
+}
+
+static int do_kallsyms_query_by_addr(struct kallsyms_query_by_addr __user *uarg)
+{
+	struct kallsyms_query_by_addr karg;
+	struct kallsyms_query_sym ksym;
+	struct kallsyms_sym_match m;
+	int err;
+
+	err = kallsyms_copy_query_from_user(&karg, sizeof(karg),
+					    offsetofend(struct kallsyms_query_by_addr, sym_len),
+					    uarg);
+	if (err)
+		return err;
+
+	if (karg.query_flags)
+		return -EINVAL;
+
+	err = kallsyms_copy_sym_from_user(&ksym, karg.sym, karg.sym_len);
+	if (err)
+		return err;
+
+	if (karg.query_addr > ULONG_MAX)
+		return -ENOENT;
+
+	err = kallsyms_query_addr(karg.query_addr, &m);
+	if (err)
+		return err;
+
+	return kallsyms_copy_sym_to_user(karg.sym, karg.sym_len, &ksym, &m);
+}
+
 static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct seq_file *m = file->private_data;
@@ -1213,6 +1268,8 @@ static long kallsyms_ioctl(struct file *file, unsigned int cmd, unsigned long ar
 	switch (cmd) {
 	case KALLSYMS_QUERY_BY_NAME:
 		return iter->show_value ? do_kallsyms_query_by_name(uarg) : -EPERM;
+	case KALLSYMS_QUERY_BY_ADDR:
+		return iter->show_value ? do_kallsyms_query_by_addr(uarg) : -EPERM;
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

