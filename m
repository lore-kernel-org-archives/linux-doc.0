Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262839;
	b=XnfXPrAtNUQ8Kg/OWpcsA0BCHfNlpkT5N9SKtBYHJLM+61vsFFUC301qnxgNKPz+WTnM
	 ihFkNkUT+244QuFrH4sM4j/YXti4JJc10IlC+MMX3V8h9h5k/nQioOJj2CECYNpNtAn8I
	 IgaRDZjjwLsfGto7X4iLQYX/7vU+bZfajXklmOyXnus5i5DbsoX0sC+XYffyLaYpDuozO
	 4O/jg6Fi+1EgE+jZdR6c+8IwM9cKU4HEhef6CzPI/D8UsSzvEL9BUAX43WoHiQPdQS6Jc
	 GBgNKYdpaI1zrKFEmmI7yGL80zgZXkg4LhEWE2CYBRcqJqtlcE85xzpVWaxX8PEhf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
	b=HGJFywUxtekKBAzfeUHgk9KOWWmzOt8SweJNhlEfoP46Y2HWPVgSW19bcuii3gVVk+4e
	 R58FYASmlZec1TjCX+crbFglZrpKZTk1nThHqWNAhCoOew1UQvFGFu3r39YO33+ALkdNo
	 9+cLn0ngSY0dlPUqzbkSn3phHXOncduCE1LdjdDH8Da4SGNEnHBM9pDCEIdsn/o0RKrs2
	 EWKRyyW3glX2WaihhvMExBI2ddQxEP991CLqe25vk5NXfxN/hYd6rnYhLZ5DVufFeBvCI
	 l0/0vqL57EWv1kMQwC/vmEePmrShzF9KUyvma/43SosG5jxb6JKqaneNrLjYYQLC9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="K/XAn5ZP";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA8D606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=K/XAn5ZP
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04bea9a93so31932595ad.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797262837; x=1797867637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
        b=K/XAn5ZPSvv4jbkAiWSjHP5pyRDQ8dShyo0bVHfERKDVj7YEmMyJwOqWLXyvlxdsxW
         QcnaMHZi6DqHhobhxiGWb43clM4vsgIwIFiM9W1ns6m47N9uzWHfYQSphWhU5Mq4d6Jb
         grswzzntlfSiepaD0Xuv7CIs0s3ZvCuvcDxDaiwONDvkdnqfUS7y3Q4PqL+cor9bb+Zl
         lpZC4QtNJnWFwJN4yoOBxk58xgblmRQdGKK1oMzto+P+MgrZxk7sr0JqdbtUt9LQn2Af
         O2dZ4OUoYuUMDECuNEr6Fy5QxHKxQS4w2BKL7VPvEFGksVjDI/bOpMcSQEySJHCvypvW
         Wm0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262837; x=1797867637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBYKgrKQ1uJPN9LqQpBQ+Jh5Gb11FwqsIbtUJOYzeEI=;
        b=ORs16bfgDkB0ckHiPd9mj9Z4MnT7k8rA0/Ue8mMIAdYwlPzsA7bMl8lk4ZFj8QNsYq
         L47BJl92J1R9A5Kqw7FtEGFr0VVtRdFZ+v5KL9C6UKH9MK7EBGfL/W6svP4+trMr/OH+
         c61q+xYL/uPXAELl+1zOee2m7oevGDXVelx3GW3/9U5aixKdX31Yn903QvFP6W1XERbw
         mKeOYlMGqzIKNzl8jSpLRcemY2Scbs0vA2d7OXAY+xRClFoM7DMmj2ddZ34Fw2C6YRXJ
         pAOU74kW04KP/q3Zme/I5QHiJDwiBNgIOeoqG09zMEPTQA/lgZeLyTQ/AWjyaREi6W7W
         3jaA==
X-Forwarded-Encrypted: i=1; AL+hErEtX3tT/bHjdw6Ypc3o04oww4zJbDOy3zf2TP92TherWa+DthxsfyaJQVmn2sWSbDiIo2W4zKtdZmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQCxsPE8tFeSuYXJtEqqxAnhsEEUdSGW8PwTUyV9vwntDBL3ay
	ZLP+3lO9RxV1EOgZ05+kWDNFiiQLXTq4Lxon7pB3RnwzppAqIgW+zNTwmSvHX1sWOLx2FQsTkXY
	8E/C1UDHO
X-Gm-Gg: AZFdTZc/+nxXazT76kwScTv1vpl8hosVyQ+7sujWJTAgqLV7N7vsOLPR/HiE/JJvrDh
	LhKQMRs5/sBfD9kymhdQLHbXF84flCgervCEO5O1fROCEzJzUsJBrPf034t+m7LMtzHNPiN4WN1
	rqs/h0wk6eEGUVwf8MizxITYzQ1OPu51irNqJdrFjvqAR/Cjp4ekeY7S39m2W6fz25MTbcW+nwF
	fDpTw06Y3oTzp9hGJP9iTWL7ztj8p868aUAb0audisUXXJt5/YkOe7hZrjV+1bVAYr/pBiom9mW
	02Q+NqLPFd0HBkcqM+M9XvhaNNgzRpqUZBIeERfJ8Zfbzib3djvRfVwkCQnBBFRiMmQdfJ1+NrQ
	/7CR//CYmBtMHbvSZbYGFMXB/a1cIoImczvJdrJmWt2KpE1IHHwlxqxhzEsuW5+rr4rl2VYR/qm
	b695syn9PuO88ldZxD6m8xcStZIQ+gTERrUORY+z7J/HzE8GiZ7ltqszf6WuK+x6hZmHTAM/VtY
	ONtRy9DDGxOeSVlrrBgj4/guxjnS0lPODHRNiePOPZd1cU0ypSq0htIt2JU3wBq+57OCDfSsPsR
	Jn4YYlkkXkw736p1OzZ9VOf+/wvvHrEmtf8ACCMCTklynZ+7w8Ng/p+Ud6et3Um5DJs7ozCLku+
	ulPkMPAszvNvgjRfpZblu
X-Received: by 2002:a17:903:124c:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f4a93e8723mr62817105ad.16.1797262837055;
        Mon, 14 Dec 2026 07:40:37 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm49280425ad.5.2026.12.14.07.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:36 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	rjethwani@purestorage.com,
	brauner@kernel.org,
	runyu.xiao@seu.edu.cn,
	leitao@debian.org,
	jiayuan.chen@shopee.com,
	zirajs7@gmail.com,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net-next v3 0/2] kcm: bound message memory by send buffer
Date: Mon, 14 Dec 2026 15:40:07 +0000
Message-ID: <cover.1796951967.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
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

KCM message construction can retain page backing and skb metadata beyond
what the current socket write-memory accounting charges. A non-root
AF_KCM sender can trigger the issue without a TCP attachment or BPF
program. This series accounts retained message memory against the
per-socket send budget and documents the resulting transmit limit.

An LLM was used to help create this patch.

This bug is tracked at: https://bugtracker.nebusec.ai/f/12034 (12034)

Changes in v3:
- Charge the backing folio once per message, rather than once per page
  fragment from the same folio. Charge page-frag backing once per message.
- Use exact skb truesize for admission and bound waits by the space needed.
- Retry allocation after a bounded memory-pressure backoff, and recheck
  the live SO_SNDBUF budget after a wait.
- Document the per-message budget and the effect of a later SO_SNDBUF
  reduction.

Link to v2: https://lore.kernel.org/all/cover.1796043121.git.zihanx@nebusec.ai/

Bug details:

kcm_sendmsg() retains page fragments and skb metadata while building a
KCM message. Charging only payload bytes lets fragmented messages retain
more memory than their socket write-memory charge accounts for. The patch
tracks page backing and skb truesize in the message, charging and
uncharging it symmetrically as the message is built, sent, or discarded.
The budget is per message against the KCM socket's SO_SNDBUF; shared page
backing used by different messages can be charged once to each message.

Reproducer:

Build and boot the patched kernel with AF_KCM enabled in a 2-vCPU, 2-GB
x86 QEMU guest. From a root guest shell, run the reproducer as UID 1001:

    su -s /bin/sh test_user
    id -u
    gcc -O2 -Wall -Wextra -o kcm-mini-poc kcm-mini-poc.c
    ./kcm-mini-poc

`id -u` prints 1001. On the unpatched baseline, a 64-MiB SOCK_DGRAM send
with requested SO_SNDBUF=4096 (effective 8192) returned 64 MiB; the
following one-byte send returned EAGAIN. On v3, the 64-MiB send and the
following one-byte send both returned EMSGSIZE. A one-byte send with
requested SO_SNDBUF=32768 (effective 65536) returned 1.

v3 reproducer output:

    requested_sndbuf=4096 actual_sndbuf=8192 payload=67108864 first_send=-1 (Message too long)
    second_send=-1 (Message too long)

------BEGIN kcm-mini-poc.c------
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

int main(void)
{
	const size_t size = 64 * 1024 * 1024;
	int sndbuf = 4096, actual, fd;
	char byte = 'x';
	char *buf;
	ssize_t sent;

	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0) {
		perror("socket(AF_KCM)");
		return 1;
	}
	if (setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf))) {
		perror("setsockopt(SO_SNDBUF)");
		return 1;
	}
	if (getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &actual,
		       &(socklen_t){ sizeof(actual) })) {
		perror("getsockopt(SO_SNDBUF)");
		return 1;
	}
	buf = mmap(NULL, size, PROT_READ | PROT_WRITE,
		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	if (buf == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	memset(buf, 'x', size);
	sent = send(fd, buf, size, MSG_DONTWAIT);
	printf("requested_sndbuf=%d actual_sndbuf=%d payload=%zu first_send=%zd",
	       sndbuf, actual, size, sent);
	if (sent < 0)
		printf(" (%s)", strerror(errno));
	putchar('\n');

	errno = 0;
	sent = send(fd, &byte, sizeof(byte), MSG_DONTWAIT);
	printf("second_send=%zd", sent);
	if (sent < 0)
		printf(" (%s)", strerror(errno));
	putchar('\n');
	close(fd);
	munmap(buf, size);
	return 0;
}
------END kcm-mini-poc.c------

Additional runtime tests used the same KASAN-enabled 2-vCPU, 2-GB QEMU
guest. The AF_KCM sender ran as UID 1001. Results:

- SO_SNDBUF checks: requested 4096/effective 8192 rejected a 64-MiB
  send with EMSGSIZE; requested 32768/effective 65536 accepted a
  one-byte send.
- With net.core.max_skb_frags=1, a 126-point splice sweep over requested
  SO_SNDBUF values 2200..3200 passed the coalescing boundary: at 2528,
  the first one-byte splice succeeded and the second returned EMSGSIZE;
  at 2536, both succeeded.
- A 64-KiB splice from a 2-MiB hugetlb folio succeeded with requested
  SO_SNDBUF=2 MiB (effective 4 MiB) and net.core.wmem_max=4 MiB.
- fail_page_alloc forced a page-allocation failure in the UID-1001
  sender's page-frag refill path (min-order=0). With SO_SNDTIMEO=2 seconds,
  it remained blocked after 500 ms, then returned EAGAIN after 2026 ms;
  sk_sndbuf was moderated to 66496.
- A second fail_page_alloc run reduced sk_sndbuf to 16864; the next
  65536-byte send and subsequent one-byte append returned EMSGSIZE, and
  zero-length MSG_EOR returned 0.

The fail_page_alloc probes were run from a root guest shell. They set
probability=100, interval=1, times=100, min-order=0,
ignore-gfp-wait=N, task-filter=Y, then write 1 to
/proc/<sender-pid>/make-it-fail. The sender drops to UID 1001 before
creating the AF_KCM socket. Compile and run the probes from the guest:

    gcc -O2 -Wall -Wextra -o pressure-wait-kcm pressure-wait-kcm.c
    gcc -O2 -Wall -Wextra -o pressure-shrink-kcm pressure-shrink-kcm.c
    ./pressure-wait-kcm
    ./pressure-shrink-kcm

For the coalescing sweep, set net.core.max_skb_frags=1 as root and run
as test_user:

    sysctl -w net.core.max_skb_frags=1
    gcc -O2 -Wall -Wextra -o coalesce-boundary coalesce-boundary-poc-unprivileged.c
    su -s /bin/sh test_user -c ./coalesce-boundary

For the large-folio splice test, reserve two huge pages and raise the
send-buffer maximum as root, then run the probe as test_user:

    sysctl -w vm.nr_hugepages=2
    sysctl -w net.core.wmem_max=4194304
    gcc -O2 -Wall -Wextra -o large-folio-splice kcm-large-folio-splice.c
    su -s /bin/sh test_user -c ./large-folio-splice

The probe sources follow.

------BEGIN pressure-wait-kcm.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>
#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif
struct shared {
 atomic_int ready, go, done;
 long queued, partial, blocked, append, eor;
 int err_queued, err_partial, err_blocked, err_append, err_eor;
 int sndbuf_before, sndbuf_after;
 long elapsed_ms;
};
static int write_file(const char *path, const char *value)
{
 int fd = open(path, O_WRONLY); size_t n = strlen(value); int ret;
 if (fd < 0) return -1;
 ret = write(fd, value, n) == (ssize_t)n ? 0 : -1;
 close(fd); return ret;
}
static long read_num(const char *path)
{
 char b[64] = {}; int fd = open(path, O_RDONLY); ssize_t n;
 if (fd < 0) return -1;
 n = read(fd, b, sizeof(b) - 1); close(fd);
 return n < 0 ? -1 : strtol(b, NULL, 10);
}
static int sndbuf(int fd)
{
 int n = 0; socklen_t l = sizeof(n);
 return getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &n, &l) ? -1 : n;
}
static void child(struct shared *s)
{
 struct timeval tv = { .tv_sec = 2 };
 struct timespec a, b;
 char *buf = calloc(1, 180000);
 int fd;
 if (setuid(1001) || !buf) _exit(10);
 fd = socket(AF_KCM, SOCK_SEQPACKET, KCMPROTO_CONNECTED);
 if (fd < 0 || setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv))) _exit(11);
 s->sndbuf_before = sndbuf(fd);
 errno = 0; s->queued = send(fd, buf, 98304, MSG_EOR | MSG_BATCH); s->err_queued = errno;
 if (s->queued != 98304) _exit(12);
 errno = 0; s->partial = send(fd, buf + 98304, 32768, MSG_DONTWAIT); s->err_partial = errno;
 if (s->partial != 32768) _exit(13);
 atomic_store_explicit(&s->ready, 1, memory_order_release);
 while (!atomic_load_explicit(&s->go, memory_order_acquire)) usleep(1000);
 clock_gettime(CLOCK_MONOTONIC, &a);
 errno = 0; s->blocked = send(fd, buf + 131072, 32768, 0); s->err_blocked = errno;
 clock_gettime(CLOCK_MONOTONIC, &b);
 s->elapsed_ms = (b.tv_sec - a.tv_sec) * 1000 + (b.tv_nsec - a.tv_nsec) / 1000000;
 s->sndbuf_after = sndbuf(fd);
 errno = 0; s->append = send(fd, buf + 170000, 1, MSG_DONTWAIT); s->err_append = errno;
 errno = 0; s->eor = send(fd, NULL, 0, MSG_DONTWAIT | MSG_EOR); s->err_eor = errno;
 atomic_store_explicit(&s->done, 1, memory_order_release);
 close(fd); free(buf); _exit(0);
}
int main(void)
{
 struct shared *s = mmap(NULL, sizeof(*s), PROT_READ|PROT_WRITE, MAP_SHARED|MAP_ANONYMOUS, -1, 0);
 pid_t pid; char path[80]; int status;
 if (s == MAP_FAILED) return 2;
 memset(s, 0, sizeof(*s)); pid = fork(); if (pid < 0) return 3; if (!pid) child(s);
 for (int i=0; i<5000 && !atomic_load(&s->ready); i++) usleep(1000);
 if (!atomic_load(&s->ready)) { kill(pid,SIGKILL); return 4; }
 snprintf(path, sizeof(path), "/proc/%d/make-it-fail", pid);
 if (write_file("/sys/kernel/debug/fail_page_alloc/probability", "100") ||
     write_file("/sys/kernel/debug/fail_page_alloc/interval", "1") ||
     write_file("/sys/kernel/debug/fail_page_alloc/times", "100") ||
     write_file("/sys/kernel/debug/fail_page_alloc/min-order", "0") ||
     write_file("/sys/kernel/debug/fail_page_alloc/ignore-gfp-wait", "N") ||
     write_file("/sys/kernel/debug/fail_page_alloc/task-filter", "Y") || write_file(path, "1")) {
  perror("configure fail_page_alloc"); kill(pid,SIGKILL); waitpid(pid,NULL,0); return 5;
 }
 atomic_store_explicit(&s->go, 1, memory_order_release);
 usleep(500000);
 printf("sender_still_waiting_after_500ms=%d\n", !atomic_load(&s->done));
 for (int i=0; i<5000 && !atomic_load(&s->done); i++) usleep(1000);
 write_file("/sys/kernel/debug/fail_page_alloc/task-filter", "N");
 write_file("/sys/kernel/debug/fail_page_alloc/probability", "0");
 waitpid(pid, &status, 0);
 printf("uid=1001 sndbuf_before=%d queued_batch=%ld partial_before_pressure=%ld\n",s->sndbuf_before,s->queued,s->partial);
 printf("pressure_send=%ld errno=%d (%s) elapsed_ms=%ld sndbuf_after=%d\n",s->blocked,s->err_blocked,strerror(s->err_blocked),s->elapsed_ms,s->sndbuf_after);
 printf("append_after_pressure=%ld errno=%d (%s) zero_eor_after_pressure=%ld errno=%d (%s)\n",s->append,s->err_append,strerror(s->err_append),s->eor,s->err_eor,strerror(s->err_eor));
 printf("child_status=%d fail_times_remaining=%ld\n",WIFEXITED(status)?WEXITSTATUS(status):-1,read_num("/sys/kernel/debug/fail_page_alloc/times"));
 return 0;
}
------END pressure-wait-kcm.c------

------BEGIN pressure-shrink-kcm.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <sys/types.h>
#include <unistd.h>
#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif
struct shared { atomic_int ready, go, done; long first, second, append, eor; int err_first, err_second, err_append, sndbuf0, sndbuf1, sndbuf2; };
static int write_file(const char *path, const char *value) { int fd=open(path,O_WRONLY); size_t n=strlen(value); if(fd<0)return -1; int r=write(fd,value,n)==(ssize_t)n?0:-1; close(fd); return r; }
static long read_num(const char *path) { char b[64]={0}; int fd=open(path,O_RDONLY); if(fd<0)return -1; ssize_t n=read(fd,b,sizeof(b)-1); close(fd); return n<0?-1:strtol(b,NULL,10); }
static void report(const char *s, long v, int e) { printf("%s=%ld errno=%d (%s)\n",s,v,e,strerror(e)); }
static int getsnd(int fd) { int n=0; socklen_t l=sizeof(n); return getsockopt(fd,SOL_SOCKET,SO_SNDBUF,&n,&l)?-1:n; }
static void child(struct shared *s) {
 if(setuid(1001)) _exit(9);
 int fd; char *buf=malloc(131072); if(!buf) _exit(10); memset(buf,0x5a,131072);
 fd=socket(AF_KCM,SOCK_SEQPACKET,KCMPROTO_CONNECTED); if(fd<0) _exit(11);
 if(fcntl(fd,F_SETFL,O_NONBLOCK)) _exit(12);
 s->sndbuf0=getsnd(fd);
 errno=0; s->first=send(fd,buf,32768,MSG_DONTWAIT); s->err_first=errno;
 atomic_store_explicit(&s->ready,1,memory_order_release);
 while(!atomic_load_explicit(&s->go,memory_order_acquire)) usleep(1000);
 errno=0; s->second=send(fd,buf+32768,65536,MSG_DONTWAIT); s->err_second=errno;
 s->sndbuf1=getsnd(fd);
 errno=0; s->append=send(fd,buf+98304,1,MSG_DONTWAIT); s->err_append=errno; s->sndbuf2=getsnd(fd);
 errno=0; s->eor=send(fd,NULL,0,MSG_DONTWAIT|MSG_EOR); report("zero_eor_after_pressure",s->eor,errno);
 atomic_store_explicit(&s->done,1,memory_order_release); close(fd); free(buf); _exit(0);
}
int main(void) {
 struct shared *s=mmap(NULL,sizeof(*s),PROT_READ|PROT_WRITE,MAP_SHARED|MAP_ANONYMOUS,-1,0); pid_t pid; int st; char path[96];
 if (s == MAP_FAILED) return 2;
 memset(s, 0, sizeof(*s));
 pid = fork();
 if (pid < 0) return 3;
 if (!pid) child(s);
 for(int i=0;i<5000&&!atomic_load(&s->ready);i++)usleep(1000);
 if(!atomic_load(&s->ready)){kill(pid,SIGKILL);return 4;}
 snprintf(path,sizeof(path),"/proc/%d/make-it-fail",pid);
 printf("child_pid=%d sndbuf_before=%d first=%ld errno=%d (%s)\n",pid,s->sndbuf0,s->first,s->err_first,strerror(s->err_first));
 if(s->first!=32768){kill(pid,SIGKILL);return 5;}
 if(write_file("/sys/kernel/debug/fail_page_alloc/probability","100")||write_file("/sys/kernel/debug/fail_page_alloc/interval","1")||write_file("/sys/kernel/debug/fail_page_alloc/times","100")||write_file("/sys/kernel/debug/fail_page_alloc/min-order","0")||write_file("/sys/kernel/debug/fail_page_alloc/ignore-gfp-wait","N")||write_file("/sys/kernel/debug/fail_page_alloc/task-filter","Y")||write_file(path,"1")){perror("configure fail_page_alloc");kill(pid,SIGKILL);waitpid(pid,NULL,0);return 6;}
 atomic_store_explicit(&s->go,1,memory_order_release);
 for(int i=0;i<5000&&!atomic_load(&s->done);i++)usleep(1000);
 write_file(path,"0"); write_file("/sys/kernel/debug/fail_page_alloc/probability","0"); write_file("/sys/kernel/debug/fail_page_alloc/task-filter","N");
 printf("send_after_forced_refill_failure=%ld errno=%d (%s) sndbuf_after=%d\n",s->second,s->err_second,strerror(s->err_second),s->sndbuf1);
 printf("append_after_shrink=%ld errno=%d (%s) zero_eor=%ld sndbuf_after_append=%d\n",s->append,s->err_append,strerror(s->err_append),s->eor,s->sndbuf2);
 waitpid(pid,&st,0); printf("child_status=%d fail_times_remaining=%ld\n",WIFEXITED(st)?WEXITSTATUS(st):-1,read_num("/sys/kernel/debug/fail_page_alloc/times")); return 0;
}
------END pressure-shrink-kcm.c------

The coalescing and large-folio splice probe sources follow.

------BEGIN coalesce-boundary-poc-unprivileged.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kcm.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/uio.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

static void try_budget(char *page, int sndbuf)
{
	struct iovec iov = { .iov_base = page, .iov_len = 2 };
	int p[2] = { -1, -1 }, fd = -1;
	ssize_t vm, first = -1, second = -1;
	int first_errno = 0, second_errno = 0;

	if (pipe(p))
		goto out;
	vm = vmsplice(p[1], &iov, 1, 0);
	if (vm != 2)
		goto out;
	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0 || setsockopt(fd, SOL_SOCKET, SO_SNDBUF,
				 &sndbuf, sizeof(sndbuf)))
		goto out;

	errno = 0;
	first = splice(p[0], NULL, fd, NULL, 1, SPLICE_F_MORE);
	first_errno = errno;
	if (first == 1) {
		errno = 0;
		second = splice(p[0], NULL, fd, NULL, 1, 0);
		second_errno = errno;
	}
	printf("sndbuf_request=%d first=%zd first_errno=%d second=%zd second_errno=%d\n",
	       sndbuf, first, first_errno, second, second_errno);
out:
	if (fd >= 0)
		close(fd);
	if (p[0] >= 0)
		close(p[0]);
	if (p[1] >= 0)
		close(p[1]);
}

int main(void)
{
	char *page = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	int sndbuf;

	if (page == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	memset(page, 0x5a, 4096);
	for (sndbuf = 2200; sndbuf <= 3200; sndbuf += 8)
		try_budget(page, sndbuf);
	munmap(page, 4096);
	return 0;
}
------END coalesce-boundary-poc-unprivileged.c------

------BEGIN kcm-large-folio-splice.c------
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/uio.h>
#include <unistd.h>

#ifndef AF_KCM
#define AF_KCM 41
#endif
#ifndef KCMPROTO_CONNECTED
#define KCMPROTO_CONNECTED 0
#endif

int main(void)
{
	const size_t folio_size = 2 * 1024 * 1024;
	const size_t len = 64 * 1024;
	int pipefd[2], fd, sndbuf = 2 * 1024 * 1024, actual;
	char *folio;
	ssize_t n, sent;
	socklen_t olen = sizeof(actual);

	folio = mmap(NULL, folio_size, PROT_READ | PROT_WRITE,
		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
	if (folio == MAP_FAILED) {
		perror("mmap(MAP_HUGETLB)");
		return 1;
	}
	memset(folio, 'x', len);
	if (pipe(pipefd)) {
		perror("pipe");
		return 1;
	}
	{
		struct iovec iov = { .iov_base = folio, .iov_len = len };
		n = vmsplice(pipefd[1], &iov, 1, 0);
	}
	if (n != (ssize_t)len) {
		fprintf(stderr, "vmsplice=%zd errno=%d (%s)\n", n, errno,
			strerror(errno));
		return 1;
	}
	fd = socket(AF_KCM, SOCK_DGRAM, KCMPROTO_CONNECTED);
	if (fd < 0) {
		perror("socket(AF_KCM)");
		return 1;
	}
	if (setsockopt(fd, SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf))) {
		perror("setsockopt(SO_SNDBUF)");
		return 1;
	}
	if (getsockopt(fd, SOL_SOCKET, SO_SNDBUF, &actual, &olen)) {
		perror("getsockopt(SO_SNDBUF)");
		return 1;
	}
	sent = splice(pipefd[0], NULL, fd, NULL, len, 0);
	printf("uid=%d folio_size=%zu payload=%zu requested_sndbuf=%d actual_sndbuf=%d splice=%zd",
	       getuid(), folio_size, len, sndbuf, actual, sent);
	if (sent < 0)
		printf(" errno=%d (%s)", errno, strerror(errno));
	putchar('\n');
	close(fd);
	close(pipefd[0]);
	close(pipefd[1]);
	munmap(folio, folio_size);
	return 0;
}
------END kcm-large-folio-splice.c------

The tested image reported 7.4.0-rc5-gaa2fb7397b6e; its KCM source
matches this series, and CONFIG_KASAN=y was enabled. The post-test dmesg
scan found no KASAN report, BUG, Oops, or kernel panic; it showed the
expected fail_page_alloc traces from the two targeted sender processes.

Best regards,
Zihan Xi

Zihan Xi (2):
  net: kcm: account retained message memory
  net: kcm: document transmit memory budget

 Documentation/networking/kcm.rst |  15 +
 include/net/kcm.h                |   3 +
 net/kcm/kcmsock.c                | 586 ++++++++++++++++++++++++++++---
 3 files changed, 546 insertions(+), 58 deletions(-)


base-commit: 9bdf19a2c2479b79c9d11a5390d793f57287cd12
-- 
2.43.0

