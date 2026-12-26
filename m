Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278592;
	b=hkF/Mj/6iA2jguEJR1wMuiqjkGq3ohY5YL6nIshe7DDfueWqbMCy3up/yCSn6RPfrG+O
	 zQnh5P0Yehj6S4KLnM4NXSpcZMWakq1xCG5cCExCdIc794KAJe2nsVkcYntfTuDfPNME+
	 5XZyyD/UKVR453LVDbx5m9RcPZijeXNVbVn7K+YQ1uB2ewv5ap4Vx/gI0jpEAvBMvNo0l
	 nQdyg6HHSvwqqJAcc5hWq2i+3HrLPhMeF9gxMG5cQ+bKK350TkQNlFIL6+VxEjcDeY49G
	 sNjvyfUghMIu/0nmMbXcMpifuErjfDeZYat51285bE2vj/IMjS12EhARCw9QAFkEBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
	b=Cv8ncEA0HBOcjWDa7551xe2FvYhfQ1P+RstDvpxpRDiNh5oDskJLRqg/iV7arj53dQnJ
	 4KPfU7+ZOk+KC+EKUnEoqogYjdA2bfMLw6+2qkoNKWTm7xUh7QZz+wzK46vcZp3+WysDN
	 IMbDxcN/fq+k1YJIjIfMQRLCDtIYCpMoWCCTMdfZl6ZiE6KddITMUZaEOxoadZ9nfKKGe
	 AlDQXp34X/lG2jU3erx/1yNtoYvgMMeNPui8/j9PcI33G7rOwgrPR+sSFs1rk4Y1F6/my
	 9OnAr/0kPyPjxqpgqUa7h54RSeBzek4Z5zhAUcCr9f+kX/oHGrGdDmOThNmSyJBHPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXZ9r3Zu;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C38606A324
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C38606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXZ9r3Zu
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7470ce351so39349605ad.1
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278591; x=1798883391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=sXZ9r3ZugIEvL+fbjvRS+8tYop5SpTPCOTWtNE5dVzVdbbEqrsnqu9o8faiCxcdGMr
         HX0H1IJyMluhhcmnLqlL8UV2zUNgOsFyqqbKzsWyqU4hbXp1RV5JTNjpqBaOm6H0YRDh
         TJDMlmjaq7KWCPGeBwq6gsXnFvkbu4kUUGFbnMnHj9haVitS+wFxFTfcyWzasByptRiD
         HwZYJzt3jT7ygrfrRrAy2M6F4pkRjRVXIMSpFX452BK6j8BMTvZ/7v421u5N1RDYLKn0
         Ssc4c9Xcb1nw8+ElG/yd7kbf30ZP3on6Y8EHdbVjVUtYVJ0XkDei6qP1/Qnu12Lw5My/
         yjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278591; x=1798883391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67XF0R1wgOOmok8L2cGyWD7KBD3mrCKEB6joZoHZlFc=;
        b=e+IKeacPfKE4Gn0r+JZ7v+MvxYvYfcO138fC+cE0WztjjOTwnZOGCFy/k2Y30p6SJU
         N+BRqWVL5JOcSeUgtXwi0+nZIcQcPuASAuTGLNLDZgfOLbNz7+m5yPoVpQRU1mMvqbLy
         RdpIgBsa1LyN2BU35H5gqW68pf+4cBa41OkVSB9qFI3RZRKwuU9LW/jmzSa1GMYvBVRj
         sm+wUZ3V53wnrh/JHFnWw1neLDlMV6ZGLk8qjTn5Tx15UZlv/8RANVvz2Jt0jM1NLxt8
         xn6uy0hLP0SljzEVkXd2JKjNoOVHu0UADym0hnvK2ad7rL92P2+lascN6gM3qDdhkD9n
         fiZw==
X-Forwarded-Encrypted: i=1; AL+hErEEdvl5k7LpV5/MWRnhuZzc7U2taTDIp3Nktpg4tpJfwtcrcO06KSNc2g8YMEz6fEqkbS+h28iA380=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoMxoTe8O5Jm65ODD5LYnjLjF66W5xeMUPakkBXX7KHAK/0B8O
	Jt3obIMexHXQuyRCZ2CSV8akNEnVd/LpzRR0/eVwmwe1DNvO0VRcLrQG
X-Gm-Gg: AZFdTZdlN2hbDEG+TwLNaHIFOC3AwM529VWjEkkUNUWcXePBGDaNm4k+HdGjDmOz4re
	YNAirzVcn2lDKXMuv4dzji8IEHzDWaaeUYaqfgylpBX1wXzq/yHHLc2CvU2PCe9VbZtbUPhdDeR
	19CBp08OX6x62efUUL4npDKDhGCa1wPzGGcaflCX2dtHeu5uc80GsRkgcMPE4lK0jE1ez7WkyrN
	l0KElHXPEE0xTOxVtEBTLEjKhyYBTBlExYRfLnrzss5WB/1rRGCNLqQxpC/LWW3j0HF7OJ/3IS6
	BmegX3NAFitaEsUAHNUkX+18x2rlcBmvAVwJRShZJDTNyijUuD918XzKK4ZW+MocsbR8Ld1BNec
	QsDlS2eJrrYJMChzYUcf10dlUWGHHIQu7yfWVs1rKQsyc53dPtgKy4e+u7fzcaT+r5lM+Mc6rEv
	PJOyY6qZEO1cMz8mM5NUDPfNx0bgSP4yoZD+M5+TB470kw4jcL9L9QdYFMzWCruCK/67opAFUAf
	RntZxPnBr/b6KpjtPFqP8wqpDufa0tfPYiM+LnhVGr/+zN1OqUnReH4+I+IamcGssHnaq5Jujh4
	sP+KbDcHxyxralPBp7/pQEdRCbgGPJ/PVcaAkKzyjmL+8apnArq8jxgyXGWPNxmE1RVCMVkmzY8
	64ryNlpB7fQwadrrK2n0v3zSMpmo2Kow7Ku+pKQ4lENGtAS1kfbr6BpbvuIiLiKbL
X-Received: by 2002:a17:903:230f:b0:2f5:740:ca4e with SMTP id d9443c01a7336-2f772383dabmr124586765ad.44.1798278591050;
        Sat, 26 Dec 2026 01:49:51 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:50 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 16/17] rcutorture: Document how to check SRCU NMI coverage
Date: Sat, 26 Dec 2026 17:48:04 +0800
Message-ID: <20261226094805.1081268-14-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Getting NMI coverage needs a guest PMU, and the x86 KVM example
needs the separate QEMU CPU-selection fix.  Describe how to enable
the guest PMU, run the coverage checker and confirm that a PMU-off
run reports SKIP.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Describe the too-old check in terms of rtort_pipe_count
  - Specify which -cpu option to check in qemu-cmd.

The x86 example uses the QEMU CPU-selection fix posted at
https://lore.kernel.org/all/20261128162511.3768408-1-kunwu.chan@gmail.com/

 Documentation/RCU/torture.rst | 55 +++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index 1ad5cc7938113..f2e522be74395 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -304,6 +304,61 @@ the following summary at the end of the run on a 12-CPU system::
     TREE09 ------- 752238 GPs (139.303/s) [rcu: g13075057 f0x0 ] n_max_cbs: 99011
 
 
+Checking NMI coverage
+=====================
+
+NMI-safe SRCU readers can run from the per-CPU perf-counter NMI.
+This needs a guest PMU because the test uses perf counters to
+generate NMIs.  The x86 KVM example below requires the separate
+rcutorture fix that honors an explicit QEMU CPU selection.
+Check the saved ``qemu-cmd`` to verify the effective CPU option.
+For example, an ordinary expedited SRCU run can use::
+
+    kvm.sh --configs SRCU-P --cpus 4 --duration 5m \
+        --kconfig 'CONFIG_FORCE_NEED_SRCU_NMI_SAFE=y' \
+        --qemu-args '-cpu host,pmu=on' \
+        --bootargs "rcutorture.reader_flavor=0x2 rcutorture.gp_exp=1 \
+                    rcutorture.nmi_readers=1 rcutorture.nmi_calls=1 \
+                    rcupdate.rcu_normal=0 rcupdate.rcu_normal_after_boot=0 \
+                    srcutree.convert_to_big=0" \
+        --datestamp srcu-exp-nmi-small
+
+Use ``srcutree.convert_to_big=1`` and a fresh ``--datestamp`` for BIG.
+``reader_flavor=0x2`` selects full-barrier NMI-safe readers in place
+of SRCU-P's default FAST_UPDOWN.
+The expedited updater runs in task context.
+
+In addition to the normal result checks, require actual NMI coverage::
+
+    kvm-recheck-nmi.sh \
+        tools/testing/selftests/rcutorture/res/srcu-exp-nmi-small/SRCU-P both
+
+After stopping the NMI producers and the statistics thread and draining
+callbacks, the kernel prints a final ``NMI coverage:`` record.  The checker
+requires exactly one complete record before the same flavor reports
+``End of test: SUCCESS``.  It returns 1 for failure or a missing, invalid
+or duplicate record, including when the kernel predates this record.
+
+``readers`` requires samples of protected objects, ``calls`` requires
+nonzero callback submissions and the same number of completions, and
+``both`` requires both.  All modes fail if an NMI reader samples an
+object whose ``rtort_pipe_count`` is greater than one.  The checker
+returns 0 when the
+requested coverage was observed, or 4 when the run succeeded with valid
+statistics but the requested activity was absent.  Use the normal console
+checks for general kernel diagnostics.  See NMI Reader Batch in the
+console log for close-call analysis.
+
+Observe fastpath hits separately.  To check autonomous callback
+progress, observe completion before the cleanup barrier.
+
+For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
+fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
+summary and SKIP from the coverage checker.
+Check a fresh run's QEMU arguments because ``kvm-again.sh`` reuses
+the saved ``qemu-cmd``.
+
+
 Repeated Runs
 =============
 
-- 
2.43.0
