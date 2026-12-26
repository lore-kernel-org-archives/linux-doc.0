Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262662;
	b=itK1W2Mfcjo6CgP1F5QUHRHn7o26KILrRYyjw9YDdNlJr3H+mVjxuINCya3QFgfWaWbC
	 WbIeWpfvdphW/327TFRmQgM5+LQ2CJLTsr9mF4oOCTVpTeVgeWPZsMrRg5CZHvxoLjCU/
	 XG8o+9G/k594Qyob84inuVa2tv/Xr3X3fJ56ZuhzgIA5nMrlBPK6NXhYopi53KJO4x2A0
	 aOYratynYl2AIWvi9qmMqtyfoKVR9NEezHthfGxwJrPK8wuo7zUIGt9Es3A71CU4fu6Gw
	 0J6YDSh+1cCGzcZfHTUBjKZZ5FNqb1hJA3X+Kyaj5vodzlO8atPuTgok0tqvQvqQbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
	b=uBcAruCsaFX1is/IHlskJd+lZk4n+xXsdHtgE/tCK8Ilc1S9xucLtcGLvm3PSLRvSVDu
	 FkYG2PRHrEjYvLrjYMJQ77WUxo9XNHzqlogl6My3mA3+YZ7wapYGcs+hiXQ81AvjsGsxr
	 BIzlf9nn78bsTEfuQc2F9lPlGk9kTppHyzAcLTq4rqkzivqJ6cJMAfnnZGQgsujLfhXts
	 1tK7kb4hw258Mp7zj+7z258qadK3nfEGqEu9mN6EhetOkKQopqg+0nHs8CkEfdRR4abFG
	 OGAD4eunnrs272mdgJoB0fe1+k9OTRHu4S5XertYGancmC6d77wXnz+Do9N+E9P02+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6647606A320
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 05:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6647606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso7079290eec.0
        for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 21:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262661; x=1798867461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=Ff0mBAGe1PF3WJUc6PozXYj3kDGflBcfQ4JraguSUQ2BKeGj9fVy6nmSsMIpiPhFEg
         uz20XJ3VL1mCKeRqo9AD5GiP1Wn3SYRyhyxOjTuFGsxzYyx3pmCng0NC8Jfkooq7qLyT
         cttmFYKEe7uFuWnRENQr9Nkz3dJa90D5LqtsD5a+z9+uW6kxY3letEEUQPYBj3o4nQG3
         BjbeH6xvs7k1FOEJOPu/qIw2hJIYya7TPwYt6KZsmiKiPspnZZ5u1fnyVGl8mtw1NYg6
         TMWhWlLnFIFOQo5ZVSNVo92G7uicwr6UwbPpX3V/0QDELNxxIbnWwp2lO1C16AU6nXE8
         JSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262661; x=1798867461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=f/h0pj8ECDly2BDRsqgTh+ozNZbz8koFwkMg5TuSeqs21dEvcTb/1vX1a5Rsew6MGI
         ofUeN77qExdShSGx8WVgz8l5NzAl751jS6+ZcODFC4hsuldFvsa8DgWCCNJw0s95gsps
         SoQX6+wYJczKGgdhhCTrxxQAWVGR0HrrzHkASQ6T0jIWhHXm3C++mY9h0/uPua6cWEgH
         5acnmiLNGKEZhudLfTW6hK2/3A3YTrn7Z/JtWewfI76MZSFPGH/2CzoQ4kU7halgE1yA
         mh4q7Y89jXZEzUNt5RhaDW+dPy5m+RrZvxIVFQBFRMZjWc5PiZAIDHI0Nzd/B3X0dHwg
         OoeA==
X-Forwarded-Encrypted: i=1; AL+hErEWlrGQ7VaehW4rgShwgB1ujahFg/zwE6eG6FviyIpzDz8BZaYcgCceLIsLCkhSMtPyK2JQrOWTmJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuBCVjakSsMk2Y4JCRYM1LcoWrxuuWQr7k5LE4AeJLNtP6IGsh
	eIzTWKvO8rUmgCkwrG7n54u408HRDDJw7sVPNUSgqtnhinFRF9NuXpG6
X-Gm-Gg: AZFdTZfK3us5aOpaZUWiFVsBSSxlicWFvUKv1LHQe4Fl+bMRn4QZVX8/ZSMyaFhV+iD
	f0Wj+xXb6JwCxEasMFEPriFVk6L+eR6uG1zo5CMOFfPAy8oh5VtXbfGPJxQ1qG4usnEcXiFyBsO
	jvHAkHSt9DOqjkcA52C7u+61wVsGPTeWPjkmk/6br7js2gdUHKXW6kyFtZfVU5R6wslRF0hwi98
	ly38bFD82VCl283J+Z4KZvQwtYDHGqQZ+Js/tCEY7jSGCON5GuzDKPH5fxRHpUHDp5U5g+8J5NV
	yaF5pT7MrqEz29R1HeZq/SMygJkbT8OYfLId6gel+T3lMzqswdBjZEFg3T9VbAVVvWVYtpi9B7g
	2hGlYoeCwkp8ZyLM8T/xFu7ORyWfb6HyxRLsLjotK9ikGFND1IQ4iUQjqs2OgU51NnwpXGuWm+n
	19xiF7N9l+Q0O7yprXvb/G/HvDhGzFeJKHKnBgKqGMQ8Nj/HbM7UsX1kseiIEl4WtM4akc0gNCL
	SSSKxxxw0PlEfytiibJL/v4dKZmj3RjIzzAsMXVBp2FKjj1vH2C/fF3ncXJQfB4IVMbB4X2MCeM
	rBqGKOJPNWqW0XpRl2M+E0oA8SDfbLwkJqjDXXMeyVQ4MZl/EEFGNs8hMiVTWv6eEmjKs7w07b+
	1jEvr78ukosX+fo6L7tFJDhODlZOJm0wKKw==
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr21829972eec.5.1798262660688;
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm33305343eec.29.2026.12.25.21.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 0/6] locking: Use compact lists for lock waiters
Date: Sat, 26 Dec 2026 13:24:10 +0800
Message-Id: <20261226052416.87131-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Mutexes, rwsems and semaphores each keep a pointer to the first waiter.
The waiters form a circular doubly linked list, so the first waiter's
prev pointer gives direct access to the tail. This saves one pointer
per lock while keeping FIFO insertion cheap.

Each lock has its own code to handle an empty queue and advance the
first pointer on removal. Walking the queue in either direction also
requires detecting wraparound. Commit 0adc92b910b3 ("locking/mutex:
Fix ww_mutex wait_list operations") illustrates how easy it is to get
these details wrong.

Share that code in a compact list (clist). Its head contains a single
pointer and each entry still uses struct list_head. The sizes of the
three lock structures stay the same.

Patch 1 adds list_entry_safe() and a KUnit test. Like hlist_entry_safe()
and rb_entry_safe(), it returns NULL for a NULL node pointer. Patches
2 and 3 add clist and its tests. Patches 4 through 6 convert semaphore,
rwsem and mutex. In the mutex slow path, check whether the waiter is
first after reacquiring wait_lock, before deciding whether to request
handoff or spin.

Lai Jiangshan (6):
  list: Add list_entry_safe()
  list: Add compact lists (clist)
  list: test: Add KUnit tests for clists
  locking/semaphore: Use a clist for the waiters
  locking/rwsem: Use a clist for the waiters
  locking/mutex: Use a clist for the waiters

 Documentation/core-api/list.rst |   9 ++
 drivers/acpi/osl.c              |   2 +-
 include/linux/clist.h           | 223 ++++++++++++++++++++++++++
 include/linux/list.h            |  13 ++
 include/linux/mutex.h           |   4 +-
 include/linux/mutex_types.h     |   2 +-
 include/linux/rwsem.h           |   8 +-
 include/linux/semaphore.h       |   6 +-
 include/linux/types.h           |   4 +
 kernel/locking/mutex-debug.c    |   2 +-
 kernel/locking/mutex.c          |  51 +++---
 kernel/locking/rwsem.c          |  85 ++++------
 kernel/locking/semaphore.c      |  39 ++---
 kernel/locking/ww_mutex.h       |  27 +---
 lib/tests/list-test.c           | 266 +++++++++++++++++++++++++++++++-
 15 files changed, 586 insertions(+), 155 deletions(-)
 create mode 100644 include/linux/clist.h

-- 
2.39.5 (Apple Git-154)

