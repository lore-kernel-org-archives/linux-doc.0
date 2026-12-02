Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170553;
	b=AeEY22dEQrJ6KQZiy9TnqkeYeJApMX4dx+BlMXKb+jU6071/25GW/cDs5+ffbxDK+AAG
	 ZZVLbCV26t1bHle6Bw8Gywn93U8WaBeKeG8N13xXpVgZxYYt4cUPTjaP0I0u4eu/gm5nn
	 mLSNVf8kxf7bC/zM+atZqTW8+jh++SvfsLsN6QsO8dQ6g30Ftyu03i45a3QEfO8ImGy+L
	 w/V9mbYzs/ibJNpWeXDQ20dLHe1Za0deB8Gyvb6+d50JW9b/xyLegHuO2PvW+2xRDRcOO
	 X22Qdz3Fp4gkJLBJvmbesS15fjpWgXrQFR30tpj2cRze2VpXTUFUAWlUEoi/nUn13UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
	b=bz8cMcsTe7gr63cq1ROd6HuBvgGpRmuk85/bnAkqhN9ayVVXSjDlowhHmwz340TL/4wV
	 RzYrfiGrFrWk36uCHDMSwL2tP2DmofccvnqvY6YSEDwyvxrMW24bC3TeAOIs6RvDXjxg0
	 b8i601YIvIMTO64DDIhUgRezrm495VWzKrxNvsaTs7OK3vxgJAlj90tDgpEMpWgx4e6sg
	 rRwc2RlrRtycEkMhvdEa48RCnclyTK3jGRKSnx2kVNypiQrjH+bA/Kjicnqsu/mKAlQoD
	 NSnbVE506miS9iCvKnKaaqZ+DyORSu3+LVHkv1NB0gJOCJMayg38gPOFvPPjGVOgaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B480606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B480606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so13770108eec.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170552; x=1796775352; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=VVbrqLD0MK9ru6SJei9kIDl8a1PF9FnSlCONofcGvNcWGMIYk9czeMRXKfaNYjNRAb
         2Y/PcB18Zs95QqfNcReBvwPNOQ4w0TNPGp+ROdwXtwCoUUAbs3AOgBUE6QxnYivM3f1+
         NoXAVb/XVRv8qK44e4iJCTEmXiuSl54sxdahEUTpL0FLF5sWitXoaTzG7I2TM7aYDyWn
         GpzWiIg0f0e8SYtag0NTgn6o4bwIcGVWvJE2yIDesi6JMpwkB6rcsXz4fea81KQAcm8/
         iukP5ASEsdilUoAKcEslotX9MKK3rRsafFZFk2iiLD+y8FRmEbDpv55v/OUmqihSubxZ
         H3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170552; x=1796775352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=BP1gj3sRUYuft0wwNdvBafEK+JwkCd+PJNdTKP8a6jeNvpqZjWA8bMqEQSQQjmDQJ3
         8XZ2uZ7ltf5qMDgAUNflwxnxxwOlAJgPaCepqhP5Ij0EzL73RnCxCJE9cbG0t4ejBU29
         SKqyJSIlbC0IrUPPrDd/ENr88Y/GOVKoWo1lR8aLPamCKm7P9IHm6o+Q7dZ0Xiuce0ek
         eAxRSuBkQyn7pFrv4l8Z1yBiJS8EQ1QbX96SBX7Ygbgm/XPQVehl3qZx9x4L5iEfy8zg
         o5rejxKMCrSTSVb8B+PG3nX3rIVXkYE6OWar+dxSYTIQ3G6Hpw2fImtTwU+v+7OtNZdP
         Eh4A==
X-Forwarded-Encrypted: i=1; AL+hErHJrsRiMfgeusyZwJbHxmJTOUohE532yzb4uGBhJcrAWRFr+p0G7kzAF5tvjYIalrxWUUoqwtI+WUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bLXtE4dwM/CPmHs7zaqciRk7yUKGMbfSLL8a4eRuASbIpDlbS
	6QrtQa9yqzrEaNaalfhfPJLYLzEt48P4aHMhK8BYw+kraBpz2ALIHSLehjmgFAaWUYtiUj8ggO6
	7eRlBDuxrpqUNog==
X-Received: from dycnr5-n1.prod.google.com ([2002:a05:7300:e9c5:10b0:386:cb22:2e5e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8816:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38570451daemr40037410eec.19.1796170551171;
 Tue, 01 Dec 2026 16:15:51 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:47 -0800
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
Message-ID: <20261202001344.2721429-18-wusamuel@google.com>
Subject: [PATCH bpf-next v4 06/10] docs/procfs: Document KALLSYMS_QUERY_*
 ioctls on /proc/kallsyms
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

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/filesystems/proc.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..442aae9ebd9e 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -761,6 +761,7 @@ files are there, and which are missing.
  ioports      I/O port usage
  irq 	      Masks for irq to cpu affinity			(2.4)(smp?)
  isapnp       ISA PnP (Plug&Play) Info				(2.4)
+ kallsyms     All kernel symbols (see text)
  kcore        Kernel core image (can be ELF or A.OUT(deprecated in 2.4))
  kmsg         Kernel messages
  ksyms        Kernel symbol table
@@ -1368,6 +1369,14 @@ Provides counts of softirq handlers serviced since boot time, for each CPU.
     HRTIMER:         0          0          0          0
 	RCU:      1678       1769       2178       2250
 
+kallsyms
+~~~~~~~~
+
+Lists the kernel symbols of vmlinux, loaded modules, and dynamic sources such
+as BPF JIT images. The ``KALLSYMS_QUERY_BY_NAME`` and ``KALLSYMS_QUERY_BY_ADDR``
+ioctls find one symbol by name or by address without parsing the text. See
+``include/uapi/linux/fs.h`` for their structs and errors.
+
 1.3 Networking info in /proc/net
 --------------------------------
 
-- 
2.56.1.911.g883d8bcb20-goog

