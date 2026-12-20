Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802901;
	b=rihA6tPzFXznF0kQ1LN1xtAumjurqSoz9HGoGBMiGMM6A/20HBcL/lBAdYAXatT2alnB
	 x7ymgrxkp/iWOHtAAHt1e5SCADlASMDVO01bS3BgrVDMsSR1ElCieo65ZCIscKo6I8UNj
	 mnACNpEyaHsQz3WYXEYeNzimLHGEPlLlI/goFXUCBpXlEfoxONQauAZZO6nglsr6zFDA5
	 BK0OrbrWsSJrhnMNmZjsF3nSY5wAHROTYD1c02U/1Oyus7dSBp9e6GEzkyd1ndouFN3Ve
	 YbZg31HIcjiAswBG5jMkjV+JQSx88zHEADGjDHcJfCfq+yZ5nlvLtP9iJvYlsALhYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
	b=q6QSeEt4UInmeCZFI0JFv5gTJFhut24APgQEpEmp5mX0Vfu2BwychhsPdV5BtORQMHL/
	 SQ1KPAmGMJyQY0CsAofbRH+2zjtN60jvqo18prk24TVyNWDqncLxhVVe3wUc87bPqDqzG
	 L99zmzMHEESSdAzXdBX+f3O1xRuZczSftk0t7l0yfF0te+LcdP0gckbAFsx16jY/WTV6b
	 REFh0SYAFyfBypOqnmYc79OxJ6+tCe9S37NLaBo1nwoGDzJtbuGPkY6oFoSgHnM04hDDH
	 HlIgJlE/obWfFjiGw64A3lyMF1ocQb1K9BYAbwxMGJntDQRpOuJy+fH9BlFxEEyh4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7896606A69A
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7896606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35773565e9.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802899; x=1798407699; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=Vk22P4sPXH9zngxBBZTbIJadW3b4nskr+bqRSmYSB0YKYus2aPDRLZex4TypTMNdQO
         I8ZON6WbhsKsxR3/PpCFWcMmTwVA/Xl1XpGGmzC7bSmrtSK1dzmKmzSHUmu1cZ5+qNhk
         buQeuy2DToBhkZJvxMaHLkMIGzlbK7ddog/kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802899; x=1798407699;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=JYca8z6d7DieRWBuhnWLqGDgUxhV8D80IQEaqkVrLqm3XmRlvinONrbXccertQQ5ZK
         ZTOwjwIVWaSBWERA755JC4ba3c/14nhC1xd8Gh6FuTYai17QDgxE65ZjYptIbz1oji0N
         XrhwARAgJnjzt7Or2MyfBsHvm6u2nBlnTlwdUYJ9PHw9Wow3o5EDW6whS4zcGuxjBeTf
         mqXi+ZE8OTxLa7qg1xVu2exNpTXKA2V/EBVOhqMxo5gZ87TGuSFliudAmc96OPW+9rgs
         Ji1nuQmLOOxyD6Ewfv+G5xOIaVwAHVZ/4SuvWRSm9Sso5JsHB0fuwYqmHmR9TOyDBLIN
         OYmQ==
X-Forwarded-Encrypted: i=1; AL+hErHDSx39z+wvnQ5R3o7/FjYV56OL0A6ivAMn47zX8h4C+yIQ7o4ZfYmwOqeto1JmIm9t4P30X6DMyKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyhMvwXznc8UNZB7Y5b0mGKYzHn7bOJRcGqBwOeGOjQTZEqssj
	U4wo4D+S4rCQdU9LPVibp8yO9XEHJeKeIvvyYraS97Y5UjAei9E/v2/QrEAZtz9ENgQ=
X-Gm-Gg: AZFdTZdgIZdfznlWLIxbUsQaelP0mpId2t6eRHJFy1kpuKhHpQG17N8LkL2B10mnud7
	611Jbjl7eC04STB6SyDIfeCZSCrAHjqjzJmdJ1vLrxbnfd39IyH7SufsJcRUSzn+CvuVHxc9ynA
	Dj0xnzr6IxX2xQ9tJHo3CuCN7/rU7in6bWYPFlIdpDcTHpAB7A6LaFLCTp5aReWVoMZhiPP2GzV
	6nEaT6mVktXRUIxojZmhcZ3fdkS86fx3IyURLPlpHxCUqTqxeEp7gvRxP8AkDsAaiqYHmr9thFp
	w0Rbx4IK0bjhubWe4JJFTcRUX/hnB79Q1wjoOhnPOYFkg0fa5Rz5CuMIcoP1RhfbRJ0/n21XefH
	byUHEx1tHCMayzXMyGP5J7BchRNKRkGYqGEr1SnNBCSg3gsNJM+ZkH6jFLHZ4Cm77rn9/wR3sfy
	zthRmR1bmOuQT4UYin9+vaI6vtrg6xLtAArdP9X4e47/AujgM9lO2T7XZGPtcp+XpMC1/snbzS1
	rcXT1eSiyctE0qTh12QXUpihN+bLDobrIl06GLEuSf9qigjD98WPUr22EtmBwy3h50pGmaSsqSk
	BTjXs1U30buD8Em/5putBgTXeF+VdNuWJDkTa2VcjNGNKrHI0BNmcFHl6VJaIZhFl1rHgB8l8AP
	xtuWKeMK1Cv5pPjcruVGT9bFCyRVR3c/MQ5fB0GqOeHKeRY/Pv3WjTVHaWInBSDzW2ArKxUXUOX
	PcRbo5ffZ7IeJh2rlXVdu5tisRhSrVqaYoUhVpkJm2h31y5CAxqA/vwQ1pghSKZHXrpB9cwgWZN
	Ato0htkH+9zE2/aoQGgk0uEX26IE1mZIcHf8CuFVL+GRCTdTB346LVVgqSN3sWe
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr82319675e9.22.1797802899040;
        Sun, 20 Dec 2026 13:41:39 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm6428608f8f.12.2026.12.20.13.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:37 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:35 -0800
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
Subject: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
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

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 886e8a8e155c..938a90e634f9 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/kernel/liveupdate/incoming/liveupdate_num
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/kernel/liveupdate/incoming/sessions/count
 What:		/sys/kernel/liveupdate/incoming/files/count
 Date:		Dec 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index d9d7b5f9a39b..1093406743d5 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,8 @@ Monitoring
 
 ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
 and file retrievals without opening ``/dev/liveupdate``.
+``incoming/liveupdate_num`` gives the LUO sequence number for the current
+boot.
 See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 3519ee3fa201..bd1a7793e86c 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -207,6 +207,11 @@ static int __init luo_late_startup(void)
 }
 late_initcall(luo_late_startup);
 
+u64 luo_liveupdate_num(void)
+{
+	return luo_global.liveupdate_num;
+}
+
 /* Public Functions */
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 41bc1a312d8e..53a65adca8eb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -117,6 +117,8 @@ struct luo_incoming_stats {
 
 extern struct luo_incoming_stats luo_incoming_stats;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index e64c9993d8cc..427899dfeb70 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
+}
+static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&liveupdate_num_attr.attr,
 	NULL
 };
 
-- 
2.56.1

