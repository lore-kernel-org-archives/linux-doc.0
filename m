Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013370;
	b=xrSPN58Tar2Mbz/qSksNQ4TEQWo3p4SDbayC9zicr7KjAzCyDeSdN1Fuslxyf8OI5shR
	 P4WsDl5zizq0VebaupyMu1goXAaAs11cH1+H+oT07I6iEfeAwsQHGs1ToxS9JFDf2/O2w
	 kQcG8Q/IIqR5JQqdM6GrgVQVXaHpVg1dyrjXgzImG1ZXM8kn2tugWMmqfYak47ZZA2nos
	 oswKBF+ismp8glOjvtqJYY+e8FBhj8NGXdjOu4GN2Ca9AKo013beK76T4LJ/ttC2CW7/t
	 F7+3HrEBjvPMSS9/E57M53UBTIDcTD0RVRPlUEg6zNC4P+4W5fiCtdXOdxK2AeDuCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
	b=Kd+aB8ma7kcupo3PBQisU6As+EPLA87KPpBHjGCZT4A7fpWO4MMqbU31z7XN2v4ryXr/
	 5rGz0xjBiMI7Z3QfX+0xnDkC3mFhYDcYDR4kHcQGkr4LXFbRkFsnfdDNqC2uMUE9d0fH7
	 3mb3+2cuPDte7KLl1eiOx7UHoKbpw2aeedy0Mft9juq1EM90XFA/1IgUoYYsSpkKgYQ9I
	 ZyfV8V+La5Segtkk2ddUIjPjwed2d2C3Y335NEVRYdwafmVfbMP+Kmpxtoj6quPtarG0J
	 KWBB9F1NQyz+GcPxIL9QIFI0yCCodjtvoC6Da1wTuDI45NuQ5CxO5dS4PPHTZrf9R+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA4460A5BC2
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA4460A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4c89a0f0972so640421fac.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BU5KZWbs4nMY3QkIM3E6TRnSI+JTVvLEO/Fdc+2oJNGe3PfFuxSZighEtGlsvWGAIC
         9UVivN84BtxICs9tU0kVFth+slIQ77XFtkFiGQcYUFVy/Xu1K16+E/Yd48X1ft9YfqAq
         TdUqwx2mwCeP2RA1hORlB2gR5GmiZz6d+ft63ZlC5RnirY1FMx6HjlnZohutq8nJZPdC
         s5sCYOlBtQHbkJRmUGtIR8nIwDC9aNd61PsH8Ix9op5STJlIu5902BD+tTF95mOpcc3/
         sOPtXj2dZ0xXHeN8nKIYeUNpxCeH0S8wh4kCfXgoeuQAtSpkPfmoJ/3O7/7gqAcgUlQ5
         lemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=yWVjLjJ73uJ+Ct07Ss5iZGRYZMnL9ihdFiLhHngbIfzXvI3ALv4HTDrPz92S6X+gwL
         HjVqLxmfnc/nq92X2BzMFBkNCjcKAO/rq53Sh81gzUI7x9aDXjdFzq7kyUuLM2m/PmIx
         QtXsBpe9I4U9qpQW4aqnkBTHyIlsX4fdxBMKUN/kHT+96HMbT1tPN4AO1Z+cMYW7Eu1r
         VJXzRE8Yna5f8NiCljgydQ61ZEYEFyFYrXa+917aU4/S9H9G5O/bZdWrYKpL+IY4wvoX
         nqErql47EtjCvci8opb9lJ3Lt+GCvFOSukkJqUCYe+B7FRTRvBAQE4zsrZ9w3kLQjhCB
         +yCQ==
X-Forwarded-Encrypted: i=1; AL+hErGUPlzIWgkMqgXyomSgoKFWy7yXt9JyncUTEceWAR9T+JxavnRMVEtQHa5FpdNwcKDyPn1jJcF5Vgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VcbcA1CpiTSFL3UbsIJRGvdChzQCuq4OG5EJuO6yDcc3lcKKK
	n5lDQgOv0M8CvQDs4oFmZuknaADIjxCrOlozf2RKvwu+bAaU8yqiSYozM43ffqMtjNjgcJ6O1bS
	JH5caMjq0h4T7lg723371llfRtQ==
X-Received: from jagi16-n2.prod.google.com ([2002:a05:6639:50:20b0:624:4bba:8ade])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:57f:daa:9b70 with SMTP id 5614622812f47-57fc62bc0c5mr4102304b6e.26.1797013368337;
 Fri, 11 Dec 2026 10:22:48 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:16 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-10-coltonlewis@google.com>
Subject: [PATCH v11 09/31] perf: arm_pmuv3: Allocate counter indices from high
 to low
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

MDCR_EL2.HPMN assigns low-index general-purpose counters (0..HPMN-1) to
the guest and high-index counters (HPMN..N-1) to the host. Allocate host
event counters from high index to low index to minimize collisions with
guest counter partitions and avoid rescheduling host perf events on vCPU
load when enough upper counters are free.

When allocating a 64-bit chained pair (even counter idx - 1 paired with
odd counter idx), verify that both idx and idx - 1 are present in
cpuc->cntr_mask so an odd HPMN boundary cannot allocate a guest-owned
even counter as the lower half of a host chained event.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 9ce915754b0a5..667ce27d2347c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -957,10 +957,12 @@ static int armv8pmu_get_single_idx(struct pmu_hw_events *cpuc)
 {
 	int idx;
 
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
-		if (!test_and_set_bit(idx, cpuc->used_mask))
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    !test_and_set_bit(idx, cpuc->used_mask))
 			return idx;
 	}
+
 	return -EAGAIN;
 }
 
@@ -972,17 +974,22 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc)
 	 * Chaining requires two consecutive event counters, where
 	 * the lower idx must be even.
 	 */
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
 		if (!(idx & 0x1))
 			continue;
-		if (!test_and_set_bit(idx, cpuc->used_mask)) {
-			/* Check if the preceding even counter is available */
-			if (!test_and_set_bit(idx - 1, cpuc->used_mask))
-				return idx;
-			/* Release the Odd counter */
-			clear_bit(idx, cpuc->used_mask);
+
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    test_bit(idx - 1, cpuc->cntr_mask)) {
+			if (!test_and_set_bit(idx, cpuc->used_mask)) {
+				/* Check if the preceding even counter is available */
+				if (!test_and_set_bit(idx - 1, cpuc->used_mask))
+					return idx;
+				/* Release the Odd counter */
+				clear_bit(idx, cpuc->used_mask);
+			}
 		}
 	}
+
 	return -EAGAIN;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

