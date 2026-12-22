Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953463;
	b=DTaNh/nOOIdiHbxt+9eJRYD36TzDJT8msu1rz9uKbBC7T5IoDcHB5udcZNJtuvxMDXfd
	 19B4nNc4j2FlXWNKfrhclk7B4wrLzVRz9HArmMq3p6RpIFhY6spuARNPjXAv+RtsQ6UZM
	 +3HOtf9aCNJdNCU/NupNkGNtJZcNI2NqMI06XqIN8CiIdH7IO8c9eH71MBEaAQnTJKF/S
	 7UCd1XoW10a1pRg/gANQ10jH/j2Stld5Z/+IM7LWsKhMKp6YFdEYUah2+w8mMguRF5RUJ
	 y3NNn6JwDZb7a/nMN5M2PpTP6U4TRWHaER3CpvpPazDeZLqcmCF0zaECXIVfqaNzfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
	b=djD7vWC/c5fQ+mDAlCc6eaaPSaTxmd36Le1QbvHQSdcGRAWP9PuLLHCpp0JDBXgA8uPD
	 ZCX/vmC1VU5lPr4018PlcOqlZMjBM3euK4LqP1nlv5FtA9A9V6MLjcgScs5usr5Y/za4P
	 1QkFPl9bx+KaCQ+vMgoR7HysPLrSRaQ2LSap+LNhQhxHc0+QzsuvTD8Fy0Vt6sj65Adib
	 hQ8vcDQCEUYvqgCnIOfw5p59hjTxyO8ktRVNE86vqTCzLtgbLGz/CkSQKgeXD9EZyoqul
	 wwPBHICqiX+SfLLbHFtagZxXHIb+AkMdJLOMkaOZxn1LBWa3D7PSEhgqg0m02V3E/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTFSd6GB;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F73606A333
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 15:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F73606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTFSd6GB
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56081eabd66so12026541cf.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 07:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953462; x=1798558262; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
        b=WTFSd6GBh3aUGBtWfsxl+0NE0jgu1VqJ+5NhctQrf/MAlFJYXvbxxYgPuDw7ZawoFE
         z44oCGydDqOdxjSbzQSgHivypG/dykQpZ85VAqyUFJwBJGJwaUOobAuGs2l6pagprQtQ
         ujVxB9Z2jDjeIjblAdua11WpDtb0dOHH43JikIxzF6EMVkFKNjhFAdd79cwq2M1YqhUy
         MWu6u8pRRApBu790vH6XPYmIHrFhG58DUnlF6YaWOQ6JPP06dCbI/4vetojV1sKdckAb
         KFgVwYlwUaSxaEQHbkYzov5/VJDOwoyiby+NPzzKSY7w1jHMrbzWbLZhpy2dD/IadArG
         fFYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953462; x=1798558262;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Fa95siPp/FDfgxpR/PfEri95nJrarw5Aurz7T2DSuo=;
        b=eWDEcV/K3iOOs2wLFSiDEmjtFTr+q/saxooa64gEc/BXkdSxEOez0jrRZKWiZpf3+0
         yk4sxDbG0jTkxSYWrFjKIeOHWi5TWeLx0YL1OehIMw8xfv2elgQICsJSt1cMZWeBsSeN
         LZWCYFDDjXbXyoh6Xg2O3oX4NamKivNtEh4hzjpCd2Nbploqvqttr0+oNmMeByqn2W88
         GyFembMOOw9kZcwBVFkfxHbfZv07uocQKs39bc+oGzFm9ZirRQ0r3qtRpQDGpqS5ds3o
         uQa+K1SVa2RpMxgTgTvy9uE5AxuafnDSvwQyMNJCVuAA1TMN9OOFrGMUcMbVFoClPWrh
         Atmg==
X-Forwarded-Encrypted: i=1; AL+hErHXPcf6fUm4NpFUXMFsdw0iXYdKV7PiX1yJODsNHLPuG/ZrHR8LSWR2CuAnc4l/GgWDJ3MCcD688b4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3/CDxlPg24vXS9zjqXz7vbHJKJaUIHU9sjZmxDAc4aYBo/QXL
	cUmMN1GwuEcG78vW5JidRNVbuAFptHdndG6z7Hec0qXk5VoIDlIPRK5V
X-Gm-Gg: AZFdTZeJxCojeEEYsALQKeH8lRcUrvZY4H9UU3Yz9sYlz/vNPTtHHplAZBNB4inSAIg
	4wjywxB5YU6BG0lsQQJHbkvSuwFSPg6wjaeO8i2FXsSA0jOf+gPZbSildFr5fjsn98JtxJoCtao
	C3/a8wX+D1TQf0D5F877SmmMvePLmx5Mev2yTeUszDYezqKyNFptfumQgs8l7o/bjTe39yifx4Y
	UAbFMB9fszMLh5BVhveRMEy+Ybi17YBgEC+816zKun3WollGhCSistKP9FhshK8r9tbBpms3Ofa
	wLWRz7fWUqm9kuGKi83L+4+gNp+oRUASrpBGXaHdyZAEWsa+QM2D6R9Y3TOGcbtM5ZNCzNbZrLz
	XbKwb2qvTf1T21jcSt5UZ4ikLV/+ab3v0K2aVVVwtEXBaDevqvZGIqklxCXR9Cn+Lmtv32ToJgw
	+PymVcL3kVph0t3MWu9VwA7jzRSP6YqL42Jge4s/Bo1hanyluxnrMr/BAYUrNZryXLwPyN9wQyf
	3Rs4VllJ0EoCi1rTANNuOg0g7csnUG0+4tQSuxTkUXgsag1W0n41ezNZd+Hkanl/ubyuZT5xWJM
	pukv62pDQh6ZteWo2OQZfNQgNrcEFXsOGC3RPQ==
X-Received: by 2002:a05:622a:9010:b0:560:8730:d175 with SMTP id d75a77b69052e-5608f479182mr33215271cf.39.1797953462005;
        Tue, 22 Dec 2026 07:31:02 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::7:9241])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm8148491cf.16.2026.12.22.07.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:31:01 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 10:31:00 -0500
Message-Id: <DNRDB4ZDBND9.1PCQQYUW4MIOF@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?=
 <bjorn@kernel.org>, "Boris Pismenny" <borisp@nvidia.com>, "Cosmin Ratiu"
 <cratiu@nvidia.com>, "Daniel Zahka" <daniel.zahka@gmail.com>, "Donald
 Hunter" <donald.hunter@gmail.com>, "Dragos Tatulea" <dtatulea@nvidia.com>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Jamal Hadi Salim" <jhs@mojatatu.com>, "Jiri Pirko" <jiri@resnulli.us>,
 "Leon Romanovsky" <leon@kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, "Mark Bloch" <mbloch@nvidia.com>, "Paolo
 Abeni" <pabeni@redhat.com>, "Pedro Tammela" <pctammela@mojatatu.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, "Simon Horman" <horms@kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Wei Wang" <weiwan@google.com>, "Willem
 de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?=
 <ast@fiberby.net>, "Qingfang Deng" <qingfang.deng@linux.dev>,
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>, "Shuah
 Khan" <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Matthieu Baerts" <matttbe@kernel.org>, "David Ahern" <dsahern@kernel.org>,
 =?utf-8?q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>, "Hangbin Liu"
 <hangbin.liu@linux.dev>, "Alexandre Cassen" <acassen@corp.free.fr>
Subject: Re: [PATCH net-next v5 02/12] psp: add support for socket-less psp
 associations
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Freed" <toddfreed@meta.com>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-2-toddfreed@meta.com>
In-Reply-To: <20261217234735.3362754-2-toddfreed@meta.com>

On Thu Dec 17, 2026 at 6:47 PM EST, Todd Freed wrote:
[...]
> diff --git a/Documentation/netlink/specs/psp.yaml b/Documentation/netlink=
/specs/psp.yaml
> index f6af1a510d17..95af0ada4046 100644
> --- a/Documentation/netlink/specs/psp.yaml
> +++ b/Documentation/netlink/specs/psp.yaml
> @@ -103,6 +103,21 @@ attribute-sets:
>          name: sock-fd
>          doc: Sockets which should be bound to the association immediatel=
y.
>          type: u32
> +      -
> +        name: id
> +        doc: |
> +          ID of a Tx association which is not bound to a socket.
> +          Such associations can be attached to packets with the tc psp a=
ction.
> +        type: u32
> +        checks:
> +          min: 1
> +      -
> +        name: key-rotations
> +        doc: |
> +          Number of key rotations of the device (key-rotations in get-st=
ats)
> +          when an Rx SPI was allocated. The device decrypts the SPI unti=
l its
> +          key has been rotated twice more.

The device does not decrypt SPIs.

> +        type: uint
>    -
>      name: keys
>      attributes:
> @@ -354,6 +369,82 @@ operations:
>            attributes: []
>          pre: psp-device-get-locked
>          post: psp-device-unlock
> +    -
> +      name: rx-spi-alloc
> +      doc: |
> +        Allocate a new Rx key + SPI pair without binding it to a socket.
> +        The key is derived by the device and must be passed to the peer
> +        out of band, to be installed there with assoc-add. The kernel
> +        keeps no state for it: a tc rule takes the packets the device
> +        decrypted with the SPI with the flower psp_spi, psp_ver and
> +        psp_dev keys. The SPI is decrypted until the device key has been

Same comment as above.

> +        rotated twice more, after which the device can allocate it again=
:
> +        user space must remove rules matching it by then.
> +
[...]
> +
> +/**
> + * psp_assoc_unpublish() - remove an association from the ID registry
> + * @pas: association
> + *
> + * Drops the registry's reference, unless a concurrent caller already di=
d.
> + */
> +void psp_assoc_unpublish(struct psp_assoc *pas)
> +{
> +	if (xa_cmpxchg(&psp_assocs, pas->id, pas, NULL, 0) =3D=3D pas)
> +		psp_assoc_put(pas);
> +}
> +
> +static int psp_assoc_check_access(struct psp_assoc *pas, struct net *net=
)
> +{
> +	struct psp_dev *psd =3D pas->psd;

A bit strange to take pas as an argument just to lookup the psd on the
first line and then not use it for anything else.

> +	int err;
> +
> +	mutex_lock(&psd->lock);
> +	if (psp_dev_is_registered(psd))
> +		err =3D psp_dev_check_access(psd, net, true);
> +	else
> +		err =3D -ENODEV;
> +	mutex_unlock(&psd->lock);
> +
> +	return err;
> +}
> +
> +/**
> + * psp_assoc_get_by_id() - look up a published association
> + * @net: netns of the caller, must be the netns of the PSP device
> + * @id:  association ID
> + *
> + * Context: process context, may sleep: takes the PSP device's lock.
> + * Return: association with a reference taken, to release with
> + * psp_assoc_put(), or NULL.
> + */
> +struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id)
> +{
> +	struct psp_assoc *pas;
> +
> +	rcu_read_lock();
> +	pas =3D xa_load(&psp_assocs, id);
> +	if (pas && !refcount_inc_not_zero(&pas->refcnt))
> +		pas =3D NULL;
> +	rcu_read_unlock();
> +
> +	if (pas && psp_assoc_check_access(pas, net)) {
> +		psp_assoc_put(pas);
> +		pas =3D NULL;
> +	}
> +

I think you could reduce a lot of this locking complexity if you make
the assoc xarray a per psp_dev field, and then just work under the
psp_dev lock.

> +	return pas;
> +}
> +EXPORT_SYMBOL_GPL(psp_assoc_get_by_id);
> =20
[...]
> +int psp_assoc_device_get_locked_admin(const struct genl_split_ops *ops,
> +				      struct sk_buff *skb,
> +				      struct genl_info *info)
> +{

I find it very confusing that this has the same naming prefix as
psp_assoc_device_get_locked(), but the logic is completely different.

> +	struct nlattr *dev_id =3D info->attrs[PSP_A_ASSOC_DEV_ID];
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_DEV_ID))
> +		return -EINVAL;
> +
> +	info->user_ptr[0] =3D psp_device_get_and_lock(genl_info_net(info),
> +						    dev_id, true);
> +	return PTR_ERR_OR_ZERO(info->user_ptr[0]);
> +}
> +
>  static int
>  psp_nl_parse_key(struct genl_info *info, u32 attr, struct psp_key_parsed=
 *key,
>  		 unsigned int key_sz)
> @@ -900,6 +914,236 @@ int psp_nl_tx_assoc_doit(struct sk_buff *skb, struc=
t genl_info *info)
>  	return err;
>  }
> =20
> +int psp_nl_rx_spi_alloc_doit(struct sk_buff *skb, struct genl_info *info=
)
> +{
> +	struct psp_dev *psd =3D info->user_ptr[0];
> +	struct psp_key_parsed key;
> +	struct sk_buff *rsp;
> +	u32 version;
> +	int err;
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_VERSION))
> +		return -EINVAL;
> +
> +	version =3D nla_get_u32(info->attrs[PSP_A_ASSOC_VERSION]);
> +	if (!(psd->caps->versions & (1 << version))) {
> +		NL_SET_BAD_ATTR(info->extack, info->attrs[PSP_A_ASSOC_VERSION]);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	rsp =3D psp_nl_reply_new(info);
> +	if (!rsp)
> +		return -ENOMEM;
> +
> +	err =3D psd->ops->rx_spi_alloc(psd, version, &key, info->extack);
> +	if (err)
> +		goto err_free_rsp;
> +
> +	/* Nothing to keep: the SPI is only matched by value (flower) */
> +	if (nla_put_u32(rsp, PSP_A_ASSOC_DEV_ID, psd->id) ||
> +	    psp_nl_put_key(rsp, PSP_A_ASSOC_RX_KEY, version, &key) ||
> +	    nla_put_uint(rsp, PSP_A_ASSOC_KEY_ROTATIONS,
> +			 psd->stats.rotations)) {
> +		err =3D -EMSGSIZE;
> +		goto err_free_rsp;
> +	}
> +
> +	memzero_explicit(&key, sizeof(key));
> +
> +	return psp_nl_reply_send(rsp, info);
> +
> +err_free_rsp:
> +	memzero_explicit(&key, sizeof(key));
> +	nlmsg_free(rsp);
> +	return err;
> +}
> +
> +int psp_nl_assoc_add_doit(struct sk_buff *skb, struct genl_info *info)
> +{
> +	struct psp_dev *psd =3D info->user_ptr[0];
> +	struct psp_key_parsed key;
> +	struct psp_assoc *pas;
> +	struct sk_buff *rsp;
> +	unsigned int key_sz;
> +	u32 version;
> +	int err;
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_VERSION) ||
> +	    GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_TX_KEY))
> +		return -EINVAL;
> +
> +	version =3D nla_get_u32(info->attrs[PSP_A_ASSOC_VERSION]);
> +	if (!(psd->caps->versions & (1 << version))) {
> +		NL_SET_BAD_ATTR(info->extack, info->attrs[PSP_A_ASSOC_VERSION]);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	key_sz =3D psp_key_size(version);
> +	if (!key_sz)
> +		return -EINVAL;
> +
> +	err =3D psp_nl_parse_key(info, PSP_A_ASSOC_TX_KEY, &key, key_sz);
> +	if (err < 0)
> +		return err;
> +
> +	rsp =3D psp_nl_reply_new(info);
> +	if (!rsp) {
> +		err =3D -ENOMEM;
> +		goto err_clear_key;
> +	}
> +
> +	pas =3D psp_assoc_create(psd);
> +	if (!pas) {
> +		err =3D -ENOMEM;
> +		goto err_free_rsp;
> +	}
> +	pas->version =3D version;
> +
> +	err =3D psp_assoc_set_tx(psd, pas, &key, info->extack);
> +	if (err)
> +		goto err_put_pas;

These new handlers have a lot of copy paste from the existing assoc
ones. Not sure it is worth factoring out the parsing, but might be worth
a look.

> +	/* Off the lists of socket associations, which key rotation walks:
> +	 * the peer's key isn't affected by the rotation of the device key
> +	 */
> +	list_move_tail(&pas->assocs_list, &psd->sockless_assocs);

Probably makes more sense to move this up right after psp_assoc_create()
returns. Might also make sense to not have psp_assoc_create() put it on
a list just to move it off, but that will burn a refactor patch.

> +
> +	err =3D psp_assoc_publish(pas);
> +	if (err)
> +		goto err_put_pas;
> +
> +	if (nla_put_u32(rsp, PSP_A_ASSOC_ID, pas->id) ||
> +	    nla_put_u32(rsp, PSP_A_ASSOC_DEV_ID, psd->id)) {
> +		psp_assoc_unpublish(pas);
> +		err =3D -EMSGSIZE;
> +		goto err_put_pas;
> +	}
> +
> +	psp_assoc_put(pas);
> +	memzero_explicit(&key, sizeof(key));
> +
> +	return psp_nl_reply_send(rsp, info);
> +
> +err_put_pas:
> +	psp_assoc_put(pas);
> +err_free_rsp:
> +	nlmsg_free(rsp);
> +err_clear_key:
> +	memzero_explicit(&key, sizeof(key));
> +	return err;
> +}
> +
