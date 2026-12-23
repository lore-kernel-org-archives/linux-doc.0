Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997387;
	b=CLcb3XkxT34MaeZh7+OGHOlvPwHHZnEPm0R0QXxowGEU5zgSbmpx2RzFF69hEeQg1qcI
	 Yb4V9mt8JqGeRBI36O5AQPTbXo5jKUQ9oCFCIe6cj6ps/Nuwc3T0V+NINI4OfRT/aQ5K6
	 eoQhRIK5KufWx/tc4al9agG0ivC2jwTUihjs7S4nuFEWKRY0NnVKxu8SWBM9e+cC1xoD3
	 VfwxiNcjPBlNMwJVsrWkJtyD4LT7VC6niianmNTm0QxYbIcYa9YZbkcj+8+F5ZedYhnPZ
	 3JtSUzBcqYjjWMg+Hey2C6a3r7bGl3rFeJ2HtqcILEiqMgW2p24DE4msZN5Qxje99kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=;
	b=NDoW2z4idTg2S/g0CKeqawzdgdfQasw5XxEoQQ0dd304eqoZIfJVOSz2Gnq7onn1f1dU
	 FNRPJtK+wZmOYAjWs4u9BpihRtJtzT2vaAydQoOa/Fl90+ZFfMTP/TzdGVFPCpHh3i3+d
	 NdD1KWz2h3Fh2umGAkzSgsdgsF9aFUK9Ja2acjzRiZNUPiq/Xi7aJoBJ2DpSndDK8xBU4
	 k7UPzLFYkMu+qMXbxJ/go7sainEqF49UyW83ett9f5yNac+QbU+zpPLF1hJSumhe+9w7a
	 7d4XSB05MVn/kuLJlMO9dz1KhG7btPeadiiGON+hX0NGJ0ammCUPR0wc9d4MsmBT4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="gqS/Zo/a";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E87D606A333
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E87D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gqS/Zo/a
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1079250b3a.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997386; x=1798602186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=;
        b=gqS/Zo/ai1Na5AvRqX+4NhjHwrI4uKzdB1ZZGOr+QYfjz4Of368TGHWIAh6jz6OCsd
         GNUJs5vGWR65dgYg41RMcb5K2/El3CmHP2MwB7x4VwJ+/ff7LjHxngQyibEzbwqRL8rK
         FR7Y/njJBlHp+JP+9txZTWPtnPi/+/3DHVcWAwFcYWh7FYqNWwYb3GpbiagTaDkCr82v
         dwf+Z4OT6ho8dX3gKl7JFnuZlUY5L+3AvKKfJGppUu6WJE9ADlU7TUI51qdYScpnnzVg
         pF4Bn+hbRHV7TqwPuxT1p620UR7FR5LlMea4Owdm/Eu7z2zxrLx+JbffPCv4sezXVLXb
         I5wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997386; x=1798602186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hlu/OXiYYjigb/dKp9WolZM8XtNy+G8H6O+8AF9vRuI=;
        b=dhsZcLbOdNcKkl4dpJYkQGu/H/hO6/M6svl/ksEyEntsf0lrq4M/Yi5oVmp6MD0ip+
         rwPOH12PZLHrJMNsqa88wyIIyRgM8ThP5vYEuJFl5RclIRz/SYGe0kitNSXeopSZKBrq
         nMc8LASP2kK4PYMoUCre2p+qPBQMYCQU7E899xJVolMK2Dr3v0K8lAP2+YUpFLXx+xfG
         C49bY02L8sFdZH9az6TjzxwfRNmUDw9/JbElYC3QaT/5cl5/WgXqBMUmKXp8QOm32BRz
         JJbU9vK29IvAmfwdO7mFo9AfAU12k2TRuaFXxbTy8ZXclT3BA6LmWtYnwCKm/B+Ah2sa
         qPUw==
X-Forwarded-Encrypted: i=1; AL+hErEjmr2kVumYVD3CxYbsr4N9xtk/eunPZGnMcL5b7C4GCAnTZAOJcSQNuzdUr4BDkJ08a69f6P+Ozq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqjcfPCjZL4j7u0rXB2CcQoLoBeU0DOPAgZ48W/BiUrcU2GefU
	JRMMrVGk5stVFOakzEWKUGr5rT6z17xJbtA9htsP/gPQy6vtp2vHvqe3WBg2u+f5dCc=
X-Gm-Gg: AZFdTZeJTycM3eMQZluEaBBf5EOq7z/MwMdQAPTcj0pYCiOOBsBooCU6stUYbd5HzYJ
	4BhWwJJhW4QDJGMNW+uv460uMYofWMLLgpinBz3oGcXfSGOUCycmjCVyKGmdlpTuB+ZQQNdZn42
	dN7HpDzJrxe0ItD3O8qfwid/BIyvUMwM0O2C6mmwpfkA5XCSOL7XDKGXR+EDVguMmQzlzwwc32V
	OZIuuKU4LZWMHOcV5T/s6rL1sw4VWxnyAtdA27rctbX0D5v4RP49GkYys5JUaG1sI/Smu4LMSa7
	AgQTdc0Rf3pJRxaMslkntA1RnqIy0+cxW/qUfySInEjus+FBbLH531mPRaAIiPbndQtldpFt8+U
	ZFW55l0+c9DYLlHoShx4IrszXAYyzFy9zqoteaKESI7B+VSGkYOU4hQypABgPFPeSUI8MarqlWd
	eHeeCbZbaNWDRHFRoAMRf32xx6yqp87MhvXAmdFR3d7iILR317EySyyp4bxy94Zh37RHZCB/k4h
	jiEjiqeHncy4uvq7FMnc9lcaPPnfOTD8kyrcVraNM3Fv5Lh+r+6r21mQvRPUEUlodo297hNl2Du
	qzmJfYuT4ohpQmQA5i9SKJhD/QE2JyMGw+nYlcwkwc0eEKjM4FxkW3o/t/2wiiVTFn+ZD7bYKQB
	DWVcSQxMqMvcB
X-Received: by 2002:a05:6a00:94d6:b0:8f2:3809:58c2 with SMTP id d2e1a72fcca58-8f274e26658mr4176859b3a.37.1797997386368;
        Tue, 22 Dec 2026 19:43:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:06 -0800 (PST)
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
Subject: [RFC PATCH v2 22/25] Documentation: resctrl: Document named allocation policies
Date: Wed, 23 Dec 2026 11:39:17 +0800
Message-Id: <20261223033920.69380-23-cuiyunhui@bytedance.com>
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

Document how users select and combine named policies, which groups a
policy edit updates, and when hardware capacity can reject a change.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/filesystems/resctrl.rst | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eab..42bc76a4d 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -38,6 +38,7 @@ about the feature from resctrl's info directory.
 To use the feature mount the file system::
 
  # mount -t resctrl resctrl [-o cdp[,cdpl2][,mba_MBps][,debug]] /sys/fs/resctrl
+ # mount -t resctrl -o policy resctrl /sys/fs/resctrl
 
 mount options are:
 
@@ -51,6 +52,9 @@ mount options are:
 "debug":
 	Make debug files accessible. Available debug files are annotated with
 	"Available only with debug option".
+"policy":
+	Enable named allocation policies and policy-managed groups. See
+	:ref:`resctrl_mapped_policies`.
 
 L2 and L3 CDP are controlled separately.
 
@@ -66,6 +70,60 @@ only those files and directories supported by the system will be created.
 For more details on the behavior of the interface during monitoring
 and allocation, see the "Resource alloc and monitor groups" section.
 
+.. _resctrl_mapped_policies:
+
+Named allocation policies
+=========================
+
+A policy defines allocation values for resctrl resources and control domains.
+A policy-managed group has its own request ID and can select one or more
+named policies. On hardware with direct-indexed controls, each group's
+effective settings are programmed at its own CLOSID. With request ID
+mapping, the number of available request IDs can exceed the number of
+hardware entries. Groups can share an entry when the hardware supports it
+and their effective settings for that entry match.
+
+The ``policy`` mount option adds the following files and directories:
+
+* ``info/num_request_ids`` reports the number of request IDs including the
+  default group. The resource-specific ``num_closids`` files describe the
+  allocation ID limit for ordinary control groups.
+* ``policies/<name>/schemata`` uses the resource and domain notation of
+  other resctrl schemata files. Each write updates the listed controls and
+  preserves any omitted controls. A write may specify each resource and
+  domain pair once. When a
+  policy is in use, a write applies to all groups that select it. A
+  policy in use cannot be removed.
+* ``policy_groups/<name>/policy`` accepts a space-separated list of policy
+  names. Each write replaces the selection. The selected policies must
+  specify disjoint resource/domain controls. Write ``default`` to clear
+  the selection. Newly created policy groups use the default configuration.
+* A policy-managed group's ``schemata`` reports its effective controls.
+  Configure its allocations through the selected policies.
+
+On applying a policy selection, controls omitted by its policies use the
+default values. An entry shared by multiple resources includes their
+defaults at the time the entry is prepared. Changing a selection or
+editing a policy in use can require free hardware entries and can return
+``ENOSPC``. The kernel validates the combined controls and reserves resources
+for the whole operation before publishing the new selection or policy.
+
+Ordinary control groups under a policy mount reserve private allocation
+entries at creation. Their numeric ``schemata`` configures those entries.
+Policy mounts support shareable group mode and are incompatible with CDP
+and the MBA software controller.
+
+For example, on a system supporting allocation for L3 domain 0 and
+MB domain 0::
+
+ # mount -t resctrl -o policy resctrl /sys/fs/resctrl
+ # cd /sys/fs/resctrl
+ # mkdir policies/cache policies/bandwidth
+ # echo 'L3:0=f' > policies/cache/schemata
+ # echo 'MB:0=60' > policies/bandwidth/schemata
+ # mkdir policy_groups/a
+ # echo 'cache bandwidth' > policy_groups/a/policy
+
 Info directory
 ==============
 
-- 
2.39.2 (Apple Git-143)

