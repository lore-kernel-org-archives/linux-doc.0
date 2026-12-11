Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018148;
	b=nqRfCXPgxfwITzIB+DwPBwxT2UUaeKobiF96XtobFMi7Vb/Mos6XZufGmx6J2FPNQhfq
	 NED8efqV8OLw/Tv/4+FRE3ZUuPaSZcHm/m4YG0ETUBv+zNa8QuvAX5FqOYz1z/fcT3n/P
	 XyncEH+owUpIzC6Sa15SQP7vVtxiMBYofErWWALwd/Uh87GkpwoBB+vqTq+oeugeoSfgJ
	 MDEe9wcuP81lHlxDWyzEwJFtjM/W6MvgpHX29P0ZFJbh1H8xg1ts0tQHLQVxONxsbLEZB
	 t4L6m5EXy5mf1YhkkzySqoHbGZ57Db/jDLQES2h2QIcVRFwNUMQPNEa2jtfZDtRBRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
	b=hT7/+CqQgXv0gYmD3Lp9XPzt9mtZLc+EysKjznIWdI0sECxRNwfivkxu/vfLuE46z4Zl
	 DDfstYC+HO+Rcwz7M54xCH/cNlT9XBNRLMSlP/EQPUmLyFEIPmKAxY1AyAMWjy07VjTUE
	 93879wSYhX8DZJlxA0/te+vIns1V1ix7PR0J0ZRHD36aiyy7ALJ2AHwYINquFv7d7Kbb1
	 hdSdotXwqCs29vY/4ZqQ/PVB+f+Z1ASRHqb+KCjVixMWbvJtdu5s8zR0Z7LWnZ2PD4X7B
	 FVyqY773nIzJ/JtizF4pHlW2J1ZCVFCb1H+Kj9P1WaEKgW2pphNz2HrlgVEBjugqnqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xR1SOV/u";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E46606A325
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR1SOV/u
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so536886f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018146; x=1797622946; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
        b=xR1SOV/u1lUeqw0ycYO8apzcJkT1jDUUAPfghxT3j+vXo3rYg2zT+DEQooPICccfBM
         9M8BlwcTt2nxD9wX7fZLYr06/yq2WnlS5d6UZyUWVig4slsyG2Olkd+oMBCDIaerhNur
         uZs5NM3SdUv3aCpRpbxU14Zw7EUYvVbta3BM+hZn5xYHH6ew3iB+6bEdH/+42Xj0rNc0
         5tyidqS3wlHgrykdOvqhq1HDzzvxPeKbwvKeS9kF/ZGjIj/+9YTu+h9Jqe9Ey4Y8Q6Mc
         A9TjVAq6bRC7H7V/yyuoh5/5Njl78fAApLiRfWsP0lcvIf1LxiDDjRAwsWU/1dmxCZfL
         pwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018146; x=1797622946;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
        b=QnWoOQuv3EwTHTpEaMlBDJmUguC6fweNhcGCkReQ/WrrRiT3B4/PvimwzdhQXwrRNV
         Zl0P/8/u69Ezw+gqF6hsTAfB28R+XsPByzcHR9bGDbXI1JRjJL1r9O9ZwWBDSmhS3+/c
         TZ/qsdPGU4orQETX1l6KOPUWTlVThUlwWtHymvVW2reL+mjT9Xk9fY9S2Ou0N5YqSXKX
         2Gq9s6asdnvrycqIAd8A5f55JizjQUqWeB0Zu1hnc6hMROmaTSxQin8E+8CZjbL/CYrt
         CdVDZEpONpN1gcUsdlHcXFAuXEhrKPJ2w3TzThMO2nc+XjKDFYdV7KaXv8yxfS9C1eXi
         uIpw==
X-Forwarded-Encrypted: i=1; AL+hErHYmiuOPTAV7VFRuUTy6tpQNlOWoRoH7RXw3jQ47B7uEH/WzHg16X8xS2pCrWW2j2KKnpk4LyOCecQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8spv78rfdxw+dQp3g+OLeq5zM50CpusvPhFQb63JdK75fah2g
	aV+4PecH80cvzrYX/6AKzgJsx6nwqXKP24+AluZV/dsdp8t4TuTOGVn9
X-Gm-Gg: AZFdTZdstD0i8MChbAapiwbO9Gu8+hL+HB4XEaY1TBuMGCzWDPCTHyWAGo8YLyvD5UK
	GylddtpslQnPeNex9+42qzHZvD30HnsOSB70R+eM5JNJJFNr/RvkoANJBGZndiqJ6SkJhflL4Et
	KFrJuXTZoSHmueFRCDvPUzpNTnBv4NjQHk0knjqwssI8hPtUaObsrTxyFTfwHZ/zKVFaoOMtv6f
	19kkpquyP3HNu0MKyDHnREbrv05FOCVljaNbsS75RpyRAP2+CSJRF4GWuJRupKLGjIIAHR9Dzrn
	gleSCHFBQjoRSAgInuINvA6SwO80guwbmGy13NayQ2BNDR8cSsAdaoMwb+c602lUOFdMS5t4+E9
	1sBFgPKbrzZ6q/YF47lfeqtfOyvn+/WvUglq4+/W92XQ2mHKhWlOKJmmYYESNYKeUfz9pLJXxs+
	MfB6KQN2ylOF1W1ol7me1BVh6YUkuagrL4srR07BCoay9HE5s2pi41Qe+z+fkOIYGnn9E95wiRv
	S2FxrQBDamohO6vy8Rc7/5Zt8C5rXSdnfR/TaJ2YN5Vktb0GWg9oFMOmEgjEcjSZqMLst7qsFWA
	J8eZhN5vDTEoDqU+wnV7JKSHAZBrYKEHIsq5VNTILwTuP+SGQ4aROKJT1n/XjXp7335aC/WUSAZ
	yLtkU3HsJCF1htza5nL99PcD3fd79tXndq82SlAQz9MetPyJE+vDUGhiQPPYFAv9Y83X6VkGA9c
	QRxzYrJFpat+zTRmC/hH/c7f9zR7FVJPWKCQAReQ2i8LeV2EPgTXbtPWSI0ZHhj16FRmA=
X-Received: by 2002:a5d:4087:0:b0:4a9:dcdb:2e23 with SMTP id ffacd0b85a97d-4e33e4ab1e2mr5573365f8f.56.1797018145637;
        Fri, 11 Dec 2026 11:42:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:25 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:08 +0100
Subject: [RFC PATCH 2/3] virtiofs: expose an inode budget for the mounted
 connection
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-inode-budget-send-v1-2-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
X-Mailer: b4 0.16.0

Use inode_budget= on the first mount, or the module parameter when the
option is omitted. The device's inodes attribute reports live guest
inode objects. Its inode_budget attribute can change the watermark on
an existing connection. All three budget inputs use an unsigned 32-bit
value. Mounts that reuse a connection share the setting. Check explicit
values at repeated mount and reconfiguration time.

Hold a per-device mutex while a sysfs callback borrows the connection.
Publish it after successful setup and withdraw it when its last mount
is removed, before destroying the connection. Callbacks can thus finish
while device removal or probe unwind holds virtio_fs_mutex.

The budget is disabled by default.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 fs/fuse/fuse_i.h    |   2 ++
 fs/fuse/virtio_fs.c | 100 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 101 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 74a028864e5d..fbcf54605472 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -425,6 +425,8 @@ struct fuse_fs_context {
 	enum fuse_vdax_mode vdax_mode;
 	unsigned int max_read;
 	unsigned int blksize;
+	u32 inode_budget;
+	bool inode_budget_present:1;
 	const char *subtype;
 
 	/* Virtiofs DAX device, may be NULL */
diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d247a02cdca9..a7cd6afe86a6 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -72,6 +72,10 @@ struct virtio_fs {
 	unsigned int num_request_queues; /* number of request queues */
 	struct dax_device *dax_dev;
 
+	/* Borrowed until the last mount releases the connection. */
+	struct mutex conn_mutex;
+	struct fuse_conn *mounted_fc;
+
 	unsigned int *mq_map; /* index = cpu id, value = request vq id */
 
 	/* DAX memory window where file contents are mapped */
@@ -111,11 +115,13 @@ static const struct constant_table dax_param_enums[] = {
 enum {
 	OPT_DAX,
 	OPT_DAX_ENUM,
+	OPT_INODE_BUDGET,
 };
 
 static const struct fs_parameter_spec virtio_fs_parameters[] = {
 	fsparam_flag("dax", OPT_DAX),
 	fsparam_enum("dax", OPT_DAX_ENUM, dax_param_enums),
+	fsparam_u32("inode_budget", OPT_INODE_BUDGET),
 	{}
 };
 
@@ -137,6 +143,10 @@ static int virtio_fs_parse_param(struct fs_context *fsc,
 	case OPT_DAX_ENUM:
 		ctx->vdax_mode = result.uint_32;
 		break;
+	case OPT_INODE_BUDGET:
+		ctx->inode_budget = result.uint_32;
+		ctx->inode_budget_present = true;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -173,6 +183,57 @@ static inline void dec_in_flight_req(struct virtio_fs_vq *fsvq)
 		complete(&fsvq->in_flight_zero);
 }
 
+static unsigned int inode_budget;
+module_param(inode_budget, uint, 0644);
+MODULE_PARM_DESC(inode_budget,
+		 "Default inode budget for mounts without inode_budget= (0: none)");
+
+/*
+ * Borrow mounted_fc under conn_mutex for the whole callback. Device
+ * removal drains sysfs while holding virtio_fs_mutex, so sysfs callbacks
+ * must remain independent of it.
+ */
+static ssize_t inodes_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	return sysfs_emit(buf, "%ld\n", fc ? atomic_long_read(&fc->num_inodes) : 0L);
+}
+
+static ssize_t inode_budget_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	return sysfs_emit(buf, "%u\n", fc ? READ_ONCE(fc->inode_budget) : 0);
+}
+
+static ssize_t inode_budget_store(struct kobject *kobj, struct kobj_attribute *attr,
+				  const char *buf, size_t count)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+	u32 budget;
+	int err = kstrtou32(buf, 0, &budget);
+
+	if (err)
+		return err;
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	if (!fc)
+		return -ENODEV;
+	fuse_set_inode_budget(fc, budget);
+	return count;
+}
+
+static struct kobj_attribute virtio_fs_inodes_attr = __ATTR_RO(inodes);
+static struct kobj_attribute virtio_fs_inode_budget_attr = __ATTR_RW(inode_budget);
+
 static ssize_t tag_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -185,6 +246,8 @@ static struct kobj_attribute virtio_fs_tag_attr = __ATTR_RO(tag);
 
 static struct attribute *virtio_fs_attrs[] = {
 	&virtio_fs_tag_attr.attr,
+	&virtio_fs_inodes_attr.attr,
+	&virtio_fs_inode_budget_attr.attr,
 	NULL
 };
 ATTRIBUTE_GROUPS(virtio_fs);
@@ -193,6 +256,7 @@ static void virtio_fs_ktype_release(struct kobject *kobj)
 {
 	struct virtio_fs *vfs = container_of(kobj, struct virtio_fs, kobj);
 
+	mutex_destroy(&vfs->conn_mutex);
 	kfree(vfs->tag);
 	kfree(vfs->mq_map);
 	kfree(vfs->vqs);
@@ -1190,6 +1254,7 @@ static int virtio_fs_probe(struct virtio_device *vdev)
 	fs = kzalloc_obj(*fs);
 	if (!fs)
 		return -ENOMEM;
+	mutex_init(&fs->conn_mutex);
 	kobject_init(&fs->kobj, &virtio_fs_ktype);
 	vdev->priv = fs;
 
@@ -1665,6 +1730,10 @@ static int virtio_fs_fill_super(struct super_block *sb, struct fs_context *fsc)
 	/* Previous unmount will stop all queues. Start these again */
 	virtio_fs_start_all_queues(fs);
 	fuse_send_init(fm);
+	fuse_set_inode_budget(fc, ctx->inode_budget_present ? ctx->inode_budget :
+			      READ_ONCE(inode_budget));
+	scoped_guard(mutex, &fs->conn_mutex)
+		fs->mounted_fc = fc;
 	mutex_unlock(&virtio_fs_mutex);
 	return 0;
 
@@ -1712,9 +1781,16 @@ static void virtio_kill_sb(struct super_block *sb)
 
 	/* If mount failed, we can still be called without any fc */
 	if (sb->s_root) {
+		struct virtio_fs *vfs = fm->fc->chan->iq.priv;
+
 		last = fuse_mount_remove(fm);
-		if (last)
+		if (last) {
+			scoped_guard(mutex, &vfs->conn_mutex) {
+				if (vfs->mounted_fc == fm->fc)
+					vfs->mounted_fc = NULL;
+			}
 			virtio_fs_conn_destroy(fm);
+		}
 	}
 	kill_anon_super(sb);
 	fuse_mount_destroy(fm);
@@ -1729,6 +1805,21 @@ static int virtio_fs_test_super(struct super_block *sb,
 	return fsc_fm->fc->chan->iq.priv == sb_fm->fc->chan->iq.priv;
 }
 
+static int virtio_fs_validate_budget(struct fs_context *fsc, struct super_block *sb)
+{
+	struct fuse_fs_context *ctx = fsc->fs_private;
+	struct fuse_conn *fc = get_fuse_conn_super(sb);
+
+	if (ctx->inode_budget_present && ctx->inode_budget != READ_ONCE(fc->inode_budget))
+		return invalf(fsc, "Use sysfs to change the mounted inode budget");
+	return 0;
+}
+
+static int virtio_fs_reconfigure(struct fs_context *fsc)
+{
+	return virtio_fs_validate_budget(fsc, fsc->root->d_sb);
+}
+
 static int virtio_fs_get_tree(struct fs_context *fsc)
 {
 	struct virtio_fs *fs;
@@ -1800,6 +1891,12 @@ static int virtio_fs_get_tree(struct fs_context *fsc)
 		}
 
 		sb->s_flags |= SB_ACTIVE;
+	} else {
+		err = virtio_fs_validate_budget(fsc, sb);
+		if (err) {
+			deactivate_locked_super(sb);
+			return err;
+		}
 	}
 
 	WARN_ON(fsc->root);
@@ -1816,6 +1913,7 @@ static const struct fs_context_operations virtio_fs_context_ops = {
 	.free		= virtio_fs_free_fsc,
 	.parse_param	= virtio_fs_parse_param,
 	.get_tree	= virtio_fs_get_tree,
+	.reconfigure	= virtio_fs_reconfigure,
 };
 
 static int virtio_fs_init_fs_context(struct fs_context *fsc)

-- 
2.48.1

