Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997196;
	b=gb1fws/BdIMtPylFw5I3Oa5y8rfV0O9OKgB/4R11/yEOXCNq7JUGNOy7ibKPKLLn3nsC
	 WKIWoMvnVjgg2mSx3qjmwAkBs3Cm6DLBZ8M76s72MT762wxVgN+kFj/J0wz3IFvvgzAHk
	 OL9j3Ln13sEofZ6jkiqRjzOLGtFpTKN4I72imteDtMuQcXtogGXCDGJgtELjL+qyk6MRi
	 kL0sj8zSuwRb2BR20+TG34uMiyGs2lz+DB/8T2YRO5Op/5SxVYCP8BCMARcymLmUDXUqE
	 us5xNwFRdNDos0EmYATQ0f62QVfwqkxF0y+gebFK7OBJ9wCRASCD9ae+nfAoP8k9xng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
	b=YSqzRMeQ/o+XkCra9DeJ1LdiMcePQhIWeVkBT2KpJL+gPrE+iOhLqfh3AgK4nZJphkK2
	 KvCTAuchvuT9KgETxr7jslT98xE0zw2wbXaAVKJFNYucmaE2s6FYBJgJ+GQi5RuyXKZ1G
	 X8S9/RNEK0bQVhSjuv7BmvdzWLtpyfUFfCc3FsMkASE2FbURMxRZiefRnfHfrrncKy1yq
	 xT8VsTiHnf9s7mslNzkm/xlxsuswhoQW7SWKgc9N5HpGf3BRbSOXvvXvqqLY6gFbyS0Pr
	 NbLXN1muczE8bZrBSNm7UurHGcHpl4Ln5jTvXxjW6H0U6WAbjcVZE3c43xx8nRNbGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZsE12uUq;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABDE606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZsE12uUq
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so737512a91.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997195; x=1798601995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=ZsE12uUqIOhMHbWgiu0yBiHf/pP0FpYfYHkc2s6iPDvi+a9NZobcDntbKJqEt+cj9y
         4i7JSfJ2WDI2xM1wSC5hbaKYHSkXwtalEFM0z1KQWmCIzTUx6BjyEzDv4uAHy31aShjn
         V50h6RqLs7TbXOSos0jheEtVVNBFaepEFDRhK9Qk+Nxk7zYFcH88WCVVeFSf9MqDg2sq
         Rb91OaV4LGoPZBnW9oUSrVxkBMn4LQxJcnyzmZ2duYWhA0SPixjaTX75XGh0eXoNXNtt
         xAwIrW/QYf9AoYkMMiD9L7cyutIjiS2UWE9bYKpC2V4lvl6XwbLyN4xDEgLTbZXpoICI
         c/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997195; x=1798601995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=1Pld5WnBCOuRqnafTqIcgpgUu4pSG3JczOLOz+wCSC9zd+chIix9mfO/TbXD0iByt8
         ARXvrk8WbcXCZgCwXgr1FrHBuFZA+ROF82lkv5EDssDjsOoFn9aBx1jPiA6u6KwgS90l
         6p8cztiZLtKRRp4JCVq5wlrOUxlttj6ER3pX1htnr0cXjTOE5FfuvU7yAA3CGN4KDMTp
         iuMNQ6fEI58MiFIs1UnwoIGnAbSpXfTdt8ZTraSzSK8LMrOu4hwGVAkAGPKddy/8ttOs
         B9HN8T2sl8JM4oiVgUuU7GUn/V6sbVA+lJym7pdgmkE/qnSJk/X+5bA8BgfFVSbchhEQ
         0zpA==
X-Forwarded-Encrypted: i=1; AL+hErHOD8UjtjYGKahMW9Uji67SF/tNdUYLrKvLy1eOtMwF0w55PqQ9r/dYCa3D6y7B+hMG+5HL6cWOWCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkxVPJfgNGLl0+IC+3Mhmm1auoVpVZd4hY/D7yM/QeJChuWqyc
	gtn0CeVA9v7CEJlDTW5AYeXn82k5vJhif828AlKTI5BJyILhcpcryZo66hd2/VzA8Ug=
X-Gm-Gg: AZFdTZfgLKCYfGIn1vbVXFPBhtODQda1+b8Y5eSn2XGPj7fE9jvuYEGczi7JaL7WRIm
	TJFko4AgU+826GyY4joaGhJwUGdq7tP/Zbo74+jPRChNIVCqK7vN1iOah2T4668ePa7T0rm0DKP
	/mhPmmZ3j3wGuZD4UzthVlFjnXIHKu+F3qjOEzrmQUnFlw9XT2ThFPuUilpRHdppYPTQ0PWVr66
	V4y/mrclWWwxFutZE8J0lISVuJQpOHLr1gQlqWKI8vlCvqYUhB3bMOY20E8Haw/QwcH0G5P0XJr
	g2OIvagDlhWwQT97i4T55qpQCL6/ZRy+MG5Sz+0ZndA3dqULGDVFQ3GYj6jFwy/XqZGiVV6QztP
	nT6TZZwQwp+jfLy1yd7VRsFbgB0sEzEQJG+hK9YaIGV/fPKHwIKUAwSJmZISD19CmV+1grOqaqS
	uslz4vTxXfnUe6cNy3VVg2M3mhQEhg8va4IDqgU0ogJ7Q48JRptaYVsk7EyVg9I500Anq+CaD1f
	+z9vXEuo3A+tVs8FlTfTj/qrbuj253c4c6YMqR+VViFZhTT2Mw25TT16jv5/vTZjPRWSUeGX/37
	upZf67mn3foYUOqC6YPZgArs5hxZ7O+3/jrnUEFVPgUalCS3ji56SZq+q+2W4/bWulryX+Kvc/1
	aO2FETxE7Lvs7
X-Received: by 2002:a17:90a:d60c:b0:3bb:a34c:ee8c with SMTP id 98e67ed59e1d1-3bbbb4a15b7mr3864830a91.12.1797997195386;
        Tue, 22 Dec 2026 19:39:55 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:54 -0800 (PST)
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
Subject: [RFC PATCH v2 02/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:57 +0800
Message-Id: <20261223033920.69380-3-cuiyunhui@bytedance.com>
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

Several groups can use the same allocation settings. Give settings their
own names and lifetime so users can manage them independently of group
membership.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Link: https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/Makefile      |   2 +-
 fs/resctrl/ctrlmondata.c |  12 ++
 fs/resctrl/internal.h    |  10 +
 fs/resctrl/policy.c      | 386 +++++++++++++++++++++++++++++++++++++++
 fs/resctrl/rdtgroup.c    |   2 +-
 include/linux/resctrl.h  |  14 ++
 6 files changed, 424 insertions(+), 2 deletions(-)
 create mode 100644 fs/resctrl/policy.c

diff --git a/fs/resctrl/Makefile b/fs/resctrl/Makefile
index e67f34d22..d5f36038b 100644
--- a/fs/resctrl/Makefile
+++ b/fs/resctrl/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o
+obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o policy.o
 obj-$(CONFIG_RESCTRL_FS_PSEUDO_LOCK)	+= pseudo_lock.o
 
 # To allow define_trace.h's recursive include:
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd..22b438181 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -143,6 +143,18 @@ static bool cbm_validate(char *buf, u32 *data, struct rdt_resource *r)
 	return true;
 }
 
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value)
+{
+	switch (r->schema_fmt) {
+	case RESCTRL_SCHEMA_BITMAP:
+		return cbm_validate(input, value, r) ? 0 : -EINVAL;
+	case RESCTRL_SCHEMA_RANGE:
+		return bw_validate(input, value, r) ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
+}
+
 /*
  * Read one cache bit mask (hex). Check that it is valid for the current
  * resource type.
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 3228fabd9..a0954429e 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -316,6 +316,16 @@ struct mbm_state {
 
 extern struct mutex rdtgroup_mutex;
 
+int resctrl_policy_setup(struct kernfs_node *root);
+void resctrl_policy_teardown(void);
+bool resctrl_policy_active(void);
+bool resctrl_policy_is_parent(struct kernfs_node *kn);
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode);
+int resctrl_policy_rmdir(struct kernfs_node *kn);
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value);
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
+
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
 {
 	return rcu_dereference_check(kn->name, lockdep_is_held(&rdtgroup_mutex));
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
new file mode 100644
index 000000000..b0434098d
--- /dev/null
+++ b/fs/resctrl/policy.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/cred.h>
+#include <linux/err.h>
+#include <linux/seq_file.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "internal.h"
+
+struct resctrl_policy {
+	struct list_head		list;
+	struct kernfs_node		*kn;
+	struct kernfs_node		*schemata;
+	struct resctrl_policy_control	*controls;
+	unsigned int			num_controls;
+};
+
+/* Protected by rdtgroup_mutex, with CPU hotplug excluded. */
+static LIST_HEAD(resctrl_policies);
+static const struct resctrl_policy_ops *policy_ops;
+static struct kernfs_node *policies_dir;
+
+bool resctrl_policy_active(void)
+{
+	return !!READ_ONCE(policy_ops);
+}
+
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+}
+
+bool resctrl_policy_is_parent(struct kernfs_node *kn)
+{
+	return kn && kn == READ_ONCE(policies_dir);
+}
+
+static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
+{
+	struct resctrl_schema *s;
+	struct rdt_ctrl_domain *d;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		const struct resctrl_policy_ops *ops = s->res->policy_ops;
+
+		if (!ops)
+			continue;
+		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held())
+			if (ops->supports_domain(s->res, d))
+				return ops;
+	}
+
+	return NULL;
+}
+
+int resctrl_policy_setup(struct kernfs_node *root)
+{
+	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
+	struct kernfs_node *policies;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	policies = kernfs_create_dir(root, "policies", 0755, NULL);
+	if (IS_ERR(policies))
+		return PTR_ERR(policies);
+	WRITE_ONCE(policy_ops, ops);
+	WRITE_ONCE(policies_dir, policies);
+	kernfs_activate(policies);
+	return 0;
+}
+
+static int resctrl_policy_control_cmp(const void *a, const void *b)
+{
+	const struct resctrl_policy_control *x = a;
+	const struct resctrl_policy_control *y = b;
+
+	if (x->res->rid != y->res->rid)
+		return x->res->rid < y->res->rid ? -1 : 1;
+	if (x->domain_id != y->domain_id)
+		return x->domain_id < y->domain_id ? -1 : 1;
+	return 0;
+}
+
+static int resctrl_policy_add_control(struct resctrl_schema *schema, char *entry,
+				      struct resctrl_policy_control **controls,
+				      unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	struct resctrl_policy_control control = { .res = schema->res };
+	struct rdt_domain_hdr *hdr;
+	struct rdt_ctrl_domain *d;
+	char *domain = strsep(&entry, "=");
+	unsigned int i;
+	int ret;
+
+	if (!entry || kstrtou32(domain, 10, &control.domain_id)) {
+		rdt_last_cmd_puts("Invalid domain entry\n");
+		return -EINVAL;
+	}
+
+	hdr = resctrl_find_domain(&schema->res->ctrl_domains, control.domain_id, NULL);
+	if (!hdr) {
+		rdt_last_cmd_printf("Unknown domain %u\n", control.domain_id);
+		return -ENOENT;
+	}
+	d = container_of(hdr, struct rdt_ctrl_domain, hdr);
+	if (!resctrl_policy_supports_domain(schema->res, d)) {
+		rdt_last_cmd_printf("Domain %u is not supported by policies\n",
+				    control.domain_id);
+		return -EOPNOTSUPP;
+	}
+
+	ret = resctrl_policy_parse_value(schema->res, strim(entry), &control.value);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < *count; i++) {
+		if (resctrl_policy_control_cmp(&(*controls)[i], &control))
+			continue;
+		rdt_last_cmd_printf("Duplicate domain %u\n", control.domain_id);
+		return -EINVAL;
+	}
+
+	next = krealloc_array(*controls, *count + 1, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+	next[(*count)++] = control;
+	*controls = next;
+	return 0;
+}
+
+static int resctrl_policy_parse_line(char *line, struct resctrl_policy_control **controls,
+				     unsigned int *count)
+{
+	char *name = strim(strsep(&line, ":"));
+	struct resctrl_schema *s;
+	char *entry;
+	int ret;
+
+	if (!line || !*line) {
+		rdt_last_cmd_puts("Missing ':'\n");
+		return -EINVAL;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		if (strcmp(s->name, name))
+			continue;
+		while (line && *line) {
+			entry = strsep(&line, ";");
+			ret = resctrl_policy_add_control(s, entry, controls, count);
+			if (ret)
+				return ret;
+		}
+		return 0;
+	}
+
+	rdt_last_cmd_printf("Unknown or unsupported resource name '%s'\n", name);
+	return -EINVAL;
+}
+
+static struct resctrl_policy *resctrl_policy_find_node(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+
+	list_for_each_entry(policy, &resctrl_policies, list)
+		if (policy->kn == kn || policy->schemata == kn)
+			return policy;
+	return NULL;
+}
+
+static int resctrl_policy_merge_controls(const struct resctrl_policy *policy,
+					 struct resctrl_policy_control **controls,
+					 unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	unsigned int i, j, size;
+	unsigned int written = *count;
+
+	if (check_add_overflow(written, policy->num_controls, &size))
+		return -EOVERFLOW;
+	if (!policy->num_controls)
+		return 0;
+
+	next = krealloc_array(*controls, size, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+
+	for (i = 0; i < policy->num_controls; i++) {
+		const struct resctrl_policy_control *control = &policy->controls[i];
+
+		for (j = 0; j < written; j++)
+			if (!resctrl_policy_control_cmp(&next[j], control))
+				break;
+		if (j == written)
+			next[(*count)++] = *control;
+	}
+	*controls = next;
+	return 0;
+}
+
+static ssize_t resctrl_policy_schemata_write(struct kernfs_open_file *of,
+					     char *buf, size_t nbytes, loff_t off)
+{
+	struct resctrl_policy_control *controls = NULL;
+	struct resctrl_policy *policy;
+	unsigned int count = 0;
+	char *line;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+	rdt_last_cmd_clear();
+	if (!nbytes || buf[nbytes - 1] != '\n' || memchr(buf, '\0', nbytes - 1)) {
+		rdt_last_cmd_puts("schemata: Invalid input\n");
+		goto out;
+	}
+	buf[nbytes - 1] = '\0';
+
+	while ((line = strsep(&buf, "\n"))) {
+		ret = resctrl_policy_parse_line(line, &controls, &count);
+		if (ret)
+			goto out;
+	}
+
+	ret = resctrl_policy_merge_controls(policy, &controls, &count);
+	if (ret)
+		goto out;
+
+	kfree(policy->controls);
+	policy->controls = controls;
+	policy->num_controls = count;
+	controls = NULL;
+
+out:
+	kfree(controls);
+	info_kn_unlock(of->kn);
+	return ret ?: nbytes;
+}
+
+static int resctrl_policy_schemata_show(struct seq_file *seq, void *v)
+{
+	struct kernfs_open_file *of = seq->private;
+	struct resctrl_policy *policy;
+	struct resctrl_schema *s;
+	unsigned int i;
+	int ret = 0;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		bool first = true;
+
+		for (i = 0; i < policy->num_controls; i++) {
+			const struct resctrl_policy_control *control = &policy->controls[i];
+
+			if (control->res != s->res)
+				continue;
+			if (first)
+				seq_printf(seq, "%s:", s->name);
+			else
+				seq_putc(seq, ';');
+			seq_printf(seq, s->fmt_str, control->domain_id, control->value);
+			first = false;
+		}
+		if (!first)
+			seq_putc(seq, '\n');
+	}
+out:
+	info_kn_unlock(of->kn);
+	return ret;
+}
+
+static const struct kernfs_ops policy_schemata_ops = {
+	.atomic_write_len	= PAGE_SIZE,
+	.seq_show		= resctrl_policy_schemata_show,
+	.write			= resctrl_policy_schemata_write,
+};
+
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode)
+{
+	struct resctrl_policy *policy = NULL;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(parent))
+		return -ENOENT;
+	rdt_last_cmd_clear();
+	if (parent != policies_dir || !strcmp(name, "default") ||
+	    strpbrk(name, " \t\r\n"))
+		goto out;
+
+	policy = kzalloc_obj(*policy);
+	if (!policy) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	policy->kn = kernfs_create_dir(parent, name, mode, NULL);
+	if (IS_ERR(policy->kn)) {
+		ret = PTR_ERR(policy->kn);
+		goto out;
+	}
+
+	policy->schemata = __kernfs_create_file(policy->kn, "schemata", 0644,
+						current_fsuid(), current_fsgid(), 0,
+						&policy_schemata_ops, NULL, NULL, NULL);
+	if (IS_ERR(policy->schemata)) {
+		ret = PTR_ERR(policy->schemata);
+		goto remove;
+	}
+	ret = rdtgroup_kn_set_ugid(policy->kn);
+	if (ret)
+		goto remove;
+
+	list_add_tail(&policy->list, &resctrl_policies);
+	kernfs_activate(policy->kn);
+	policy = NULL;
+	goto out;
+
+remove:
+	kernfs_remove(policy->kn);
+out:
+	kfree(policy);
+	info_kn_unlock(parent);
+	return ret;
+}
+
+static void resctrl_policy_remove(struct resctrl_policy *policy)
+{
+	list_del(&policy->list);
+	kernfs_remove(policy->kn);
+	kfree(policy->controls);
+	kfree(policy);
+}
+
+int resctrl_policy_rmdir(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+	int ret = -ENOENT;
+
+	kernfs_get(kn);
+	if (!info_kn_lock(kn))
+		goto put;
+	rdt_last_cmd_clear();
+	policy = resctrl_policy_find_node(kn);
+	if (!policy)
+		goto out;
+
+	resctrl_policy_remove(policy);
+	ret = 0;
+out:
+	info_kn_unlock(kn);
+put:
+	kernfs_put(kn);
+	return ret;
+}
+
+void resctrl_policy_teardown(void)
+{
+	struct resctrl_policy *policy, *tmp;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!policy_ops)
+		return;
+
+	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
+		resctrl_policy_remove(policy);
+	kernfs_remove(policies_dir);
+	WRITE_ONCE(policies_dir, NULL);
+	WRITE_ONCE(policy_ops, NULL);
+}
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ca8828fe5..d7653e70e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -275,7 +275,7 @@ static const char *rdtgroup_mode_str(enum rdtgrp_mode mode)
 }
 
 /* set uid and gid of rdtgroup dirs and files to that of the creator */
-static int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
 {
 	struct iattr iattr = { .ia_valid = ATTR_UID | ATTR_GID,
 				.ia_uid = current_fsuid(),
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5..838b5f3eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -315,6 +315,7 @@ struct resctrl_mon {
  * @name:		Name to use in "schemata" file.
  * @schema_fmt:		Which format string and parser is used for this schema.
  * @cdp_capable:	Is the CDP feature available on this resource
+ * @policy_ops:	Optional architecture operations for mapped controls
  */
 struct rdt_resource {
 	enum resctrl_res_level	rid;
@@ -330,6 +331,19 @@ struct rdt_resource {
 	char			*name;
 	enum resctrl_schema_fmt	schema_fmt;
 	bool			cdp_capable;
+	const struct resctrl_policy_ops *policy_ops;
+};
+
+/* A configured value in a resctrl resource's control domain. */
+struct resctrl_policy_control {
+	struct rdt_resource	*res;
+	u32			domain_id;
+	u32			value;
+};
+
+/* Control-domain capabilities are evaluated with CPU hotplug excluded. */
+struct resctrl_policy_ops {
+	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)

