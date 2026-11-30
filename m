Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005806;
	b=ERVTf/kYZhFo853qlQT+Sm6q604841nhPvWpPumNj/Cpxl5WI3nCCHq8kohiHGOvm1oG
	 0nYNwAeSKXwTTSYU3ic2mKYnu6RmY0AdQ5k9CcgMU/Ox7JAHBRWaJdKc0r9PU/qTZw7sI
	 f6PWcBVhQlJWYRcNSuERyASvo3c9IEh+oHTIyDDjpmp+ARSIz4ycxFEZkf+HTL65iq6nj
	 1jIDW9XrqtUG5y+Gam86jPWRVokjU3oiwYHx6ahBSR0bStbQklpyVoSzZtZ4+Zl+0wdNM
	 r0lsK5cnQNKIE1/aSoc40NHqJR+t85oDOoXtIa9CLgLNR4KV0stGPBu/MCwTKrY7aHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
	b=i1xVD1ME9KZGzWa0uj0u/9zDzRX8K3f7WdxKoopnVRKPR8nhMcuI/erQ7aKd4X++0EWU
	 nB8VsXcmHBT5e5mPbvJvC8Io2JHM4zyRZmh5mbBuZfro3DBwnXk4ZkE9YsrF3n9URqxLc
	 LnQx9qgONLTvsb9HzOxdixlwU2XSQ3V4VHMWP9VFV8PfDV3uLcaAFljk+W93EiPbnykzc
	 dMYRQEKi+H8S3XhZoMTvKa1gn5hI9MKV3bAIA1chaNeS2sLFRe6P79qsUn8PG9X89GW2f
	 mKngFJWi19+zvLAaDF5on8Ipk54TBn+BuqJiiIU3q9ph4TT6eaYtKMiv0acLJbuiQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LEKdZdA+;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3164A606A32C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3164A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LEKdZdA+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1365356a91.2
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005804; x=1796610604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=LEKdZdA+mpzmUofXuJiufl4EjrYHqJhVpXI5CE6pgwwPyTnbK0fwCZVmpUddLK0c0P
         +E3l/GOGIBQVijCS2rF61gewmSmIVuotTnVIhFt5g4118N8KVdONd9IA57CRENuPDNoG
         LHglE+fBpYk71LtpXaNApRgNo8nFVFeJgBefcAMUKihCoy7eblg0qe1oCqsQgV6Nd+k+
         J8vLFjvKEEn6/SfJE4sddZ0gugvvHnYeV0v/nR5TRXt4CtorssqnuE8CnC+snmICZtJY
         OF1EC7lEEJNsoAuLL1spQ/EdWZO03ZCVU86JSIjRdeHjPdqEVYeGdXHtc70pKM46bVMe
         7BWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005804; x=1796610604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=GeZpXctIqQvMadC3JM6AQMqgrIh9FYIEDWAUO4Pv8WKwK2ptKgdA2wzvQFfi9s/XX9
         k5GmxP49JVcZjZBj4TVaroZ8aabLXOiBAslPprtpyCIc4H51mNNacrD4KAglOKQkKdGa
         YRJuSmBqESp83z4CNf4ZnUqTzY0hY6XQmSnfahzsAhvQwbhax/MU9ChAxCcANIoSe9vP
         lr7O2Wp3xjGk4AR54bMsy7WfF2vixQHGZgPtpr/s9IAiDPnIzVd0PAJsUvh6v0y0BxUp
         MFJsVY0kpuXHL+5SO9awcDh2GMqxCaYdooN2x3Pv7b5Xmy4QwN3X297rrWebmQzM6FYY
         5lLQ==
X-Forwarded-Encrypted: i=1; AL+hErHnOqFvSA3k5cX311K4iJdOJtn1/5xceO6VUY5Pi2PNg+RfBwnenPfbDcK1bILm1ZMjAeCLFZB8J2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RKJY5R0XW+jpbSec4YdGkBODOZwxYQmxq1tLVR8DrfakWIGPh
	MU/m9fARhY9JFEk+NN+qy9SozKMxccgdWGuEDJ7K+36reo2ntoW+SOQcJPlfEUUT2zw=
X-Gm-Gg: AZFdTZek0u9MBzSjadrG3rCQxkN3VfXhEkPPqtyLt/ovhcYTCeR9oC8QdNm2xQDiubV
	/KhFvdCwMz9RzvCClN14+E38KeR/rpSMy15NOpqLzxWQnInp8KJ6mQMb7fxUff7paKCJh0kXhk0
	WOqKvt9zYLu9YlHQ5i/n76t5BLSFHDH2q4uqGIwcKatbYgUctv0lUTakPOeA+shTZOOFEb1hHLc
	BXloZ2TZckwdpSJhPjJMAPDGEUIqZDXO35pOYwnPFfmPaT7mZfB/MAY7njNpKPXbUucLn1963oC
	/g+lVgeMF79dASlIM2wSNIIGJAlmIc6I0NclflIrgn8l5CNBYVzIhYV6wOL48/VvwanP8vnSEBq
	3Taxp1rEREJeqwBuCd2QbZPt1s7QRCX0WaDDi+Jko5pVATbsGQ11USNARDAKk9ZMUW+KJvg6pjz
	FTQogz/uUiWjEVt6N0IZKXV/vCGi7DeygszT7JZchFxLaZFYVne6DNcqp4GvTvsb4HsMtJ7rPyE
	6pa6dhdgTcfZDQAkeWPBXVs19ZY4ntt3zI2esHM67M6m1KyUECwrkUNqxpNm3+xgyYSC6WzJ3Up
	UweLG2NR0+E1S6GSpN7fCecyNezU7Su3lK8iXnZn488pDDNX34AvheyCS5od0PCLZeE+
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31681804a91.32.1796005804265;
        Sun, 29 Nov 2026 18:30:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.29.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:03 -0800 (PST)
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
Subject: [RFC PATCH 00/13] resctrl: Introduce a framework for logical control IDs
Date: Mon, 30 Nov 2026 10:29:16 +0800
Message-Id: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

Some resource controllers can accept a wider request-ID namespace than
the number of configuration entries they provide. Arm MPAM PARTID
narrowing is one example: requests carry a PARTID, while an MSC maps it
to a smaller internal PARTID table. A future RISC-V CBQRI backend is
expected to need a similar mapping from request RCIDs to controller-local
entries. Resctrl currently uses one ID both to identify a control group
and to select its hardware entry, so the smallest table limits the number
of groups exposed to user space.

The framework uses a logical control ID in generic resctrl while each
architecture selects a hardware entry according to its own model:

                         generic resctrl
                        logical control ID
                                |
             +------------------+------------------+
             |                  |                  |
            x86             arm64 MPAM       RISC-V CBQRI
        direct index        MSC mapping     mapping (proposed)
             |                  |                  |
       hardware entry     internal PARTID    controller entry

Without controller-local request-ID mapping, the same request ID directly
indexes every controller. If g1 configures only A and g2 only B, g1
cannot select its private entry in A and B's root entry while g2 makes
the opposite selection. Each group therefore consumes an entry in both
controllers. Controller-local mapping makes these selections independent,
so A needs entries only for the root group and g1 while B needs only the
root group and g2.

This series gives control groups logical IDs. A new group initially
selects the root policy and consumes no private entry on a narrowing
controller. Its first explicit policy write allocates and programs an
entry only on the affected controllers, then publishes the
request-to-internal ID mapping. Controllers that have not been configured
continue to follow the root policy. A same-value write still creates a
private policy, so a later root update does not change it.

Entry reservation is completed before a multi-controller policy update
and mapping changes are published only after the entries are programmed.
Group removal maps requests back to the root entry before an internal
entry or logical ID can be reused. CDP keeps separate data and code root
entries so the default policies remain distinct.

Identity-mapped architectures retain their current behavior, and I/O
allocation continues to address a hardware entry directly. The generic
framework supports both direct-index and mapped controllers. The RISC-V
backend itself is outside this series.

Base: next-20261127

Yunhui Cui (13):
  resctrl: Introduce interfaces for logical control IDs
  resctrl: Add prepare, commit and abort hooks for control updates
  resctrl: Add a release hook before logical control ID reuse
  arm_mpam: Record PARTID narrowing capacity per MSC
  arm_mpam: Select PARTID narrowing per component
  arm_mpam: Add an internal PARTID allocator
  arm_mpam: Add request-to-internal PARTID mapping
  arm_mpam: Apply PARTID narrowing to resctrl control groups
  arm_mpam: Separate request and internal PARTID limits
  arm_mpam: Map CDP data and code defaults separately
  arm_mpam: Add kunit tests for PARTID narrowing
  selftests/resctrl: Add a test for control ID allocation and reuse
  docs/resctrl: Document logical control IDs and hardware entries

 Documentation/filesystems/resctrl.rst         |  88 ++
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
 drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  25 +-
 drivers/resctrl/mpam_resctrl.c                | 288 +++++-
 drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
 drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
 fs/resctrl/ctrlmondata.c                      |  28 +-
 fs/resctrl/rdtgroup.c                         |  18 +-
 include/linux/resctrl.h                       |  17 +-
 .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   1 +
 .../testing/selftests/resctrl/resctrl_tests.c |   1 +
 13 files changed, 2470 insertions(+), 62 deletions(-)
 create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c

-- 
2.39.2 (Apple Git-143)

