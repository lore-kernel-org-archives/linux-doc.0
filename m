Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005850;
	b=OSZAq2X8Mn1f+g1KnAY+CUlKA7tT63Vo9AvwOeVMHBjo2P0iDD4bzbABm3lDz5Bjkk97
	 hlyqW0QwskdLAPF9gwZj5NjcNBy5YDqV1S4R7l7pIsfmOkBJqFNMcTasaEeqHQAjCBFR5
	 /v46o4DEl+I/l9zejIIfe8aija1B06lG4emvb6JZ98asn4Av/tEsmnjkupEmTSHGiDhk5
	 b73rHH8ybPRc6zr6KhlZhHzF6+OUNdu/I4MjeuCifUeMgJvVnBiVbk6EH/O/tXbfj/q52
	 2KZA2N6YABX7TRgC5Lg8/jkm5G+6mBusccB57NQztt3o+/oYhGNo0jNplHrlrMkpWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
	b=rdaoAejQcIX1N2jPzTJl+J1DuIwXWdACFjWiddBQXNPQ9G0ONt4mjV3XgkLAn/kL6paF
	 utduOdQ2ua26xt4qTmnZr4+ygbQt0/SPETg5+jlR/2NWY0nIycsWUYe6/9WxhqYXhrfQb
	 GP6p/FS0J16A3RRjXja8v/kfVGWiziVHayZkfCEHKM7+Ru4k5qxWFdEE+De19yNxAokcL
	 RoyMEWwHA1s1vJeGm50NlN8TCxZvcTlM6w+BWQO9XIjJoA7i2BE9Tiw1YS1+1sb8wZMhT
	 U6pELX6RaN48ZuojZYD3Wi6CdAVzahOrbY1tH23paEkpZ/YiRXfxetw+KnlLyL8oM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CFF606A31D
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4372104a91.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005849; x=1796610649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=AiOoF4yD85qOQ/XuUu0fFMy/rBBF6b/wGXyfdrsvtKHP1XGCK9TISGGmO9ii5ls4w7
         ULuVkQ8vAxiShYWjiXFwQAMXxuuC35HNJbCViwtmE8QnHMynmZqwohrgwfSvDclpJpQG
         dVbWiL3r9ycxELKGoDRGWb0jrFrJkMjhqgM8EP2Vlu74txkC7+3+iblLFaT557qofJKF
         czXpGLepvFG1TDDC1c4Bn82Hx9ON6VrHEgi8JV2/dUOWgcROTF5JDenwxznu8a2sAhHU
         u+5oOZJ5Z3RJWLc8hwSqhys+iviAV9H0DDr7CBVZx6chqVvZe5gCwxzQNUQYtrDSv6Qg
         fBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005849; x=1796610649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=Eu2B3C59dC9h7QhNQmAAQlu34a5acqk3pEuD3EfFVtu47lwYeD0mUfxcOKzAwTGeAS
         DSup49/57FKDSEb/tAWfqeLOSXq/p+kKyzfV4FaYfPvHAw8XvmvLlrnNBsM0y4uh9sHr
         uaNtEkyse+xWXJSM5mRTU99Tjf4yo56/tZGmZOW7+oLX0gv5G0aUnu13rirD9rRobH0w
         xc7mkGyPJ9vdqrAujy5l6KrV7BnXo9X5GhnZ2cXHBiriTevgoXPjAs8AM3MMWJbd6ZB/
         0Iy62d8X7aMcDkEIRiVszV++/10AL7nGWV3gfkw/fnwcQiEuu09VcxZ3J4zRX4CMNQ3Z
         L3hg==
X-Forwarded-Encrypted: i=1; AL+hErH9P7eZoGY32jKCxM+VpeFpFnq1pPtBJOL5cf+fKGEN/qnHYT5SH5YYjQRt30nVL69lcJNHqzxAx7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Y7AmXoQwZCbs1AitilW3LzyH/Ni5d38BIbWTUNxToRpM+3Il
	gTzsGHGLMTppU7ZJJdHSOywEXRPhFLNcywFHJblu6aNiVgqIjAMLpwjdB7nDgbOBZ30=
X-Gm-Gg: AZFdTZdHKvYGpFmCqtqtpf5u8Y+0xuPmUGVCESQ2p9d06sZc4PgG+KFYWyFsEGp0g7V
	rjhw3EkQWBH9An8TpHq63RBaZjMT3KdAJZeOoXPss0tGmMS+eObnvkohxKeLHF5nvXCeFmOGogU
	S16rlTCuTTd/OCYqP//dGXVxWJk5DitL2f1L/gFu3uO4twygL8ucMTaZLAAzP3N5pKyAG1TeBVQ
	st120Ro+3OovaQFukHN6ICmUHJPfV7Jyfn8c6JIpzKVQmEU0yO8sQ0SPlzlH26dyY/HWtfyR8zj
	lPerhRZjIkWkFYcKcZcWDGhxYZDGngubf79IISvRljcxXvOsz4Lh2UTPVyK0Qf8HxVz3CJW18Rz
	gA9QmKGEruKFkjLnDV9UL7j6dN4L0uGZePUsgSD0zUT9+bGK6PoTgSXZta7erxh70xKFmYbDMaV
	DZ35pZK+17trcB1kfS3XR1H6YWjYUtHjRBNiq01QHxC6JpnZtKctO4l/xpJWaaMJzCI1Z0qVctc
	J8biyA8iNzSNlCF5TU2ktiXb1QJx9UrL+575vmqYkhHC4eWfKqEjYp+z3nqD6opwy2DJ1iPSW8e
	djQaaMvc3V8ptvjppFXo8i9RW88yrXi3ebdGvfKhbAelnM+D8kOowDRmzHPoAShqbqY8
X-Received: by 2002:a17:90b:39a3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b41cb20e66mr35197124a91.54.1796005849271;
        Sun, 29 Nov 2026 18:30:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:48 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 05/13] arm_mpam: Select PARTID narrowing per component
Date: Mon, 30 Nov 2026 10:29:21 +0800
Message-Id: <20261130022929.71748-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

A component may contain RIS from more than one MSC. It can use PARTID
narrowing only when every MSC provides internal PARTIDs; otherwise the
same request PARTID would be mapped on some paths and used directly on
others.

All RIS in an MSC share one PARTID mapping table, even when they belong
to different components. Select narrowing only when every component
connected to that MSC can use it; otherwise keep those components on
direct indexing.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 73 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 75 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2791d5368765..7cf4f4eece192 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,6 +2831,78 @@ static void mpam_enable_merge_class_features(struct mpam_component *comp)
 		mpam_clear_feature(mpam_feat_mbw_min, &class->props);
 }
 
+static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+	bool found = false;
+
+	if (comp->class->type == MPAM_CLASS_UNKNOWN)
+		return false;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		if (!vmsc->msc->nr_intpartids)
+			return false;
+		found = true;
+	}
+
+	return found;
+}
+
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
+{
+	return comp->uses_partid_narrowing;
+}
+
+static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &vmsc->msc->ris, msc_list) {
+			struct mpam_component *other = ris->vmsc->comp;
+
+			if (other->class && other->class->type != MPAM_CLASS_UNKNOWN &&
+			    !other->uses_partid_narrowing)
+				return true;
+		}
+	}
+
+	return false;
+}
+
+static void mpam_enable_set_partid_narrowing(struct list_head *classes)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	bool changed;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->uses_partid_narrowing =
+				mpam_component_all_mscs_narrow(comp);
+	}
+
+	/* An MSC has one mapping table, including when components share it. */
+	do {
+		changed = false;
+		list_for_each_entry(class, classes, classes_list) {
+			if (class->type == MPAM_CLASS_UNKNOWN)
+				continue;
+			list_for_each_entry(comp, &class->components, class_list) {
+				if (!comp->uses_partid_narrowing ||
+				    !mpam_component_shares_direct_msc(comp))
+					continue;
+				comp->uses_partid_narrowing = false;
+				changed = true;
+			}
+		}
+	} while (changed);
+}
+
 /*
  * Merge all the common resource features into class.
  * vmsc features are bitwise-or'd together by mpam_enable_merge_vmsc_features()
@@ -3206,6 +3278,7 @@ static void mpam_enable_once(void)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_enable_set_partid_narrowing(&mpam_classes);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 90430bd208ee8..25744cefe43f3 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -371,6 +371,7 @@ struct mpam_config {
 
 struct mpam_component {
 	u32			comp_id;
+	bool			uses_partid_narrowing;
 
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
@@ -515,6 +516,7 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

