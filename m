Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523096;
	b=tZjXFNmNQiWP/PMlVhhP50zXUnSdS5mewuyEa8DEis3tWK86t+s/xGnO6sYRv00quTHG
	 FaiQ1HvRmpdditTZ6tyhM2oOOE2k6BR6VS34YuFrXyL0TdQdqsqZ3QS6/v4r3qwTziPjQ
	 eEByjWIVJQlb5mRlroXHRC8pkKHtP9mZGOeRq171Ke+IgM/Jx2QB6xUnqYklQROVto7fc
	 E1bR/yGDlDvnOedddBRkclVBslVG33ih/je1phdN80d0GH4Y4ApQFHLR21Gx2ttNUcj32
	 +94VO8Ub/dPLKSfclI5S3LxoJK0MDHbXgoXLgfoAwH7ohUIwl+1W1qdqvfI49oyQmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
	b=mmx7d+Uf+cwRV+awr4itFgi4mHB5hlfmEDrPrrLNVEjJe7vzlZDUmg9RB0IhbLBNe+sL
	 dNGOtuF7nnmFgRYU7h67ZbpwYFPIpwgLydcjUaY2zM4aj5roKNXQX4/W/pCXNJlWNLjVD
	 aWVEDFxjOD0tIG0bRKRV8UN82Mm2YzYVsY5jlx8ixVrVPb0G/BH0uhIJkh1vYPNau73VK
	 sgt7mqUh4HLUigMoEr25H/QUOXzOwgXWW/GmaEe0J6AsKMxRnmZLBFAiv486K53uHSStH
	 IGi6wYf8OkEue5KmTujKx6g6MD99NEUO3Q8osG7+vXHP0hpRX8hLssg/T/KoW5iXLzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYCpDxrM;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676B9606A685
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 15:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYCpDxrM
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso1145709eec.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 07:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523095; x=1798127895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=pYCpDxrMlNWmpg+sgEWR0Wlat/u7VcCYifV6PWW9BMHFERqBMOqvG1LkG+M7W7Ofhy
         aNb11dbQ5qWDwh9LqMAmluvz8fkyxc9ZUwn5plRLOt+mxVLH/Z51xz4scealQsrgXuX6
         c3xaCt48jlT3E+U1ic3sAKMwNBrOkOZTD6AEREnrydN/XN+/ZiTyuaGt7HqbI35CqwqD
         nXwBPxdvXqs5eSpaQFuFeuhkURTtvVLVeZE3GrkSQFMcMk6IQA1AIKlNhDAWaRUSJ1rU
         t4MSuL6FmfrzXXx+SrVnx5v9cR62w7hnev1wjSTOrXmvvPBUon04h84aRKkKWUa7STXa
         sOTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523095; x=1798127895;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=UizQ1H1rQN5fb+2pdHoLnRpcgcYG9e734zqDzB+f/lz4yRibg0BVty+fY/qZYNzH0J
         7GlVb5r7aXWY1xXUr9Ja2dvNhC6AJfQx9q+Uxjhq2UmmGn9tA618YAbV/GfoTco5U/cJ
         8fz+eY3vRFTYa6nP8A4fXsK2h+Bl6bl6eMj/p+/7Xua0/cUfNw8/uXY8CSLvLaqeYOb6
         /8kNX7Al7PdMiwjR3+H0EoOn+z+yJFgWOUUsAfZ2v5XF6Ha7KdtzEGhhnWmgN+wfLKAy
         Dsmb9txZzSIod7xcgVrMHaOi8tPaOjSC23+zZIjme3PI/flHdBkIdAyFzqH4S+7AQTld
         GYUQ==
X-Forwarded-Encrypted: i=1; AL+hErFQ3OmlOGLRKT15rGKbuOaN0+KK95o8yMqa1t8PTaIGSl8p03/VadUCRLTrlO5Ex+vuVTKHA0Il1Kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVTi2hfFvFsL6CYl2YYjfV11kxvB95MxV0GJNx3Wdy+mhLlCb8
	38tpB4HCgTZKXXM9bL2ZjFnItgHp3KI24u4H3GR979Sax65RjCNkfjXgQSLJrfGminggw59Bg1Q
	OqSCgig==
X-Received: from dybmf41.prod.google.com ([2002:a05:7301:929:b0:389:e6cb:b515])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5408:b0:386:a193:9afa
 with SMTP id 5a478bee46e88-38a725a4c13mr2751427eec.11.1797523079755; Thu, 17
 Dec 2026 07:57:59 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:51 -0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-1-surenb@google.com>
Subject: [PATCH v2 0/5] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v1 [1]:
- Added Reviewed-by, Tested-by and Acked-by tags, per Lorenzo Stoakes,
  Chuanhua Han, David Hildenbrand.
- Changed vma_start_read(), trylock_next_vma(), and lock_next_vma() to
  return an int error code instead of an ERR_PTR() VMA pointer, per
  Lorenzo Stoakes.
- Added a patch to handle !CONFIG_MMU consistently across VMA locking
  APIs.
- Renamed struct vma_read_ctx to struct vma_read_context, added
  vma_read_context_{init,is_mmap_locked,mmap_lock,lock_next}() helpers,
  and converted fs/proc/task_mmu.c to use them throughout, per
  Lorenzo Stoakes.

[1] https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (5):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 144 ++++++-----------
 include/linux/mmap_lock.h          | 169 ++++++++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++--------
 kernel/bpf/task_iter.c             |  57 ++++---
 mm/mmap_lock.c                     | 244 +++++++++++++++++++++--------
 7 files changed, 443 insertions(+), 277 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

