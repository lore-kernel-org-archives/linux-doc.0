Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802886;
	b=UceT7RVSbQ1h+3rtYxKIne/sVH4H8SfQJy5t1IxbrCZIjtKyka0qU5TkjDlHB9qarQa7
	 I9FX32VemoxED4yZbK9hje+TBh7HwBO/HEo46zH0Uaz+uZ/B/G2KGD0i3SEFQuI5VueYd
	 SE9wrrcHk3yNkXC0mhg8GPPRT7ZneIjl5AxUwNI/aIctF5+JwJtCY8zOZBTJX/PJBnRpf
	 yX8LRSJdg2pxBHAID9/6MEVl/Hg1mIH7QlgEFvdgfMS8qNcX7zZS0957iIyDZ4TWXqdfz
	 8YiG1GSKDcgrSf40yzPitxuzjGgvnN7QSa3IzASLsgbxPk6kzjPWikf9F0y84EYrvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
	b=DIjo4odq52GBLs4aLwBRIB6UAVGHQi83dPJNyAWEUJHBEF5ZiI/d0ILBQQocVR0lAkO8
	 /PnRhEm1dEI3/dmtmCSIYeVPGn86YL+Wy8U737a/HJ+YzuhuFZbvR+dJkd4Z4+KJGTpOT
	 KvVO/xItH47wO4l+SeR29cINZe5Tf8qI32AJ3SgGAVUn3lyaEeRYy8khBiYcXobFVVnAb
	 lii4aJH9PeAzcHfzOtMoLN26HBCaAFRK6m8vwYOSYwuX6qOAjzwIbsV5eyAz8+hsFvYKl
	 pr8190rkxN9FUsnp98Ddfhd/TlWivgbPX3FAisGTOIzBRQSmxfMJYEfT4ejR1lv8iNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ADzod17m;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C309D606A338
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C309D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ADzod17m
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bdbso256950f8f.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802883; x=1798407683; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=ADzod17moYQFH35g9RUAaeUUT85M5imXR54BouFPN7hSRd3Nwxs/mY3c1V7MqUzWzD
         /lwwdHbxeJ82hZLxXhZk6Lo9sg9WHxHWwqWwD/mWhDDTrt0MCU3IAQmCoCJntQBUCY8x
         rYH1VS2RbUCzLIqXoctv7DS5S6ir9hjZPLsIk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802883; x=1798407683;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=vDZqCWAWWsQuAlgPihGRAxnudvZT05mU0H6FnkH1M+pZQICaSjoLM42J6cs8reV+gl
         fMoAEIDhxf+GGSXsLKQwJpArlmvC2ufDIgMAF2u4JLv5WmjXy/dgm1CwWFTbsdTApawO
         wuRwFd+OKYM/iC9Su/TKgX+DdKtmX7k0m8cUZWGNbrqutucCTN1qM7X5rLG5iaPE9yfO
         M7G4/JQ+vmMPgc5PT4XTT+/U9dmzJchh5k+ynTal6sSGdS1ZcQ4pxvCPTNRbQLS6TcQa
         dVQ/oI6XQ9IblGY1B/f/b+ZcZuQRRlNXmr749L3afVibOep6FK+mUeKGNqBq20KTWsc9
         DFIw==
X-Forwarded-Encrypted: i=1; AL+hErGc7bC1XWaS+sbpmNPUbyZudqFAsOyIJEFsrv1B5EQ+/UTYo8awipQl3rdIPqNqdoNs8jn/t4m9qIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZJ62x9obX5AJ44j++Gj7K8KtNQO/U3WQr2awXVVAO6Z4lZ76A
	sIuOUPQHGYtB1vw3vEbiWM2cgPRpvQESswH9M/20WMwYhutyxpUQWPDnd82KMZSNYxU=
X-Gm-Gg: AZFdTZfczUBW02URydzcsy3MSc/ubDJScafJ6BYqHnCafj938ZQ4jGZf05R7GWKiS3M
	rVIY930c2RATYPpWCJFaEsdaDFXa1C97rxH7RKOJFBhsxRCltoK4oA0BbHOXZtDyyhFhzIJZV7i
	1cD0K+phVE1goZQ8KLT9nuEdxuxv0ciSQRCq85aTho1OVDV7A2j9GxhHbRZNRK7PnUi5glmsFEs
	UtUJNdsf3us8qOhUJowmiWpoywx6iBmSkINThlDbI/CDrsEVpfmEbTy0J37NTb6kBjuTv9lEYWc
	C0EmObGKzDxXwPm1Fpx/we/iT1RcsQAx2BjYoOrvNQHdVgB5zGCOSLFMDxcGtJ72oOIgByYommx
	N/ybuLJn/z35OF3fkNGNhmNd+dZAQgBi3KHh+eSOwIcIHaoD/wcDEEp3WOiQvgdbZGeQJs18kFb
	2TAjh4lgQMbiavUDEPzjjYTBvHQhRagjpjDMsa/+sJysDI+sQMWHj1lFBzrkNL2IIPeOYzzW2M+
	eHsvk8lgpBZOoYvbMOc1CEZwsgFLaDvdsKbskTrfpb4uyGtbev1Z3J99J+tl4b1gDDIaRChEyRH
	77txzLdUG+6MpQ3tFvv3nPlMKjTs8kHmRZi5cDFZlv8ge2xb0bc779pGigTtfpVxKmpnk4DL3W3
	u24NMOy1ZJuUnyjzaHEZZow0mlkuZQSTs/tJZeRoBTVR2Pt/uaCu97dMtYFhqAN1eXnYJIko+OV
	PTeOhVYsCEyO3dxp3yhgpaYPKYN76ymFdIOJXCYBuyHPNpf7fB+83KUNDBesJIoJztjHr8atmnC
	RK7+EoSzfPR41YQEuZMZN0VS/NuydiTigrhefSOFAI=
X-Received: by 2002:a05:6000:2313:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4eee1dc6be6mr11260398f8f.37.1797802883263;
        Sun, 20 Dec 2026 13:41:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm4150785f8f.7.2026.12.20.13.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:21 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:19 -0800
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
Subject: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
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

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail, and it needs to stop
if the new kernel can't give back state that a VMM or service handed
over.

Today only the process that opens /dev/liveupdate learns whether the
incoming sessions could be deserialised. Opening /dev/liveupdate to
check would itself trigger deserialisation on the first open and can get
in the way of the real restorer because the device is exclusive-open.
The collector polls procfs and sysfs, so it needs a result it can read
after the event.

Expose the incoming deserialisation state as
/sys/kernel/liveupdate/incoming/state, so a collector can stop the
rollout on state=failed.

LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
an attribute group, so that the next patch can add directories below it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/luo_core.c                  |  2 +
 kernel/liveupdate/luo_internal.h              | 24 +++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
 7 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..928459c95d81
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -0,0 +1,22 @@
+What:		/sys/kernel/liveupdate/incoming/
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:
+		Incoming Live Update Orchestrator (LUO) state.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of incoming LUO sessions:
+
+		"none"          No sessions were handed over.
+		"pending"       Deserialization has not finished. It
+		                starts on the first open of /dev/liveupdate.
+		"deserialized"  The sessions can be retrieved.
+		"failed"        Deserialization failed. Opening
+		                /dev/liveupdate returns -EIO.
+Users:		system monitoring
diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..875e1f32d5e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index b73e19587f7f..1db58ff72bfb 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -12,6 +12,7 @@ luo-y :=								\
 		luo_core.o						\
 		luo_file.o						\
 		luo_flb.o						\
-		luo_session.o
+		luo_session.o						\
+		luo_sysfs.o
 
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..3519ee3fa201 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming_stats luo_incoming_stats;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..964261c55975 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,30 @@ struct luo_session {
 
 extern struct rw_semaphore luo_register_rwlock;
 
+/**
+ * enum luo_incoming_state - Deserialization state of incoming sessions
+ * @LUO_INCOMING_NONE: No incoming sessions.
+ * @LUO_INCOMING_PENDING: Deserialization has not finished.
+ * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
+ * @LUO_INCOMING_FAILED: Deserialization failed.
+ */
+enum luo_incoming_state {
+	LUO_INCOMING_NONE,
+	LUO_INCOMING_PENDING,
+	LUO_INCOMING_DESERIALIZED,
+	LUO_INCOMING_FAILED,
+};
+
+/**
+ * struct luo_incoming_stats - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming_stats {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming_stats luo_incoming_stats;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..382177c1bc04 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming_stats.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..7774e46de79d
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
+#include "luo_internal.h"
+
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.attrs	= incoming_attrs,
+};
+
+static const struct attribute_group *incoming_groups[] = {
+	&incoming_group,
+	NULL
+};
+
+static int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	if (!liveupdate_enabled())
+		return 0;
+
+	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
+	if (!luo_kobj)
+		return -ENOMEM;
+
+	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
+	if (!incoming_kobj) {
+		err = -ENOMEM;
+		goto err_put_luo;
+	}
+
+	err = sysfs_create_groups(incoming_kobj, incoming_groups);
+	if (err)
+		goto err_put_incoming;
+
+	return 0;
+
+err_put_incoming:
+	kobject_put(incoming_kobj);
+err_put_luo:
+	kobject_put(luo_kobj);
+	return err;
+}
+late_initcall(luo_sysfs_init);
-- 
2.56.1

