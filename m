Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737782;
	b=Cpnwe9x6XMaojHBEddnh7gpUVNWWoh2EYolpAHmhGbnMbmpsJAnCvEjmCdeOpD2QOiqW
	 0lJjdDPK46ZavKuGx1X8REgxTsZPYv46Xsb2v9DrWQIvf75KtChPblHbc4rXYL4SHXpkc
	 7u/c0zbo0HGQwW1u0OyHxwNVKXMS1pnfcbrxUqU/mnzzts08vsiCMH2KGV7VccuNC5p1H
	 DgT/F2sLsZubNlm7tiJayYHNTetz9l1e5fiSjSeHUh3reSxXYWQqfiqU8j5LVz/8Sknnl
	 r+gbP4k1i8KYrv+/qzQ7XCaMFBvImMXG0G9zSmkBN6nOUEI+QnVwqHJHfLvFR+ASSGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pOQrjbGQ/WWuM7LJwM9DCAoSMOiD4E1b48VBN4hg48=;
	b=qlacc/Nk7TNwOWNni2XbEul9WYdRn81UTXQSE87ZgHNLwDF2qBDyXx2GZGhkeDJlRKiC
	 DkweA8JrLo1uTPvXcH49rBY1Sdm9r/JZM7cdVIzyGViW1l+mBKV9D33ZKWkX3ZNLYCADy
	 M7beQDTwJl4P5OqJxytZaG0AZwMOmX8/5O8idF+DB7/ccaiiSSGMkKZUJNoU8J2dhU07B
	 skYYvJC3m6XHEVmm9G5Y1DpGB6tfssSw0W7shB+rnBG6xDuE3nPlkkefHH5Z6iqzKgNQy
	 Zw4pNMJnjBc3BT2eHOTVjH23ICbhD5ACmvPnSGkn46c2vOTeXojDmUwUt2WnSka1n+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhjTW1nn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF5260A260E
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF5260A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhjTW1nn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so35885825e9.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737780; x=1797342580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pOQrjbGQ/WWuM7LJwM9DCAoSMOiD4E1b48VBN4hg48=;
        b=lhjTW1nn8RKJ4+65GtrWGvsfd12EAh6BxxI0KDbjqqH659+R0oH2KJh4rR44l6gbgK
         bI2asrS9LfIDEouBRJ2vt2KFZUI0pa2+4RRa34/gHIdDq0lo5iOjkuSWmudTgkCPYNrZ
         nf5HBEX+YOX6BRVh6v2/Y8iERC8dhLV0hni4gJKUnjUc7aNvdlVsFMcnRK7wVM0oc7cm
         nwxUfFfphqySbvoAL1cUoEiBfrFX3kxRE33YGWRrt7yfS94nln4s0ga5kpv0l2W0R+Uq
         zM7Z04Uw9pWybjttWGEeoj5QvXkF8ags3tWP1/5HNOq4rTdbP4Dnnjp/vtfy9JqQD1N5
         0Fog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737780; x=1797342580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pOQrjbGQ/WWuM7LJwM9DCAoSMOiD4E1b48VBN4hg48=;
        b=nP1fAtQAzs+N61iEi4k43urGmRvJWi6r7PFuzu3zOjFi63RwIAZWouNR31+OEgdtiU
         9vh0zqkyl7jAKMG1uRti/1/6glxbZPJASMhmZTtYNAzQw1JEJ8moYDyW3ifX3iRoW3Ue
         KjDMoEG3XN6qq3lIWFvIltzaqMc6TVhMafIBJuG5EdL3NpjDDOOEZcGxFoHN7otdgljr
         a5XBGURTk5FBkp4Ln9I/XrRqpC5U1tsQXUzwDfD3K9iwv/kOYJ6ZmqJOq74N+2BzOQp6
         LRCKVlKP4tj3awMeQHHW0hRn1Yx+nDIYcoKvhSOCWcPFJwkQI6wtWAm9oUfCY3FfvrOB
         7m7A==
X-Forwarded-Encrypted: i=1; AL+hErGyorDaEAioqf89QarIQsPUKGPLvXnEeZaKe5KasAInYKA/OColbpBIE6EH8W4fVDxpKvhZ68GAlAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BdH7Ib4Y6OPIhKVqJoo8wBvuWk7UxhsCVUxqDHAlQfDBNFB+2
	30lMn1e0SO7TcRfMQsmrVsM+veLR8kNdduYombkK+/tcnywexhK3YR9S
X-Gm-Gg: AZFdTZfIVRtkk5wnV1+2rX3FWjko34wjeMbjH5XyL6VaXx7K8xCMkInxaRdyzDX5qea
	LKTLaDXkHUw+itr+qwkw6qVLynYsXM8xUxB6RG9uXNTv/3m1lxj/3LPqm2tCz4Ki3my65gjNU2x
	ajUJHdpWa5mgRFqty8mD7YPDOGtvoagdr1qdsTHK1BqMCCtcoMVtzZDsik+VU9XedLCvG/WcYO3
	2vFd52sR+FujIxr1g1u7kE/PwUGfFbv4l/mWHwIorq2UhcwvvVKQ6ReBmfjHa1gjfJeaa45awwi
	SnAQBZPXs6YNCcCPXLkWDr8HxrOGaLibriB63ON8vWPoXwOKchIzVIhU9gS2xv/AnZQbhbY9SH0
	/Oa6pOdEeWi5Kj9k6nnCZhFiDwOc9cb4uN1ARK1IOTV++/gwumN3xAOLJzNpCzy6CSje8JjrrW0
	ct506I+qDl4xRoQfb/6Lgp60wrX/j7PVZUZU7bzwobCmnJ8E429AxMz6hoSkNhdyeojUyC+r0Pn
	QIXZkiBZoHgQEnV/Ks8SdJnxNnFx8VgKKTjVYf20fu+bZ152ZF+HLfEM498Q/rndoR/2Kf3MyxA
	0ad8WGKI3hpuX2dEJnl66y+uPLbZGKWO/TAO7hIJ4EE57tJY+HiI63ifBPv964HOZAdxnKkHzvA
	cIDrbGaT9gy4XKmX/gg==
X-Received: by 2002:a05:600c:8487:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bbeb8df15bmr303649615e9.23.1796737779565;
        Tue, 08 Dec 2026 05:49:39 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:39 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Cc: Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH net-next v24 04/15] net: pcs: implement Firmware node support for PCS driver
Date: Tue,  8 Dec 2026 14:48:58 +0100
Message-ID: <20261208134922.236684-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

Implement the foundation of firmware node support for PCS drivers.

To support this, implement a simple provider API where a PCS driver can
expose multiple PCS with a fwnode_xlate callback.

The PCS driver calls fwnode_pcs_add_provider() and passes the firmware node
pointer, an xlate function and context data. The xlate function returns the
appropriate PCS for the firmware reference and its #pcs-cells arguments. It
must return the same preallocated PCS for a given reference and arguments,
and the PCS must remain valid until the provider is removed.

This registers the provider in a global list so that consumers can access
its PCS. The first successful lookup associates the PCS with its provider.

The consumer uses fwnode_pcs_get() to get the actual PCS by passing the
consumer's firmware node pointer and the index in the "pcs-handle"
property. The lookup returns -ENODEV if no provider supplies a PCS for that
reference.

For a simple implementation where #pcs-cells is 0 and the PCS driver
exposes a single PCS, the xlate function fwnode_pcs_simple_xlate() is
provided.

For an advanced implementation, a custom xlate function is required.

On removal, the PCS driver calls fwnode_pcs_del_provider() to remove an
unmanaged provider from the provider list and clear its association with
its PCS.

A devm variant, devm_fwnode_pcs_add_provider(), is provided to automate the
release procedure.

Generic functions fwnode_phylink_pcs_count() and fwnode_phylink_pcs_parse()
are provided for MAC drivers that declare PCS in DT or ACPI.

Function fwnode_phylink_pcs_count() parses the "pcs-handle" property and
returns the number of PCS references in the passed firmware node,
regardless of whether the corresponding PCS are available.

Function fwnode_phylink_pcs_parse() parses up to num_pcs entries in the
"pcs-handle" property, fills the passed available_pcs array with the PCS it
finds and returns the number stored. It skips lookups that return -ENODEV,
stops at -ENOENT and propagates other lookup errors. It returns -ENODEV if
the "pcs-handle" property is absent.

Co-developed-by: Daniel Golle <daniel@makrotopia.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/Kconfig          |   6 +
 drivers/net/pcs/Makefile         |   1 +
 drivers/net/pcs/pcs.c            | 279 +++++++++++++++++++++++++++++++
 include/linux/pcs/pcs-provider.h |  76 +++++++++
 include/linux/pcs/pcs.h          |  74 ++++++++
 include/linux/phylink.h          |   3 +
 6 files changed, 439 insertions(+)
 create mode 100644 drivers/net/pcs/pcs.c
 create mode 100644 include/linux/pcs/pcs-provider.h
 create mode 100644 include/linux/pcs/pcs.h

diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..3d4d81c8e098 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -5,6 +5,12 @@
 
 menu "PCS device drivers"
 
+config FWNODE_PCS
+	bool "PCS Firmware Node"
+	depends on ACPI || OF || COMPILE_TEST
+	help
+	  Firmware node PCS accessors
+
 config PCS_XPCS
 	tristate "Synopsys DesignWare Ethernet XPCS"
 	select PHYLINK
diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
index f9f6cf2578d7..53ba1d560f69 100644
--- a/drivers/net/pcs/Makefile
+++ b/drivers/net/pcs/Makefile
@@ -3,6 +3,7 @@
 
 pcs_xpcs-$(CONFIG_PCS_XPCS)	:= pcs-xpcs.o pcs-xpcs-nxp.o pcs-xpcs-wx.o
 
+obj-$(CONFIG_FWNODE_PCS)	+= pcs.o
 obj-$(CONFIG_PCS_XPCS)		+= pcs_xpcs.o
 obj-$(CONFIG_PCS_XPCS_PLATFORM) += pcs-xpcs-plat.o
 obj-$(CONFIG_PCS_XPCS_ROCKCHIP) += pcs-xpcs-rk.o
diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
new file mode 100644
index 000000000000..a0b3681db54b
--- /dev/null
+++ b/drivers/net/pcs/pcs.c
@@ -0,0 +1,279 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/mutex.h>
+#include <linux/property.h>
+#include <linux/phylink.h>
+#include <linux/pcs/pcs.h>
+#include <linux/pcs/pcs-provider.h>
+
+MODULE_DESCRIPTION("PCS library");
+MODULE_AUTHOR("Christian Marangi <ansuelsmth@gmail.com>");
+MODULE_LICENSE("GPL");
+
+struct fwnode_pcs_provider {
+	struct list_head link;
+	struct list_head pcss;
+
+	struct fwnode_handle *fwnode;
+	struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+					    void *data);
+
+	void *data;
+};
+
+static LIST_HEAD(fwnode_pcs_providers);
+static DEFINE_MUTEX(fwnode_pcs_mutex);
+
+struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspec,
+					    void *data)
+{
+	return data;
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_simple_xlate);
+
+struct fwnode_pcs_provider *
+fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
+			struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+							    void *data),
+			void *data)
+{
+	struct fwnode_pcs_provider *pp;
+
+	if (!fwnode)
+		return ERR_PTR(-EINVAL);
+
+	pp = kzalloc_obj(*pp);
+	if (!pp)
+		return ERR_PTR(-ENOMEM);
+
+	pp->fwnode = fwnode_handle_get(fwnode);
+	pp->data = data;
+	pp->fwnode_xlate = fwnode_xlate;
+	INIT_LIST_HEAD(&pp->pcss);
+
+	mutex_lock(&fwnode_pcs_mutex);
+
+	list_add(&pp->link, &fwnode_pcs_providers);
+	fwnode_dev_initialized(fwnode, true);
+
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	pr_debug("Added pcs provider from %pfwf\n", fwnode);
+
+	return pp;
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_add_provider);
+
+static void fwnode_pcs_free_provider(struct fwnode_pcs_provider *pp)
+{
+	struct phylink_pcs *pcs, *tmp;
+
+	mutex_lock(&fwnode_pcs_mutex);
+	list_for_each_entry_safe(pcs, tmp, &pp->pcss, provider_list) {
+		list_del(&pcs->provider_list);
+		pcs->provider = NULL;
+	}
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	fwnode_handle_put(pp->fwnode);
+	kfree(pp);
+}
+
+void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp)
+{
+	if (IS_ERR_OR_NULL(pp))
+		return;
+
+	mutex_lock(&fwnode_pcs_mutex);
+
+	list_del(&pp->link);
+	fwnode_dev_initialized(pp->fwnode, false);
+
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	fwnode_pcs_free_provider(pp);
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_del_provider);
+
+static void devm_fwnode_pcs_del(struct device *dev, void *res)
+{
+	struct fwnode_pcs_provider *pp = *(struct fwnode_pcs_provider **)res;
+
+	fwnode_pcs_del_provider(pp);
+}
+
+struct fwnode_pcs_provider *
+devm_fwnode_pcs_add_provider(struct device *dev, struct fwnode_handle *fwnode,
+			     struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+								 void *data),
+			     void *data)
+{
+	struct fwnode_pcs_provider **ptr, *pp;
+
+	ptr = devres_alloc(devm_fwnode_pcs_del, sizeof(*ptr), GFP_KERNEL);
+	if (!ptr)
+		return ERR_PTR(-ENOMEM);
+
+	pp = fwnode_pcs_add_provider(fwnode, fwnode_xlate, data);
+
+	if (!IS_ERR(pp)) {
+		*ptr = pp;
+		devres_add(dev, ptr);
+	} else {
+		devres_free(ptr);
+	}
+
+	return pp;
+}
+EXPORT_SYMBOL_GPL(devm_fwnode_pcs_add_provider);
+
+static int fwnode_parse_pcsspec(const struct fwnode_handle *fwnode,
+				unsigned int index, const char *name,
+				struct fwnode_reference_args *out_args)
+{
+	if (!fwnode)
+		return -EINVAL;
+
+	if (name) {
+		int ret;
+
+		ret = fwnode_property_match_string(fwnode, "pcs-handle-names",
+						   name);
+		if (ret < 0)
+			return ret;
+
+		index = ret;
+	}
+
+	return fwnode_property_get_reference_args(fwnode, "pcs-handle",
+						  "#pcs-cells", 0, index,
+						  out_args);
+}
+
+static struct phylink_pcs *
+__fwnode_pcs_get_from_pcsspec_provider(struct fwnode_reference_args *pcsspec,
+				       struct fwnode_pcs_provider *provider)
+{
+	struct phylink_pcs *pcs;
+
+	lockdep_assert_held(&fwnode_pcs_mutex);
+
+	if (provider->fwnode != pcsspec->fwnode)
+		return ERR_PTR(-EINVAL);
+
+	pcs = provider->fwnode_xlate(pcsspec, provider->data);
+	if (IS_ERR_OR_NULL(pcs))
+		return pcs;
+
+	/* Track provider ownership on first lookup */
+	if (pcs->provider != provider) {
+		if (pcs->provider)
+			return ERR_PTR(-EBUSY);
+
+		pcs->provider = provider;
+		list_add_tail(&pcs->provider_list, &provider->pcss);
+	}
+
+	return pcs;
+}
+
+static struct phylink_pcs *
+fwnode_pcs_get_from_pcsspec(struct fwnode_reference_args *pcsspec)
+{
+	struct fwnode_pcs_provider *provider;
+	struct phylink_pcs *pcs = NULL;
+
+	if (!pcsspec)
+		return ERR_PTR(-EINVAL);
+
+	mutex_lock(&fwnode_pcs_mutex);
+	list_for_each_entry(provider, &fwnode_pcs_providers, link) {
+		pcs = __fwnode_pcs_get_from_pcsspec_provider(pcsspec, provider);
+		if (!IS_ERR(pcs))
+			break;
+	}
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	return !IS_ERR_OR_NULL(pcs) ? pcs : ERR_PTR(-ENODEV);
+}
+
+static struct phylink_pcs *__fwnode_pcs_get(const struct fwnode_handle *fwnode,
+					    unsigned int index, const char *con_id)
+{
+	struct fwnode_reference_args pcsspec;
+	struct phylink_pcs *pcs;
+	int ret;
+
+	ret = fwnode_parse_pcsspec(fwnode, index, con_id, &pcsspec);
+	if (ret)
+		return ERR_PTR(ret);
+
+	pcs = fwnode_pcs_get_from_pcsspec(&pcsspec);
+	fwnode_handle_put(pcsspec.fwnode);
+
+	return pcs;
+}
+
+struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode, unsigned int index)
+{
+	return __fwnode_pcs_get(fwnode, index, NULL);
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_get);
+
+unsigned int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
+{
+	struct fwnode_reference_args out_args;
+	unsigned int index = 0;
+	int ret;
+
+	while (true) {
+		ret = fwnode_property_get_reference_args(fwnode, "pcs-handle",
+							 "#pcs-cells", 0, index,
+							 &out_args);
+		/* We expect to reach an -ENOENT error while counting */
+		if (ret)
+			break;
+
+		fwnode_handle_put(out_args.fwnode);
+		index++;
+	}
+
+	return index;
+}
+EXPORT_SYMBOL_GPL(fwnode_phylink_pcs_count);
+
+int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+			     struct phylink_pcs **available_pcs,
+			     unsigned int num_pcs)
+{
+	unsigned int i, found = 0;
+
+	if (!available_pcs)
+		return -EINVAL;
+
+	if (!fwnode_property_present(fwnode, "pcs-handle"))
+		return -ENODEV;
+
+	for (i = 0; i < num_pcs; i++) {
+		struct phylink_pcs *pcs;
+
+		pcs = fwnode_pcs_get(fwnode, i);
+		if (IS_ERR(pcs)) {
+			/* Exit early if no PCS remain */
+			if (PTR_ERR(pcs) == -ENOENT)
+				break;
+
+			/* Skip references that did not resolve to a PCS */
+			if (PTR_ERR(pcs) == -ENODEV)
+				continue;
+
+			return PTR_ERR(pcs);
+		}
+
+		available_pcs[found] = pcs;
+		found++;
+	}
+
+	return found;
+}
+EXPORT_SYMBOL_GPL(fwnode_phylink_pcs_parse);
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
new file mode 100644
index 000000000000..0cd587209260
--- /dev/null
+++ b/include/linux/pcs/pcs-provider.h
@@ -0,0 +1,76 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef __LINUX_PCS_PROVIDER_H
+#define __LINUX_PCS_PROVIDER_H
+
+#include <linux/device.h>
+#include <linux/fwnode.h>
+#include <linux/phylink.h>
+
+struct fwnode_pcs_provider;
+
+/**
+ * fwnode_pcs_simple_xlate - Simple xlate function to retrieve PCS
+ * @pcsspec: reference arguments
+ * @data: Context data (assumed assigned to the single PCS)
+ *
+ * Returns: the PCS pointed by data.
+ */
+struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspec,
+					    void *data);
+
+/**
+ * fwnode_pcs_add_provider - Registers a new PCS provider
+ * @fwnode: Firmware node
+ * @fwnode_xlate: xlate function to retrieve the PCS
+ * @data: Context data
+ *
+ * Register and add a new PCS provider to the global providers list
+ * for the firmware node. The relevant PCS from the PCS provider
+ * is retrieved from the passed fwnode_xlate function.
+ *
+ * The xlate function MUST return a pointer to an existing, already-allocated
+ * struct phylink_pcs and MUST NOT dynamically allocate a new PCS.
+ * The same PCS object must be returned for a given firmware reference and args,
+ * as PCS pointer identity is used to associate PCS objects with their provider.
+ * A PCS object belongs to one provider and must remain valid until that
+ * provider is removed.
+ *
+ * Returns: A pointer to the registered PCS provider on success, or
+ * an ERR_PTR() encoded error code on failure.
+ */
+struct fwnode_pcs_provider *
+fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
+			struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+							    void *data),
+			void *data);
+
+/**
+ * fwnode_pcs_del_provider - Removes a PCS provider
+ * @pp: PCS provider returned by fwnode_pcs_add_provider()
+ */
+void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
+
+/**
+ * devm_fwnode_pcs_add_provider - Registers a new PCS provider
+ * @dev: Device of the PCS provider
+ * @fwnode: Firmware node
+ * @fwnode_xlate: xlate function to retrieve the PCS
+ * @data: Context data
+ *
+ * Register and add a new PCS provider to the global providers list
+ * for the firmware node. The relevant PCS from the PCS provider
+ * is retrieved from the passed fwnode_xlate function. While at that, it
+ * also associates the device with the PCS provider using devres.
+ * On driver detach, release function is invoked on the devres data,
+ * then, devres data is freed.
+ *
+ * Returns: A pointer to the registered PCS provider on success, or
+ * an ERR_PTR() encoded error code on failure.
+ */
+struct fwnode_pcs_provider *
+devm_fwnode_pcs_add_provider(struct device *dev, struct fwnode_handle *fwnode,
+			     struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+								 void *data),
+			     void *data);
+
+#endif /* __LINUX_PCS_PROVIDER_H */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
new file mode 100644
index 000000000000..b3bb158002d5
--- /dev/null
+++ b/include/linux/pcs/pcs.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef __LINUX_PCS_H
+#define __LINUX_PCS_H
+
+#include <linux/phylink.h>
+
+#if IS_ENABLED(CONFIG_FWNODE_PCS)
+/**
+ * fwnode_pcs_get - Retrieves a PCS from a firmware node
+ * @fwnode: firmware node
+ * @index: index fwnode PCS handle in firmware node
+ *
+ * Get a PCS from the firmware node at index.
+ *
+ * Returns: A pointer to the PCS on success, or ERR_PTR(-ENODEV) if
+ * no registered provider supplies a PCS for the reference. Provider
+ * translation errors are reported to the caller as -ENODEV. Errors
+ * parsing the firmware reference are returned unchanged.
+ */
+struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
+				   unsigned int index);
+
+/**
+ * fwnode_phylink_pcs_count - Count PCS entries described in firmware node
+ * @fwnode: firmware node
+ *
+ * Helper function to count the number of PCS entries referenced by the
+ * "pcs-handle" property in a firmware node.
+ *
+ * Note that this function counts all PCS references in the firmware node,
+ * regardless of whether the corresponding PCS devices are already probed.
+ *
+ * Returns: number of PCS entries described in the firmware node.
+ */
+unsigned int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode);
+
+/**
+ * fwnode_phylink_pcs_parse - Parse available PCS from firmware node
+ * @fwnode: firmware node
+ * @available_pcs: pointer to preallocated array of PCS
+ * @num_pcs: maximum number of PCS entries to scan
+ *
+ * Helper function that parses PCS references from the "pcs-handle"
+ * property of a firmware node and fills @available_pcs with PCS that are
+ * currently available up to @num_pcs.
+ *
+ * References for which fwnode_pcs_get() returns -ENODEV are skipped.
+ *
+ * Returns: number of PCS stored in @available_pcs, or negative error code.
+ */
+int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+			     struct phylink_pcs **available_pcs,
+			     unsigned int num_pcs);
+#else
+static inline struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
+						 unsigned int index)
+{
+	return ERR_PTR(-ENOENT);
+}
+
+static inline unsigned int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
+{
+	return 0;
+}
+
+static inline int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+					   struct phylink_pcs **available_pcs,
+					   unsigned int num_pcs)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* __LINUX_PCS_H */
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a56289ecee58..9ce66b034437 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -10,6 +10,7 @@
 struct device_node;
 struct ethtool_cmd;
 struct fwnode_handle;
+struct fwnode_pcs_provider;
 struct net_device;
 struct phylink;
 struct phylink_pcs;
@@ -513,6 +514,8 @@ struct phylink_pcs {
 
 	/* private: */
 	struct list_head list;
+	struct fwnode_pcs_provider *provider;
+	struct list_head provider_list;
 };
 
 /**
-- 
2.55.0

