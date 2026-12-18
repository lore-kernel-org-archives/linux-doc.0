Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587857;
	b=SWdKwRVeIBBZAxVYOexn2MCZPua8Vj8HvRLACQo1ImzSKJP3SOcrzUumNGVKjjU4AUuO
	 NJ1Pu8lQi1tLopM9iq1s+Z8EkJWCkjBfyEYNSo4/H+qdKRQ9Wj49fw+uO9nnzMYbkrE5b
	 odej6tkdRetwvg+AYU8Kc3IC8X7CjhJUsmPeW5Y0lVqSTHbixzEsynLp38vsACtuVmr8C
	 pWqzaq18x+toGLRt7uihjur/4RrCGkW/sKa2xmzBQiA1LZTp972JoDQwkTo1+BRiV6U6M
	 PrQiPjsK0xLARAxHGdwYKx1afBGQhawdKbBZ1vgAeoFPF1OfW1ROyN7zvw/mcTK2eOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587857;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2FTxSGiNuACzQGG85Wt0njM0Ahfvr8YXjYzItKv40RU=;
	b=O3NKGkKmwZcDmNZP6UVHpQz3DzM7ffXp3VMbUzFjEExrdUVb4NWJG6sVKr+o7vl7cKIl
	 o09mAOKlm9jQCmwXzY12EsA8idEYWQ9PO6MceLg8rxQSEczDabQkiPVs21XdgD5OVBUF8
	 QXofyFlUBMkcSxKZjocJlbgI4DukcYF3LM84ahkzJfpV+SX6Kay+65ivJp3CERnERkb39
	 1nlxn4x3kV810tbuRp+dF+eTcD5/LJwbxs9HbaSQBmZbNcQhdus6j5ZnzlcBM+J2gB8hC
	 8kd5HZjKosWWp4W6sj6VoEPmev2Vr9tf6XL/g2uvQ/DNKMUh3XHEptlY9nOLunj92Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kecyaKmB;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E772606A682
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E772606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kecyaKmB
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vDOmVFMcoLslSIC3kk8krG0NJqeAygczHZqgbi5nVaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797587854; v=1; x=1798192654;
 b=kecyaKmByc0DpJkuung4IQF8Ybvy/YPIgXnHJAyKLACwJ+oUOTCi5RPFEsL0IF9i6UVOy/K8
 EYmi5W6XebfeCjA3hv3bzpUGbke0IAfJB+1LC4eNYf8hIv/+acccX5nXyrDH4SlVX0bbzEo/eL2
 R0Eodf8V9lz/Pzuz4BejVaPI=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bcd177cfa433142f;
	Fri, 18 Dec 2026 09:57:34 +0000
X-Mizu-Trace-ID: bcd177cfa433142f
X-Migadu-Flow: FLOW_OUT
Message-ID: <37df1b6d-3c41-4623-8c40-a7ad66ba302f@linux.dev>
Date: Fri, 18 Dec 2026 17:57:27 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH cgroup/for-7.4-fixes] cgroup/cpuset: Handle the mm of a
 thread group whose leader has exited
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Waiman Long <longman@redhat.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Zefan Li <lizefan@huawei.com>,
 cgroups@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261212130049.185644-1-ridong.chen@linux.dev>
 <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:55 AM, Tejun Heo wrote:
> Hello, Ridong.
> 
> On Sat, Dec 12, 2026 at 09:00:49PM +0800, Ridong Chen wrote:
>> Add task_is_mm_owner() to choose the thread that handles the mm, which
>> is the leader if it is alive, or the first live thread with an mm in the
>> thread group otherwise.
> 
> The following patchset makes cgroup track which cgroups a process belongs
> to on its own, so that a process whose leader has exited is found where
> its threads are:
> 
>    https://lore.kernel.org/r/20261215205342.1042564-1-tj@kernel.org
> 
> It adds css_proc_iter, which walks the processes of a css and visits each
> once whether its leader is alive or not. Can you take a look and see
> whether handling the mm through it would work for you?
> 
Hi Tejun,

Thanks for the pointer. I looked at whether the mm can be handled
through css_proc_iter.

For cpuset_update_tasks_nodemask(), it works for the mm part: walk the
processes, and for each one find a live thread with the mm through
find_lock_task_mm(), as the memcg OOM scan does in patch 11. The
leader from signal_get_leader() may have exited with a NULL mm, so the
iterator alone isn't enough, but with find_lock_task_mm() each process
is handled once and task_is_mm_owner() isn't needed there. The
per-task nodemask update still needs the task walk. In a threaded
subtree, processes belong to the thread root, so the walk finds no
process in a threaded cgroup below it.

For the attach path, cpuset_attach_task() works on the tasks being
migrated in the taskset rather than walking the cgroup, so
css_proc_iter doesn't apply there, and task_is_mm_owner() is still
needed to pick the thread which handles the mm.

So css_proc_iter can cover the nodemask path, but not the attach path.
As the fix is meant for stable, would it be fine to keep it as is and
convert cpuset_update_tasks_nodemask() to css_proc_iter after your
series lands?

-- 
Best regards
Ridong

