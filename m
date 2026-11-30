Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005921;
	b=US6DiMXcqmB50648z3UWZODYCeEyI8qKhm6NW3PVPAFiACzBg9i3dnUY8n5IQa05vEUc
	 w1Ca4XV6gzZTzOn5ny+VF4KghKMnTBEmWYhRGWX7syO6pR5VerqM74Upm6i/4Fb4uhgR2
	 +hBCErz7VBz0jECTin25SW9n5Rk2etrfmbdL5BMAu5Y2vkNtBebvj/k2WLjSjReVln3rB
	 RLsGBFI/13scq5FjkXqV+3KY93ve8WNJVRe367on1cmK4QqnIvrAElropq6aE9JgKLA6Q
	 EYfMb8RIEx+wuL70Fvc03hVia1fTPAXi5+ZqtabuOg02ZiEMXbGbfK5p6EdrdtcMYIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=;
	b=H/irIgxiL2Y+gVKbFY4p1LdN0M/NdSLPpM6LLkdkdAvIYpM4xW6Fd3YzAD8e+FsEhPFj
	 s0JPsqWkxzubqo667HoVmDmLYJDwtsBn7l5SYjGojGWloDGQn0OoFYyj7QMplh+RZ+2QX
	 m6Nd12U4/aDd7GFDrOkFgm64ZTUF1XGVwSRLXKhVSx0Z05W0xYILwrPb3QV/hgUBVDtht
	 CTuudIzelvE0qSa42lhxM2kS3C6YhbTn9zaigNFYqHrWyEFYHymHpMFtLPaAsve1wo4e2
	 6i5x4MXEo0wztlp1wAhhXmj097r+yF++40uxe7aoT0KQ/O2kDvg8UIa2ybYNujnk1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KIeWvy7q;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA84606A31C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA84606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KIeWvy7q
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4753345a91.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005920; x=1796610720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=;
        b=KIeWvy7qQ3hORSTt+6GFEq45zTcRO6nWJVj04i+rWw3Uv1OjEWaL+wvmbuhhae9/af
         cb0ADzouWREfpfDVBe9rLUXZ91Ja+NFs3i8Hsiokb5l/s9Pacv7vxN47tj+69sDHVwZE
         KXhl6PsedRZoGnnyb4Ls7of2gYnouT3NLwP5GmMpTFO0F3F5HsoayUxhxLM29bWzGD5J
         7hsIozjjpVToTqPAn24Bt6v1A0S7MV/IKG1NIZ7cdhY5gLXRLBsHQ0tmF8ijM5le29yu
         33jqSICq0mGg9ILeBaTIQGLEWSrcWNb0QucZZKql1eM9yP+KSEHuwPIHK85urOtCvDah
         hIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005920; x=1796610720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=;
        b=DrzAu+XA7qTU2n36X+FFLpJbI+kvG45m6BF7qzEsU9coQcLUTL/dQIOovb0p38UqeN
         n18McLRzNRitBPzB7sFyQatc3jEJkr5MnZwAWjQarY4rUzpyu6pXS0GWDAj5NmBSQL4I
         pmnRvgpAbL8ALlX2ckRoezVwBXqJFOCnew3LgeiBe+pg/R5S2dwKJR90x3Q/dXCA1gbF
         P1DFpRQ9PJEudUM62uJU6Z3Sfrjsv8zx/GiXFDTP8dO05Eu5+DkxVr/3uVXO4tdY9mqV
         4/U8WFOdxFEcjGyduyaWvxJiPeuWi38uEPITjEYVXChc66VHhxIHGtQGluOgjsZF1Otg
         +PuA==
X-Forwarded-Encrypted: i=1; AL+hErEEI/MfUN/uxydllWzYIP4+acXp79RMF7i7ccCOSx3/ttlurtwT7vU1Ad5r9EM0KNpNVYuL0FIAEZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yOZbmpoBOnArDyd4X3jaJAvsSHlK/1BQQbTboKvVm03vW2Fdy
	7wGNhIH6Xcj2OgJAUcpAk3Ol6iiZjQQysoQ6nHoRhN2U1yNft1DMzzMS1cHpasNIGjM=
X-Gm-Gg: AZFdTZeNFhPNXaToehG3SxAvtuNXYjlqs5mAK/tfg0pgFvZmmUt69GXGsQ0zbgbe2fs
	Z0ORmZleYfvcFBhQRQxRw+lHRswH3q5xX52JsnCG9fXXB+/8O2WbxISZ+ZZNSp4Twq1g+qKagEY
	Uhopp8zreOcIlR0Ytdjzab0ho60TnMIyNtPd3iO5Qvfc9Mu5Q5kE5eq7t3uXroGeB9irREwpVlH
	bR11D65fccMxjXd3BEh/1DHkdr+0pxhjpwj86wllc48RYxLJU8Gb0pIe7He+D75WyIY1b8+putl
	KXPlGcZdxUm6vMcIL1DyWUB69XyCOnmNZuYm/T4KKScWaeMdHqga15nADdKz247tt6C3SjTd/pe
	WeD/NdpRYmN21dJbSrphLRVYkBpIzo1JgdwpJP7ZBshAqFUmYJy2VE58v9+qYbcHp/rLj0CNdzE
	1ZQncqwx8v4pK0Wm4qshZA+AYKHNg3wpkKDxrH7weNfjpK++cNurQKLZXzokYYH6NEIuTIsmPXC
	bu/Jr0Rfw/o3G3JWiQzEOOAt/T3KqWbA+5Bcyb6cptWe0Ms4vo/feIhPBp2gX7RhXlM5z/L0Wtf
	2u9Ht1upLNgL1ueDvVNrL0HIihTs5yxtd/PEzSku2kWQFKV+YrfclNO4RpYwxwdn+1rr1A==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31687756a91.32.1796005920236;
        Sun, 29 Nov 2026 18:32:00 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:59 -0800 (PST)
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
Subject: [RFC PATCH 13/13] docs/resctrl: Document logical control IDs and hardware entries
Date: Mon, 30 Nov 2026 10:29:29 +0800
Message-Id: <20261130022929.71748-14-cuiyunhui@bytedance.com>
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

Document how logical control IDs map to controller-local hardware entries.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/filesystems/resctrl.rst | 88 +++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70e..64c207d17e214 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -541,6 +541,94 @@ conveyed in the error returns from file operations. E.g.
 	# cat info/last_cmd_status
 	mask f7 has non-consecutive 1-bits
 
+Logical control IDs and hardware entries
+========================================
+
+With direct indexing, a control group's CLOSID also selects its hardware
+allocation entry. The smallest controller table therefore limits the number
+of groups, even when most groups only need a private policy on another
+resource.
+
+Controllers with request-ID mapping can accept more identifiers than they
+have hardware entries. Separating the logical control ID from these entries
+allows one group to have a private policy in one mapping table while sharing
+the root policy in another. Each independent mapping table allocates its
+entries separately::
+
+                         generic resctrl
+                        logical control ID
+                                |
+             +------------------+------------------+
+             |                  |                  |
+            x86             arm64 MPAM       RISC-V CBQRI
+        direct index        MSC mapping     mapping (proposed)
+             |                  |                  |
+       hardware entry     internal PARTID    controller entry
+
+Direct-index controllers retain their existing behavior. For MPAM, all RIS
+in an MSC share one PARTID mapping table. A component uses narrowing only if
+every MSC serving it supports PARTID narrowing. Components that
+share an MSC cannot mix narrowing and direct indexing; if one requires direct
+indexing, all components connected to that MSC retain direct indexing and its
+safe limits. The proposed CBQRI mapping extension can use the same model, but
+its RISC-V backend is outside this patchset.
+
+The logical ID range remains bounded by the identifiers that all requesters
+and controllers can accept. ``num_closids`` does not guarantee enough
+hardware entries for every group to have a private policy in every mapping
+table.
+
+Group policy lifetime
+---------------------
+
+Creating a group assigns a logical control ID but does not allocate private
+entries in mapped controllers. Until a policy using a mapping table is
+written, the group's requests use that table's root entry and follow the root
+policy.
+
+The first policy written for a mapped controller allocates a private entry in
+its mapping table, even if the policy equals the root policy. resctrl
+initializes the entry for every controller sharing that table, then maps the
+logical control ID to it. The configured controller receives the group's
+policy; the others are initialized from their corresponding root policies.
+Controllers backed by other mapping tables continue using their root entries.
+
+For example, if controllers A and B use independent mapping tables, ``g1`` may
+configure only A while ``g2`` configures only B. A maps ``g1`` to a private
+entry and ``g2`` to its root entry; B maps ``g2`` to a private entry and
+``g1`` to its root entry. A therefore needs entries only for the root group
+and ``g1``, while B needs entries only for the root group and ``g2``.
+
+This arrangement requires hardware support for controller-local request-ID
+mapping. Without it, a request ID directly selects the same-numbered entry in
+A and B, so ``g1`` cannot select its private entry in A and B's root entry,
+nor can ``g2`` make the opposite selection. Both groups then require private
+entries in both controllers.
+
+Direct-index controllers retain their existing group initialization; later
+root updates do not change those groups' policies. A mapped controller that
+shares a newly allocated entry with a configured controller also stops
+following later root updates because both use the same mapping table.
+
+If an entry is unavailable, the write returns ``ENOSPC``. The group keeps its
+logical ID, and the write can be retried after another group releases an
+entry. Exhausting logical IDs instead causes group creation to fail.
+
+Mappings are published only after their entries have been configured. Tasks
+and CPUs return to the default group before entries are retired and logical
+IDs become reusable. A failed removal retains the group and ID for retry;
+entries whose state cannot be recovered must remain unavailable.
+
+CDP uses separate request PARTIDs and default entries for data and code. An
+explicitly configured data or code policy consumes its own entry on a mapped
+controller. Monitoring ID limits are unchanged; RMID exhaustion can also
+prevent group creation.
+
+Updates across controllers are not globally atomic. In-place updates to
+existing entries do not guarantee rollback of all controls on a hardware
+failure.
+
+
 Resource alloc and monitor groups
 =================================
 
-- 
2.39.2 (Apple Git-143)

