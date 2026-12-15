Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371263;
	b=ALD5RNhaLP3YrukKxRP/7ldHEnjGKoIDzTQcvw99/87vhYHTS9R7VRRW9CIPj6CiaER8
	 B/GSNidWecRVrUW7PmHm6tY4A3ttqJrrx/J9Zy/oRreIOoHaBWaepbLKaP/K8j9wpUBIg
	 lj9euykWjoRAyQnI68rZTjnAnmWpfKAPMp2qlndnC1TcZC72t0RgwOTYD7CR4lHSyJ+M/
	 gJ6ZxQQrdEg5qoaTpIz01xxUcbDrYmuRcPBDpLCrSOfVIyv0OV3tiTVxJ6KKE820o8Ff5
	 b7Tdkt9xuUAeRbjar3tt2P68Dy7NfbLNhUnbiNN719Yc+BoepUZbNaYk6Ep1+WcozpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371263;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Score:X-Spam-Checker-Version:
	 X-Scan-Signature;
	bh=Fjmf1TZdspUR6rDpOosggpVW93oXHqkEOhafNbX+2m0=;
	b=BswZYFQMuVjT/pmEEHE2YDsyGA/UqQZuTSd0dP3Q+dMDJ1TrnCB1HA+OExDQ2QjKMude
	 /KKCOkeS/eFeb4dTTmwYoCJfET1Q/WLlQbRtIIXr6789hLX5ufz/GxjJHtvLakDYY7C2E
	 iGJ+t4L7El66LEzbtAYbddOetVSY174bRN9gvrv2bAdQOIX3yHCWucgNzYrsYEKlXiTJp
	 knDJBQMTw0yeuq9o72iP953Ray51uiMp9mRkOphMWNBHCw8/7AKpW5UM64HsWgRBcDcKZ
	 TYHnlpkwoVI2lo30DbaGPgH74+coSJe6cVC+DTIe21jVLyJuAkOxmEfmz3puC7bW9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=LG5uktBS;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E0C606A6A6
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E0C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=LG5uktBS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Fjmf1TZdspUR6rDpOosggpVW93oXHqkEOhafNbX+2m0=; t=1797371257; x=1798235257; 
	b=LG5uktBSO/kJfGhxEBXD80Zh9W/TS1oIRkUIsNzdoPjFW0iLqHTjg/pXu1QtfIl4CnhJacQmSMs
	HyfGaunAebtsdBejRprtV90YyjJ8Ze+6iz+23ImBEXHmk5bpLePzBeEdwch67E0R44pelZ4t2TX4P
	c8oUX+l5HAEJlfTZ9Dwy6tp1kFfZP5KJdLXJjuk9c5B9Rp8krzKCAdJJrHctk84K4aLq1Whwj8u2b
	q7t7mcQMWffNKQWfVOJwYJ++UlWeczisrEK7+qPe1VMTlXnc6UsHicWR2qYd21nzmT6l2M10YpZ1f
	SZObdszw6K7lhOGiDHy/uqQSStgWIt3GSESg==;
Received: from gnat-2.stanford.edu ([171.64.77.62]:60462 helo=cs.stanford.edu)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdaMv-0001NT-Ih; Tue, 15 Dec 2026 13:47:34 -0800
From: John Ousterhout <ouster@cs.stanford.edu>
To: netdev@vger.kernel.org
Cc: pabeni@redhat.com,
	edumazet@google.com,
	horms@kernel.org,
	kuba@kernel.org,
	skhan@linuxfoundation.org,
	bagasdotme@gmail.com,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	John Ousterhout <ouster@cs.stanford.edu>
Subject: [PATCH net-next v21 13/15] net: homa: create homa_timer.c
Date: Tue, 15 Dec 2026 13:46:33 -0800
Message-ID: <20261215214635.67984-14-ouster@cs.stanford.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215214635.67984-1-ouster@cs.stanford.edu>
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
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
X-Spam-Score: -101.0
X-Scan-Signature: b3f106b62e20d62958edbd962d18ad9d

This file contains code that wakes up periodically to check for
missing data, initiate retransmissions, and declare peer nodes
"dead".

Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>

---
Changes for v21:
* Refactor homa_timer_check_rpc to make it cleaner and fix various problems
  (e.g., detect client crashes while a server waits for grants, detect timeouts
  while waiting for acks); move some functionality to new function
  homa_timer_check_ack.
* Fix potential numerical issues with signed vs. unsigned integers.

Changes for v20:
* Separate routing information (flows and dst_entry's) from the homa_peer
  struct: there can be multiple routes to a single peer.
* Don't hold locks while transmitting packets.
* Refactor outbound message management:
  * Outbound message data is now buffered in kernel pages that are
    independent of skbs; skbs are then created "just in time" that
    share access to those pages.
  * This eliminates the need for Homa to retain references to skb's
    after they have been passed to ip*xmit.

Changes for v14:
* Use new homa_rpc_tx_end function

Changes for v11:
* Cleanup sparse annotations.

Changes for v10:
* Refactor resend mechanism

Changes for v9:
* Reflect changes in socket and peer management
* Minor name changes for clarity

Changes for v7:
* Interface changes to homa_sock_start_scan etc.
* Remove locker argument from locking functions
* Use u64 and __u64 properly
---
 net/homa/homa_impl.h  |   4 +
 net/homa/homa_timer.c | 217 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 221 insertions(+)
 create mode 100644 net/homa/homa_timer.c

diff --git a/net/homa/homa_impl.h b/net/homa/homa_impl.h
index eee876363e3..60f8ea2e83c 100644
--- a/net/homa/homa_impl.h
+++ b/net/homa/homa_impl.h
@@ -338,6 +338,10 @@ void     homa_rpc_handoff(struct homa_rpc *rpc);
 int      homa_rpc_tx_end(struct homa_rpc *rpc);
 struct sk_buff *__homa_skb_alloc(int length);
 void     homa_spin(int ns);
+void     homa_timer(struct homa *homa);
+void     homa_timer_check_ack(struct homa_rpc *rpc);
+void     homa_timer_check_rpc(struct homa_rpc *rpc);
+int      homa_timer_main(void *transport);
 int      homa_tx_copy_from_user(struct homa_rpc *rpc, struct iov_iter *iter,
 				bool xmit);
 struct sk_buff *homa_tx_skb_alloc(struct homa_rpc *rpc, u32 offset, u32 *end);
diff --git a/net/homa/homa_timer.c b/net/homa/homa_timer.c
new file mode 100644
index 00000000000..1b2f7b6eab3
--- /dev/null
+++ b/net/homa/homa_timer.c
@@ -0,0 +1,217 @@
+// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
+
+/* This file handles timing-related functions for Homa, such as retries
+ * and timeouts.
+ */
+
+/* Homa Retransmission Strategy:
+ *
+ * (This documentation is referenced in several other places in the Homa code)
+ *
+ * As a general rule, retransmission of lost packets is receiver-driven in
+ * Homa: the receiver notices that it has not received expected message
+ * data within an expected time window, so it issues RESEND packets to
+ * request retransmission. However, there are some situations where the
+ * receiver may not even be aware that data is incoming (for example, if
+ * all of the initial packets of a request message are lost); these
+ * situations require special handling.
+ *
+ * The bullet points below walk through the life of an RPC, showing how
+ * packet loss at each point is handled.
+ *
+ * 1. All of the DATA packets for a request are lost, so the server has no
+ *    knowledge of the RPC: the client sends a RESEND packet for the
+ *    response; the server returns an RPC_UNKNOWN packet; then the client
+ *    retransmits the request data it has already sent.
+ * 2. Some DATA packets for a request are lost, but the server has received
+ *    at least one DATA packet: the server's homa_timer notices an excessive
+ *    delay in the arrival of data and sends RESEND packet(s) to request
+ *    retransmission.
+ * 3. All of the DATA packets for a response are lost: the client sends a
+ *    RESEND packet for the response; the server then retransmits the
+ *    response data it has already sent.
+ * 4. Some DATA packets for a response are lost, but the client has received
+ *    at least one DATA packet: the client's homa_timer notices an excessive
+ *    delay in the arrival of data and sends RESEND packet(s) to request
+ *    retransmission.
+ *
+ * To the client, cases 1 and 3 are initially indistinguishable and are
+ * handled the same way, by issuing a RESEND for the entire response.
+ *
+ * GRANT packets can also be lost. The receiver's timer will eventually
+ * issue a RESEND for data beyond the last grant the sender received; when
+ * the sender receives a RESEND for data that it hasn't been granted, it
+ * assumes that a GRANT packet was lost and treats the RESEND as a grant.
+ *
+ * There are some situations where a RESEND packet is sent but the
+ * recipient has not yet transmitted the "missing" packets (intentionally).
+ * For example, if the server application takes a long time to generate a
+ * response message, the client may issue a RESEND (this appears like cases 1
+ * and 3). Another example is if the sender of a message has not sent
+ * packets because it has been using its uplink bandwidth for higher priority
+ * messages. In cases like this, when a RESEND packet arrives the recipient
+ * returns a BUSY packet to indicate that it cannot (or has chosen not to)
+ * send the desired packets. When a recipient receives a BUSY packet it resets
+ * its timeout mechanism (it will eventually issue additional RESENDs if the
+ * desired packets do not arrive, but it will wait longer before doing so).
+ *
+ * A client that isn't granting a response (e.g. because it is giving
+ * priority to other messages) sends occasional BUSY packets so the server
+ * knows it is still alive; the server times out the RPC if they stop.
+ */
+
+#include "homa_impl.h"
+#include "homa_peer.h"
+#include "homa_rpc.h"
+#include "homa_tx_pool.h"
+
+/**
+ * homa_timer_check_ack() - See if the ack for a server RPC is overdue;
+ * if so, send a NEED_ACK packet for it.
+ * @rpc:     RPC to check; must be a server RPC whose response has been
+ *           fully transmitted.
+ */
+void homa_timer_check_ack(struct homa_rpc *rpc)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa *homa = rpc->hsk->homa;
+
+	if (rpc->done_timer_ticks == 0) {
+		rpc->done_timer_ticks = homa->timer_ticks;
+	} else if (homa->timer_ticks - rpc->done_timer_ticks >=
+		   homa->request_ack_ticks) {
+		struct homa_need_ack_hdr h;
+
+		homa_xmit_control(NEED_ACK, &h, sizeof(h), rpc);
+	}
+}
+
+/**
+ * homa_timer_check_rpc() -  Invoked for each RPC during each timer pass; does
+ * most of the work of checking for time-related actions such as sending
+ * resends, aborting RPCs for which there is no response, and sending
+ * requests for acks. It is separate from homa_timer because homa_timer
+ * got too long and deeply indented.
+ * @rpc:     RPC to check; must be locked by the caller.
+ */
+void homa_timer_check_rpc(struct homa_rpc *rpc)
+	__must_hold(rpc->bucket->lock)
+{
+	struct homa *homa = rpc->hsk->homa;
+	int tx_end = homa_rpc_tx_end(rpc);
+
+	/* Check for conditions under which it isn't a problem if we haven't
+	 * heard from the peer.
+	 */
+	if (rpc->state == RPC_INCOMING) {
+		if (rpc->msgin.num_bpages == 0)
+			/* Waiting for buffer space. */
+			goto withholding;
+	} else if (rpc->state == RPC_OUTGOING) {
+		if (tx_end < rpc->msgout.length)
+			/* There are granted bytes that we haven't transmitted,
+			 * so no need to be concerned; the ball is in our court.
+			 */
+			goto not_waiting;
+		if (!homa_is_client(rpc->id)) {
+			if (rpc->silent_ticks >= homa->timeout_ticks)
+				goto timeout;
+			homa_timer_check_ack(rpc);
+			return;
+		}
+	} else {
+		/* We're waiting for the server application to generate a
+		 * response, so nothing to do here.
+		 */
+		goto not_waiting;
+	}
+
+	if (rpc->silent_ticks >= homa->timeout_ticks)
+		goto timeout;
+
+	if (rpc->silent_ticks >= homa->resend_ticks &&
+	    ((rpc->silent_ticks - homa->resend_ticks) %
+	     homa->resend_interval) == 0)
+		homa_request_retrans(rpc);
+	return;
+
+withholding:
+	/* We're not expecting packets from the peer because we are withholding
+	 * grants. Send occasional BUSY packets so it doesn't time out (only
+	 * clients need to do this: servers get RESENDs).
+	 */
+	if (homa_is_client(rpc->id) && rpc->msgin.bytes_remaining > 0 &&
+	    homa->timer_ticks % homa->resend_interval == 0) {
+		struct homa_busy_hdr busy;
+
+		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);
+	}
+
+not_waiting:
+	rpc->silent_ticks = 0;
+	return;
+
+timeout:
+	homa_rpc_abort(rpc, -ETIMEDOUT);
+}
+
+/**
+ * homa_timer() - This function is invoked at regular intervals ("ticks")
+ * to implement retries and aborts for Homa.
+ * @homa:    Overall data about the Homa protocol implementation.
+ */
+void homa_timer(struct homa *homa)
+{
+	struct homa_socktab_scan scan;
+	struct homa_sock *hsk;
+	struct homa_rpc *rpc;
+	int rpc_count = 0;
+
+	homa->timer_ticks++;
+
+	/* Scan all existing RPCs in all sockets. */
+	for (hsk = homa_socktab_start_scan(homa->socktab, &scan);
+			hsk; hsk = homa_socktab_next(&scan)) {
+		while (hsk->dead_frags > homa->dead_frags_limit)
+			/* If we get here, it means that Homa isn't keeping
+			 * up with RPC reaping, so we'll help out.  See
+			 * "RPC Reaping Strategy" in homa_rpc_reap code for
+			 * details.
+			 */
+			if (homa_rpc_reap(hsk) == 0)
+				break;
+
+		if (list_empty(&hsk->active_rpcs) || hsk->shutdown)
+			continue;
+
+		if (!homa_protect_rpcs(hsk))
+			continue;
+		rcu_read_lock();
+		list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
+			homa_rpc_lock(rpc);
+			if (rpc->state == RPC_IN_SERVICE) {
+				rpc->silent_ticks = 0;
+				homa_rpc_unlock(rpc);
+				continue;
+			}
+			rpc->silent_ticks++;
+			homa_timer_check_rpc(rpc);
+			homa_rpc_unlock(rpc);
+			rpc_count++;
+			if (rpc_count >= 10) {
+				/* Give other kernel threads a chance to run
+				 * on this core.
+				 */
+				rcu_read_unlock();
+				schedule();
+				rcu_read_lock();
+				rpc_count = 0;
+			}
+		}
+		rcu_read_unlock();
+		homa_unprotect_rpcs(hsk);
+	}
+	homa_socktab_end_scan(&scan);
+	homa_tx_pool_gc(homa);
+	homa_route_gc(homa->peertab);
+}
-- 
2.53.0

