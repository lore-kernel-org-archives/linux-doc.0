Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802896;
	b=lvb7tGv/ENdxFlA/noUzWfY4eWisCc/jCq93m3N4N3TJi2C3eI/t7uQq0N2QvDfcPGhC
	 cY64P3zyrQGNKVLQOeHcIKkgT4wgyRQ4lWWxDDZTY5ltP+uc9sHLCptUuPszZinZudgbv
	 UB61iDk/AsFuYYQ0ZgVa0PhO+guvfb+n/qQbN0d5uHdSdW8S80IG8FI7c7lET4pNghokq
	 QROcNK5c688IUFJljS+EPj9A/OtIRUNG30owNeRxzyh6AMqw1eSvVoCsoPYUizGQfhcsa
	 ZKu0nI5rr6QkqXxa5ceeTlnUJed2ZYieE0aO7p5i+kDpMkv7qYFg5zmJ65QY9aKOAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
	b=BL7CEJpv1B1UcUspbwStOcIMrPCxU9ngkA9iQBXhjY3hh6zS1/FdKn7VfJAAVg1s4eSD
	 A6Fz9EWqUgIacI+CqOAtxc7KrGWgFurA+ZneZ6WLQzwwg5rERHSUii6OO5KtXLGHMI8nG
	 +9f8FZzkWF6cARosk6r9Ixb8jp2d++rPHE3CqANSKA7U59D2qQgry7xtDs2PRA0zKhFof
	 /KP6qqZOqzPox5ePqaV6C8/W3vg33L89d5gk+p9CGxGntSDx7ON+jmczMRhF8ZwZn6ZnY
	 ehEkt4EHrWxSnizWr3XDfSpLEuTMVI6vXgcRORLLKcECOnAhnIkRqDH8FuyIF2XQd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Uxy8neJF;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C696C606A688
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C696C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Uxy8neJF
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so24892585e9.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802894; x=1798407694; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=Uxy8neJFZqtt9Cse5nB/gR7u6dGrIAjHMfg3OiU1zmMhYleJm9QU8pSgK+E7MSUF+q
         upIQc0ggHmOdp2cnFxTY6FFJOAWNgodWKSYEy3EqbqWfTShtlgJ3uFhaIcFXuaMgHh3c
         rI8QfxrSuR2q3CZ3yROP0wG5cVryvF1NcKTi4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802894; x=1798407694;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=saa0hXNoCkLdJbQioQTv1jRFCZPOsN0HC+jGS1xda56aTmi5//vYKetE9mb+n58Ry0
         PPmq5HuhbyV/bLUVOdogepvFgbRb8GNxNYRCWuK5UAWqvZt3yAFSN8xeJXyiK0lFDZrl
         Pn2vSgKWks4jMClP9Vk+GMWeRrSrEgVwTG4EExKHsVok/Uguw8Y9EmqkyJp0Rnqompkw
         7FJqDZvtpZNsrLKJnQOw/iIoH0+RTvJw4XrPSir5bL4J1wFkdFsSag4DLiOjfcZKGcwr
         0ycceFbsuIB0H7SmldUa8E59LQQeEc9VhnV0P7cOGN7mlKMgNSrwGKlNfg2tG+bbr03M
         GbEQ==
X-Forwarded-Encrypted: i=1; AL+hErG7EelGnUQ6OqdmJeOJzTb2IXb01kZ0ardW0zVnklrb15o18IWtNcDI7pQB3tCvcMiY+9LjoVxV43c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7KVRWE3D7w9hNu8aLac7NJjvWBz8KhukN+cz4r+YePP/AwyXo
	tT7S0rlwCtJTYblEL9QFCcIOGrDcBjBr4UhH7vbyeaWwXnk/oYKAWRiBnBEuVSTPJ/U=
X-Gm-Gg: AZFdTZe5QScNwQq8v9ONahLRnZZUxTAMDk6JqsinU0aXAsPUBdK9jj/FX9c801ZOVdp
	xg/Gw1D8ci2443cs2W3ZzZGNB3wihllvY+cYbAO1yf0gEhDlrtpmFhGvp9KaPg8qfAaWkvs3yvx
	CDVGyyfsw9FK+PHrN8+FWlf+GDoeddQQLUDQvHx1GdqTyiiEkDmGlzmA0VTi9p3cqLT0Vy9YPin
	BUhcH/akp8ujHTjeE4xLNv4WZXpMTpAUprnpzaQ+Lzfm1gVqIkInqcHyOA77JAtIuJs73lmn3IU
	l304fh4EtXEA4jVBY+7OW2FXXiG7t2zJs/bbgFcuXzTzNXGIFuUIvasgKXHjqdgvaL00ZibolLl
	rI7nQ1SUAma0mROU6aCQ1VO6CobJWil1rwbqnNZzpsohJhfsJMHrk5IpT8LrtiP7ClVEkHU3oRP
	Ot/9TxnBeauaLtTGKlfiI978dHYnQXGiT8jm60PrRkjLP6WKPXZPS44pscRVUbM+coE1PX9ASDX
	T4gp9z2FUE9vslnDNNjbOw9Q2lV7rZ8bEHl5OoOEp7sstIKcOxGecP0XuxVhMyPclAXUzF1CJ7h
	8GiALL06zu+m0Lsm5m/pMxdVLVDth8sshFCZyR0+71VAI5v10tpostD0gvkRJOTKVco+WV+j5jQ
	77xrZXrNU65CYD6/W2LIpHs6MOUzXsECzlivxiFOsaxyFwZ5nvVz9anvGAOwW1VjwiUIOkktU8f
	uD8ZGJO+kPPXP7ZRMsKrOX54rtRCUAeN40zjiLSN6+qljelrRnnlus+rSZjcYOLsV2tUUSgHgZt
	nycl5OJioKTx2J18JeAECPHD5J/Q0HCK2CK0kc9wVE=
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr44155725e9.20.1797802893749;
        Sun, 20 Dec 2026 13:41:33 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm12584470f8f.34.2026.12.20.13.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:31 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:29 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, our rollout needs to stop if the new kernel rejects the KHO
handover. For example, if it doesn't recognise the handover FDT's
compatible string, it can boot normally with all the preserved state
lost. LUO's incoming/state reads "none", as on a cold boot. We log
"disabling KHO revival", but our fleet collector reads procfs and sysfs
and can't rely on kernel logs from every host.

Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
handover from an ordinary boot. "revived" means the kernel accepted the
handover and completed the preserved memory map walk. LUO reports the
outcome of restoring sessions separately.

The state starts as "none". kho_populate() sets it to "failed" as soon
as it is called, and kho_memory_init() only sets it to "revived" once
the preserved memory has been reserved, so the error paths in between
don't need to touch it.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. It is set up separately from kho_init(), because
kho_init() returns early when KHO is disabled, and a rejected handover
still needs to be reported then.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
 .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/kho_core.c                  | 16 ++++++
 kernel/liveupdate/kho_internal.h              |  8 +++
 kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
 8 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..f485c8fd994a
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of the incoming KHO handover:
+
+		"none"     No handover was passed to this kernel.
+		"revived"  The kernel accepted the handover and completed
+		           the walk of its preserved memory map.
+		"failed"   The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1f9facc38bd8..886e8a8e155c 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		"deserialized"  The sessions can be retrieved.
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
+
+		See /sys/kernel/kho/incoming/state for the status of
+		the underlying KHO handover.
 Users:		system monitoring
 
 What:		/sys/kernel/liveupdate/incoming/sessions/count
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 2535606a0d27..51ecf29599b8 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
 faster root cause analysis when issues only occur in specific kernel
 transition scenarios.
 
+sysfs Interfaces
+================
+
+``/sys/kernel/kho/incoming/state``
+    Status of the incoming KHO handover.
+
+See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
+
 debugfs Interfaces
 ==================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 875e1f32d5e7..7219e457b330 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index 1db58ff72bfb..39e51344a373 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -2,7 +2,8 @@
 
 kho-y :=								\
 		kho_core.o					\
-		kho_block.o
+		kho_block.o					\
+		kho_sysfs.o
 
 kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
 
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 22e4d11052cc..064ad54c8e91 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -102,11 +102,13 @@ struct kho_in {
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
+	enum kho_incoming_state state;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
 
 static struct kho_in kho_in = {
+	.state = KHO_INCOMING_NONE,
 };
 
 static const void *kho_get_fdt(void)
@@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
 	return err;
 }
 
+enum kho_incoming_state kho_in_state(void)
+{
+	return kho_in.state;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
@@ -2037,6 +2044,9 @@ void __init kho_memory_init(void)
 
 	if (is_kho_boot()) {
 		kho_mem_retrieve();
+		/* kho_mem_retrieve() drops the handover if it fails */
+		if (is_kho_boot())
+			kho_in.state = KHO_INCOMING_REVIVED;
 		return;
 	}
 
@@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	bool populated = false;
 	int err;
 
+	/*
+	 * A handover was passed, so report it as failed until
+	 * kho_memory_init() has reserved the preserved memory.
+	 */
+	kho_in.state = KHO_INCOMING_FAILED;
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 5c3cc7ad784b..e0eec4260d4d 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -22,6 +22,14 @@ struct kho_debugfs {};
 extern struct kho_bootmem *kho_bootmem;
 extern unsigned int kho_bootmem_cnt;
 
+enum kho_incoming_state {
+	KHO_INCOMING_NONE,
+	KHO_INCOMING_REVIVED,
+	KHO_INCOMING_FAILED,
+};
+
+enum kho_incoming_state kho_in_state(void);
+
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
 void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..8b9a70f171af
--- /dev/null
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * kho_sysfs.c - kexec handover sysfs interfaces
+ */
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "kho_internal.h"
+
+static const char * const kho_incoming_state_names[] = {
+	[KHO_INCOMING_NONE]	= "none",
+	[KHO_INCOMING_REVIVED]	= "revived",
+	[KHO_INCOMING_FAILED]	= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.name	= "incoming",
+	.attrs	= incoming_attrs,
+};
+
+/*
+ * Set up separately from kho_init(), because kho_init() returns early
+ * when KHO is disabled, and a rejected handover still needs to be
+ * reported then.
+ */
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kho_kobj;
+	int err;
+
+	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kho_kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kho_kobj, &incoming_group);
+	if (err)
+		kobject_put(kho_kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
-- 
2.56.1

