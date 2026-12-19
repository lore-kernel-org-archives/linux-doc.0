Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641268;
	b=0shlI12otJv0wR98X7wIz8E0w3VOfWBg76iyrrjDaGz7gZlxZjh4L4bvB0wEPqXt3IYm
	 z2RY6Lo/bHUY+L30qpuymqvmph9NuuAhdu+7XQmsg0GbXs1QD3x3NLLirrlJYVy5aOF+R
	 ruXHyMyrEGQpNanO1xl4qLUfOV9S9A+yXgEgp3gIIo/F9G0IlMUedxkbLeuMVx0v/USGr
	 kb/Z1sEhzAB82+mn9k7IcvLIgpgwu4Cje4XFxOSXePR2HkJ19EmFghHbBgTOa/L1IfiqF
	 VoRfScTBO46dtsYAsSWWmdo1TaBgR+/44D/3/9wHlClGV5DdoZbGf9dWO1PNj9CWptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
	b=EwxoacgrLgDG2gVPld+CP9NzJOPA4Y6PX6R2CsbkcbWOF/o+bSHlQ/1qVphg1Aje1dDu
	 293DYx7m8qSXghGukLu2XB2qDlu1tG7USuZIwg2SnHxAZkhff7M8TNJ5k+eN2N4bhXCPz
	 C98dpW9gQR/uM/7A3mFIvsDhNOxAfDeRCe9hR17stf5BDGMy3/AHKUwAzcTwyjNsaPo/t
	 qY39WagZTztgbkCxVGYgakwv+4nyWCMLMdC52FOQABS25zZyUIzGyFPRLXFRHV9LkKImY
	 Ost9ZN8O8x8/xVtfdwuLE6OgJHIGNqvnwamIduDK3KT1kM+Iz7YpIF2yGL9cQ7pae5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB81606A32D
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 00:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so875769f8f.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641267; x=1798246067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=cScxn6YEjiUn48xeMaGmQ9wbxBf3MASHP3CI8XslmzTjyOnuwHrAOeSGSqh1ltZX3l
         B/z3skqupsWyn7LpVRwg/cXI+pfC2zcSv4LwwH8Wy/NZEQoKLL28H+i/kemU7E8WS3L5
         rb/+8snRWO5ZyQ09DSGxx173bD34WGxIpKyC5pgkyr9ge6VHgB6vD+IfR3RrS91GgmJF
         N79b93geAKMyuZked5Tizoc2dBK2F94i0J7Nmk/PWeqOUhvDSKe4chcKUGgZUHlt5zA0
         Jt0Etmq8oPdrCmD2H3xx8jb6KCPN9zMjcQVh0lT3XxALwFzgvRh3JtvdVWGGto1z3ldu
         IDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641267; x=1798246067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=kJUFUF+W+UqA26w+Ll2U27fn6o3yfLb/Yvig6q/ybp0LJANmlv8idYXc22BKWRse1d
         Sjl9zkeD3HBLEPCgTL4CJjNPwbecvh41H6KYXUsFO93ehhRgrU5WBpXMHFJyPGdvPfiQ
         V2BNEgo+1MoeCLzn3rvi9jxydzvB+V5dEQyrlvA1r7zih+A4YD/K8m2rOoDTXjyByNLW
         IF1ltJdjj4YTKX9BULjLsbHdV/dnst5saIaa9UrHSMstvuWvkfnuV7zydNUmBja5x4d7
         qqJG0quglvL7Ju4BABgAWK552uJ9rJ3q9ImIvFUiYFfGx3+yi6m/3yuV+/o0qTyel5ob
         ffwg==
X-Forwarded-Encrypted: i=1; AL+hErHJlaqzxksjnFJkufzIcL8cyQkr0urKD9R/nT62ozeOYOdRKu4YwbKQivFp6ZnzZ8RwyMBG8qSJvrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnyJHS7ctIXrdoNBEz1WPYV60j0jYx1BPlmr9cofdilIBSYXHW
	atxzzK4IzCZ4B5DW/X8QzSMRosEZD/FtItrwd3REdyttqlm+W0xeYMPz
X-Gm-Gg: AZFdTZdAlV3cgnSSjAY4/dNUYLIQysRdngowTt/e5+JTG7kEjBrFyAmVrxd82hLsb6K
	uDv05QtQ0/Vi5QAVprBrXYRzvILYBLv1u5NGUOznqo2WulCEmSh0+38fCnxDPUSXgk+PyZaoN9h
	I4a8xvEteREt5vvyRhnZg8KdDppbImqKY55TJFXCiT5bqXOcgZ+lv+UqjOU75QWOjgWGGk8KIcn
	Xerl+krqwchHvCgxR9tz49uHoLO0x2pxY/LFQOByA/MnsUnIPppUMHQBlwb3vdBhETptbJRmSdg
	hcnuoTNn6v1R+50ZeXPo5wW7gqPupE9wXQCbdM/RBDqqy5G9jogMhCLsEH5L0SH6+ERr0Er9u3D
	bWJq2TmWOi9r9OR++UyEB3YKxw59Vqunyk+rkisWp5lVYd73Wt+vjVTdTvy1ZFp0kh5dxwgQ0Ue
	+g8CXV94zCHpcGVw2JGYgix/78tDEmljDvjurVBov/NgVhe7bZcrkgBMMYGXTzzCj9xUaviiluQ
	ZdJCUJ7X5iwNFq+4YIIVKe1iIp7cJDuxM6W3Sla3k7daN5iynGEB/EGV+hMHK/pyxMxlhPDGNJR
	/+LnnkdyeOsQaj80DhD/J/75zfv2XL/9SusnrEnuQ6kL0M/wpiU+rDkJTehHEz2UTYLHMCb32Qc
	EuJziXz/Pl6o+9bH+biQn7UwYIqbXZF9toTMcXSh3Twp/zy6JmYAdpsougdG/IpUPJB94ao7dbp
	jLnecBuI3Hs16p/5RSoLNxDlqn55OjcvsgiUy0I2ZRUN0tmZsS1isf
X-Received: by 2002:a05:6000:2dc7:b0:4eb:b329:ea73 with SMTP id ffacd0b85a97d-4eee26707dcmr151747f8f.19.1797641266633;
        Fri, 18 Dec 2026 16:47:46 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm409701f8f.0.2026.12.18.16.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:47:45 -0800 (PST)
Date: Sat, 19 Dec 2026 01:47:43 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Nam Cao <namcao@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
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
In-Reply-To: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>

Hi Gabriele,

On Mon, Dec 14, 2026 at 10:35:28AM +0100, Gabriele Monaco wrote:
> > +	if (p == current)
> > +		da_handle_start_run_event(sched_waking_current_opid);
> > +	else
> > +		da_handle_start_run_event(sched_waking_opid);
> 
> Mmh, so essentially with threaded irqs, your new sched_waking_current event is
> the same as a regular sched_waking, but you're allowing a new state that
> shouldn't be expected (irq_off=0,preempt_off=1), right?

Right for the timer case. With threadirqs the timeout in my reproducer
runs in ktimers/0, so p != current and both checks still apply.

The state can still occur with threadirqs though, because
__local_bh_enable_ip() runs pending softirqs inline in the calling task
with IRQs enabled.

> 	if (p == current && !IS_ENABLED(CONFIG_PREEMPT_RT))
> 		da_handle_start_run_event(sched_waking_current_opid);
> 
> Or even, since that happens in softirq context, couldn't you check the softirq
> status instead? (only on that event, softirq on PREEMPT_RT is pretty much thread
> context). Something like:
> 

I tried p == current && in_serving_softirq(). It works on non-RT, but
not on PREEMPT_RT. There a task also wakes itself from plain task
context with IRQs enabled, because spinlock_t does not disable them.

A blocking SCTP connect() over loopback does it reliably:

  try_to_wake_up
  autoremove_wake_function
  __wake_up
  sctp_do_sm
  sctp_assoc_bh_rcv
  sctp_backlog_rcv
  __release_sock
  release_sock
  sctp_wait_for_connect

release_sock() processes the COOKIE-ACK from the backlog and wakes
current, which sctp_wait_for_connect() has queued on asoc->wait. With
16 connects on PREEMPT_RT, the softirq check reported all 16, and so
did the unpatched monitor. v1 reported none.

So I would keep the v1 condition. The p == current path in
try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
("sched/core: Optimize try_to_wake_up() for local wakeups") and only
needs preemption disabled.

If you prefer to keep the stricter check on non-RT, p == current &&
(in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and the
timer reproducer. It describes where such wakeups happen today rather
than what try_to_wake_up() requires, though.

Would you prefer that?

Thanks,
Karl

