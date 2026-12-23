Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997272;
	b=TAhUQJ1nVBmriI2LSL64TTpdlkyvbYDmB/Weeg7eF/4AqVh11f4pJ4hH5L4JyS3B7qVz
	 2XujWqmTc0GoP8nFdqVO5Lmf1s1xy/iXTai0BIAdfqzz+CJxOuc2L/1VP8rqSxbq93dQa
	 latoYJiZnX1BUJrzrCbAa5KFK/3tXrGzA8RyUC6eEm3m/A0oOvrdch8ETsKlMvBfZ9ljY
	 +rJnCZpyZzmnaC7pUZNob3FtDDCy7hS4h9dtYjKWaF//oMIbfrHJZ/ZTwFqUgLwdXgzf3
	 aM00a9QS+Cuow71EMUYyNmAQ8KlKfyHhxpJ71vpWVqJmAfzhtM8U4xS76VOBYihW0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
	b=vghkqty0lmlFxsuBKg+RsABp33OydY+HCDCRuW4hSKVkwGTYv+YPzhb5XFQ5f5rxVgO2
	 6T2W4TtqBKAhvgIrMYUX39VVXHnkv+7j3/sW/JyLO2IsUjvyYYimwWnVDNn7QFvWMeKZS
	 2pNOJVsXl2hz/V+Q7L7xMS+ZPkq9r28aU2poap9qQbOHfazce0VWdRuC4/q9WftO1kfOn
	 kgRAfiwDD0Dyr/FL1oRaII+Fl6k0x4uOp4SqKaW0CzAAqtXKR2qsSACmwhukew4g0PqRi
	 1f30gxTOGTMqItiEAsKNf7VGm7dZRdxuYLipUoaFHNyFBkmWT13evbUsa6vbz3h+8Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB481606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB481606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so627946b3a.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997271; x=1798602071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=hmJk4cRJ3h76AUxgsqZwO9xPos/t9/kO7dbdDinTAtnLlkstt/g0rQ5VZcRJ10tBoY
         HFVhpBFxJSBlNpVchZ4DnlzOkrLJcTgt9ljIMdffMGXu0of4YAhK77mlBPo2l3j1vnAR
         Jpo9uE2kXgY1rk0IfNbYMLuajNe/topttsoAZl+WYUJrF0UpBRed6fUBaCCM1yFaPFP5
         0Z8+j92D6YW1QBxTwQaLYGknyCCVCL/ntPna55k+knPw0ZyMoUpezNqA6mbwuDavJTs0
         87uxa9iKuYPggpSwNglEk2a74UfZUmqfYqB37JJszbJ3j/wY8ICXJSvFjNCghHrYovJg
         q/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997271; x=1798602071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=ZQyG/8HZ6osBHVprC0hIaW6usXD9S9MGttTavVQUOR847IxemX6Bj0cMJEY+ezClW7
         EMMi8igcQNDgv4i/AqmW4wwLH7AghTqeHVLk+aMDKxunWwhC7d9yQ642Q31nxbRCWhIp
         7VkWOp9d4dNh9Ljkb3RDlvsc7aDOqosUF4v13j8KZNx5JvMstT2EtgeKNBSTlw1FSJSQ
         ITy+X+ThClcGKZhPYw5aupUI0lmi2DAweZH49TeNtejHD30GMgGIQ1RGU4daoLoO1oAL
         /SuYd5qFNXLcsyyJGRyk+iUNUZLy8fgxLtewwH8hTBQb3f8quXz2r/9anqjAFUJoYLfc
         LOrA==
X-Forwarded-Encrypted: i=1; AL+hErEQGpLQVHydt2qqsqNvBoTAv6uHqupEXYd0+x2PnFDbdrEMB/oGe/YGFVExEbEmhV4EUijCJNpFzYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdxeeCB5h896IozIJ0hlNsasrq2hyh8BaknRsoFDGXi2G8R1pf
	e/TmMEAbaaHEScrUzO1Ys8I0CCBAf4G3cqkXFyJ6Ku5imKMCDu9GFF4bLxN1RFFcyhA=
X-Gm-Gg: AZFdTZc28hoAdocc4FHdIwReqCvIojzOB8NwUc9N23QiVdFLr64xka7jN9/qUF7IN9i
	Y3opkx83/mC+B94Io926bK9dM7EYxxIwNoPaEtezYWYs/ZE3kXYjCmKggVSibd1AhaoC+qPUIep
	PqyHIS67KVOuiZ8RmlnA6WNfuBgtx+9L5r1Z+Gms8/5mx3QfsGWuOp3uwGgdlIYWHSXTk2tX7ww
	fAo3hVGrfrYREqzZKGLpPE1Rr7C+kaVcVBxzlx1jqj/tHK/fLLX9zq3kV/oqtUpTJo+nGZQ9kiY
	h2hssjrWkeJhenjMPjqJ2gf6s0MdXhfzK4YjqVq37uXNWQPWbEqWq8EkYZYQx9fYI0dRQxn/HxP
	iV9yyYpL0oe4LYvuwr5npAyHcrad70jTNDDzSlH/6C1lh3F/fuN7A7xg2BHSvTveVjJ0+Hvp4JK
	pszMzQONySKqKmcxOWko0KX3YJTypGIlcTDXviVp4fDNXG72RsA6vsRsM9C8kvUtXkduHx8oEbb
	lME7VumsmwL5pMVodbK5p+nTkVVZTb45SSTAAQaQW2kFPsQqgVole1cS5e7NlzWa7cvjY3ONph7
	pboNU8LT++u0raAhyzZ0OOp7dR+6fTMZOEwNn6/iq5B3wA0Ew1kZsBZHvVXFomzViy8VsDTWA4x
	NGVAaCo4pVkhC
X-Received: by 2002:a05:6a00:22c5:b0:8f2:3b60:ff71 with SMTP id d2e1a72fcca58-8f274d80b04mr3933177b3a.19.1797997270976;
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 10/25] arm_mpam: Use the smallest internal PARTID count in each scope
Date: Wed, 23 Dec 2026 11:39:05 +0800
Message-Id: <20261223033920.69380-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

MSCs in a scope can have different internal PARTID capacities. An entry
must exist on every member that uses it, so the smallest table sets the
usable range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 35 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 ++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index c94dfcc98..bf62b5cb2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2881,6 +2881,24 @@ static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp
 	return comp;
 }
 
+static void mpam_limit_partid_scope(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+
+	/*
+	 * The driver assigns one internal PARTID (physical) index across
+	 * all MSCs in the scope. Each member needs to support that index.
+	 * A direct-index or unprobed RIS in any member rules out policies
+	 * on this scope.
+	 */
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		list_for_each_entry(ris, &vmsc->ris, vmsc_list)
+			scope->scope_nr_intpartids =
+				min(scope->scope_nr_intpartids, ris->nr_intpartids);
+}
+
 /*
  * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
  * component uses more than one MSC, its mapping must agree in all of them.
@@ -2895,9 +2913,12 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	list_for_each_entry(class, classes, classes_list)
-		list_for_each_entry(comp, &class->components, class_list)
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->partid_scope = comp;
+			comp->scope_nr_intpartids = U32_MAX;
+		}
+	}
 
 	list_for_each_entry(msc, mscs, all_msc_list) {
 		struct mpam_component *scope = NULL;
@@ -2915,9 +2936,17 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		}
 	}
 
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			comp->partid_scope = mpam_partid_scope_root(comp);
+			mpam_limit_partid_scope(comp);
+		}
+	}
+
 	list_for_each_entry(class, classes, classes_list)
 		list_for_each_entry(comp, &class->components, class_list)
-			comp->partid_scope = mpam_partid_scope_root(comp);
+			if (comp->scope_nr_intpartids == U32_MAX)
+				comp->scope_nr_intpartids = 0;
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 53de5d3ba..8bfc67997 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,8 @@ struct mpam_component {
 
 	/* Representative of components coupled by PARTID narrowing. */
 	struct mpam_component	*partid_scope;
+	/* Valid on the scope representative. Zero if narrowing is unusable. */
+	u32			scope_nr_intpartids;
 
 	cpumask_t		affinity;
 
-- 
2.39.2 (Apple Git-143)

