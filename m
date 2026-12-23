Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031147;
	b=JsU1UF1pK3giou7Bxi6OxY9d/bZB1LgRzKU2vIzo2N910ZXc7A8OhyE9QVx57TJ4/tfo
	 Al7WHKKJVLtKmb4r3jL64G+COpLnLbx7horjDADEp3NRC7feHZCDshHDDdU4cid/ZUakQ
	 0JYHhS3OKWcshHQnIFG5eC2mOZ3YQNlELPL67umUqqS8xG5VZ2QsSr3CKFZlJvlqiIdYd
	 6/IPzQzFkKnFglrXMJHOPSWcNIZswmadXsNtSSOOWyhqykPVZwbMdQbKGk4dckZx8GML7
	 HJeiQYYpcDDxeEXW7JloNdskYN5EiLjdvGMY1qr0eUlu4cXeOLDZE+Zzb+JobKaO4yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031147;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PPkE6AYP2Mn/KnyNKJpA1+B4WPVOB5lN6r4Ygfv3dNQ=;
	b=W+9QFTaPx9PFSuxTCZaQhHDybZ3KzusJ686jMnbARcDSIR50NT88cqKJyshUEOnBOlUJ
	 DiAO6xNcE8OyRgPr87/DbRsMTO/UoldQEPJVx2dui4vc5b9voqyWE7hq3ax0Vsjx6uD9G
	 OfbHjYTJbsno2++p/2txAXkc33fZrbw1KSqDE6NPODdLDfmvqvdWUGR4SEybf96AoRJS4
	 0PdPMzYB3Usfojr5Vq8CH9JQNVNO5dP313+5s5i4SLbnKHoTwTxDrZw/zu/rcirZkDbEu
	 YD7PMWKMGyRPGIbMQMO0RBLb3GQU7gtyOHZVYu2mPYDziRtLlpFJYyOJfzxFj6LmfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 309FF606A333
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 13:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMAW38ghxytrO@gRAA--.35725S2;
	Wed, 23 Dec 2026 21:05:37 +0800 (CST)
Received: from [100.95.22.57] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXA1Ugxytr8z4eAA--.14328S2;
	Wed, 23 Dec 2026 21:05:36 +0800 (CST)
Message-ID: <b5258b00-32f5-4394-9a88-e36b5d11ba2b@hust.edu.cn>
Date: Wed, 23 Dec 2026 21:05:36 +0800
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
Subject: Re: [PATCH v4 3/4] docs/zh_CN: translate key request documentation
To: Yi Dongquan <1050663363@qq.com>, wy@wyuan.org, alexs@kernel.org,
 si.yanteng@linux.dev, corbet@lwn.net, linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
References: <tencent_98DCA9A4D3E162DC0F311B70509B0F357209@qq.com>
 <tencent_366A3CB9974B0BC059B81B60AAE0D0354F0A@qq.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <tencent_366A3CB9974B0BC059B81B60AAE0D0354F0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IQEQrMAW38ghxytrO@gRAA--.35725S2
Authentication-Results: app2; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3uF4fuF4xCrWkZr4fJFW5ZFb_yoWDXFWrpF
	s8KayIk3yv9r17trsakry8Wrn0yw47CFn7Kr97Kr9xtryDJrW7Kr43Kay5u343A348GryU
	Jr1ku39Fkr4a9FJanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQmb7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4j6F4UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVWxJVW8Jr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxEwV
	Cm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0x
	vE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv
	6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU24lkDUUUU
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/23/26 7:45 PM, Yi Dongquan wrote:
> From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
>
> Translate Documentation/security/keys/request-key.rst into Chinese.
>
> Update the translation through commit 028db3e290f1
> ("Revert "Merge tag 'keys-acl-20190703' of
> git://git.kernel.org/pub/scm/linux/kernel/git/dhowells/linux-fs"").

Keep commit title in a single line.

Dongliang Mu

>
> Co-developed-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> ---
>   .../zh_CN/security/keys/request-key.rst       | 184 ++++++++++++++++++
>   1 file changed, 184 insertions(+)
>   create mode 100644 Documentation/translations/zh_CN/security/keys/request-key.rst
>
> diff --git a/Documentation/translations/zh_CN/security/keys/request-key.rst b/Documentation/translations/zh_CN/security/keys/request-key.rst
> new file mode 100644
> index 0000000000000000000000000000000000000000..fcf3d88e635cd7e9dc3d2f129208a931bb2633d7
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/security/keys/request-key.rst
> @@ -0,0 +1,184 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/security/keys/request-key.rst
> +
> +============
> +密钥请求服务
> +============
> +
> +密钥请求服务是密钥保留服务的一部分（参见
> +Documentation/security/keys/core.rst）。本文更详细地说明请求算法的工作
> +方式。
> +
> +密钥请求可以由内核调用 ``request_key*()`` 发起::
> +
> +	struct key *request_key(const struct key_type *type,
> +				const char *description,
> +				const char *callout_info);
> +
> +或::
> +
> +	struct key *request_key_tag(const struct key_type *type,
> +				    const char *description,
> +				    const struct key_tag *domain_tag,
> +				    const char *callout_info);
> +
> +或::
> +
> +	struct key *request_key_with_auxdata(const struct key_type *type,
> +					     const char *description,
> +					     const struct key_tag *domain_tag,
> +					     const char *callout_info,
> +					     size_t callout_len,
> +					     void *aux);
> +
> +或::
> +
> +	struct key *request_key_rcu(const struct key_type *type,
> +				    const char *description,
> +				    const struct key_tag *domain_tag);
> +
> +也可以由用户空间调用 ``request_key`` 系统调用发起::
> +
> +	key_serial_t request_key(const char *type,
> +				 const char *description,
> +				 const char *callout_info,
> +				 key_serial_t dest_keyring);
> +
> +这些入口的主要区别在于：内核接口直接返回密钥指针，调用者持有密钥引用，
> +因此无须将密钥链接到密钥环来防止其立即被销毁。调用者用完后须释放该引用。
> +
> +``request_key_tag()`` 调用与内核中的 ``request_key()`` 类似，但前者还
> +接收一个域标签，用于按命名空间隔离密钥，并将一组密钥一起撤销。
> +
> +``request_key_with_auxdata()`` 与 ``request_key_tag()`` 类似，但还可向
> +回调的接收方传递辅助数据，默认值为 NULL。此功能仅对自行实现回调机制、
> +而不使用 ``/sbin/request-key`` 的密钥类型有用。
> +
> +``request_key_rcu()`` 调用与 ``request_key_tag()`` 类似，但它不检查正在
> +构造的密钥，也不会尝试构造缺失的密钥。
> +
> +用户空间接口将密钥链接到与进程关联的密钥环，以防密钥消失，并将密钥序列号
> +返回给调用者。
> +
> +
> +以下过程假定所涉及的密钥类型没有实现自己的回调机制。若已实现，则由该机制
> +代替派生进程并执行 ``/sbin/request-key``。
> +
> +
> +请求过程
> +========
> +
> +请求按以下方式进行：
> +
> +  1) 进程 A 调用 ``request_key()``。该系统调用会调用相应的内核接口。
> +
> +  2) ``request_key()`` 搜索该进程订阅的密钥环，查看其中是否有合适的密钥。
> +     如果有，就返回该密钥。如果没有，并且未设置 ``callout_info``，则返回
> +     错误；否则继续执行下一步。
> +
> +  3) ``request_key()`` 发现 A 尚无所需密钥，因此创建两个对象：
> +
> +      a) 一个具有所请求类型和描述、尚未实例化的密钥 U。
> +
> +      b) 一个引用密钥 U 的授权密钥 V。它记录进程 A 的上下文；密钥 U 应
> +         在该上下文中完成实例化和安全处理，相关密钥请求也可由此得到满足。
> +
> +  4) ``request_key()`` 随后派生子进程，为其设置一个链接了授权密钥 V 的
> +     新会话密钥环，并执行 ``/sbin/request-key``。
> +
> +  5) ``/sbin/request-key`` 取得与密钥 U 关联的授权。
> +
> +  6) ``/sbin/request-key`` 通过 ``exec`` 执行适当的程序，完成实际的实例化。
> +
> +  7) 该程序可能需要访问进程 A 上下文中的另一个密钥（例如 Kerberos TGT
> +     密钥）。它只需请求相应的密钥；密钥环搜索会发现会话密钥环的最底层包含
> +     授权密钥 V。
> +
> +     因此，该程序可以使用进程 A 的 UID、GID、所属组和安全信息搜索其
> +     密钥环，就像搜索由进程 A 自己发起一样，最终找到密钥 W。
> +
> +  8) 随后，该程序借助密钥 W 获取实例化密钥 U 所需的数据（例如用 TGT
> +     联系 Kerberos 服务器），再实例化密钥 U。
> +
> +  9) 密钥 U 实例化后，授权密钥 V 会被自动撤销，因而无法再次使用。
> +
> +  10) 随后程序以状态 0 退出，``request_key()`` 删除密钥 V，并将密钥 U
> +      返回给调用者。
> +
> +这一过程还可以进一步延伸。如果密钥 W（上述第 7 步）不存在，就会创建尚未
> +实例化的密钥 W，再创建另一个授权密钥 X（同第 3 步），并启动另一个
> +``/sbin/request-key`` 实例（同第 4 步）；不过，授权密钥 X 指定的上下文仍是
> +进程 A，与授权密钥 V 中的一样。
> +
> +这是因为不能简单地把进程 A 的密钥环挂接到 ``/sbin/request-key`` 的适当
> +位置：(a) ``execve`` 会丢弃其中两个密钥环；(b) 整个过程必须始终使用相同的
> +UID、GID 和组。
> +
> +
> +负实例化和拒绝
> +==============
> +
> +授权密钥的持有者可以对正在构造的密钥进行负实例化，而不提供密钥数据。这样
> +会留下一个短期占位项；在它存在期间，再次请求该密钥会失败：负实例化返回
> +ENOKEY，显式拒绝则返回指定的错误码。
> +
> +此机制用于防止为了一个永远无法获取的密钥而反复大量启动
> +``/sbin/request-key`` 进程。
> +
> +如果 ``/sbin/request-key`` 进程以非 0 状态退出，或因信号而终止，正在构造
> +的密钥会被自动负实例化一小段时间。
> +
> +
> +搜索算法
> +========
> +
> +对任一特定密钥环的搜索按以下方式进行：
> +
> +  1) 密钥管理代码搜索密钥时（``keyring_search_rcu``），首先对起始密钥环
> +     调用 ``key_permission(SEARCH)``；如果权限被拒绝，就不再继续搜索。
> +
> +  2) 接着检查该密钥环中所有非密钥环类型的密钥。若某个密钥满足匹配条件，
> +     则对其调用 ``key_permission(SEARCH)``，检查是否允许搜索到它。获准
> +     时返回该密钥；否则继续搜索，并在错误码优先级高于当前记录时更新错误码。
> +
> +  3) 接着考虑当前所搜索密钥环内所有密钥环类型的密钥。对每个密钥环调用
> +     ``key_permission(SEARCH)``；若获准，就递归进入该密钥环，执行步骤 (2)
> +     和 (3)。
> +
> +一旦找到有效且获准使用的密钥，搜索过程会立即停止。此前匹配尝试产生的所有
> +错误都会被丢弃，并返回该密钥。
> +
> +调用 ``request_key()`` 时，如果 ``CONFIG_KEYS_REQUEST_CACHE=y``，系统会先
> +检查每任务单密钥缓存中是否有匹配项。
> +
> +调用 ``search_process_keyrings()`` 时，会按以下顺序搜索，直至一次成功：
> +
> +  1) 如果存在，搜索进程的线程密钥环。
> +
> +  2) 如果存在，搜索进程的进程密钥环。
> +
> +  3) 搜索进程的会话密钥环。
> +
> +  4) 如果进程已取得某个 ``request_key()`` 授权密钥所授予的权限，则：
> +
> +      a) 如果存在，搜索调用进程的线程密钥环。
> +
> +      b) 如果存在，搜索调用进程的进程密钥环。
> +
> +      c) 搜索调用进程的会话密钥环。
> +
> +一旦某次搜索成功，所有待处理错误都会被丢弃，并返回找到的密钥。如果
> +``CONFIG_KEYS_REQUEST_CACHE=y``，该密钥会被放入每任务缓存，替换先前的密钥。
> +该缓存会在进程退出时或即将恢复执行用户空间代码之前清空。
> +
> +只有上述搜索全部失败，整个操作才会以最高优先级的错误失败。请注意，其中若干
> +错误可能来自 LSM。
> +
> +错误优先级为::
> +
> +	EKEYREVOKED > EKEYEXPIRED > ENOKEY
> +
> +只有直接搜索某个特定密钥环，并且基础密钥环未授予搜索权限时，才会返回
> +EACCES/EPERM。

