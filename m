Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177168;
	b=s/X/XE41TiUNjF5yGF9yTS1QxcOLW3m611TYSCThzpxMfqJHGC5HnuoL7dITcx2dQL40
	 R1uh8b9jglSG3VbLYPOLqF4mgejImXJW1UzizaDUp5D8L+XTX4b43VJCz9HfQSmwXeZBH
	 wMoP7vE7VwMdXYKmfy7541PN/ZoWp2yLxwpANxemhzFiq0aKatxuAgCON7xuj8+Bxbdu7
	 P9RUS76Lva4BZs9suSHSjUQI66+hcVvWthnFKD+qd848IAh24vIDm3hO1kHOOUe//Uy5R
	 aJXoXQIwUZm/FxKI7locShKGhD7Lve5jt0yWUMWZ5OyNyt+xs/EBajhfeEjq+teeHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OTyh81AMlmBUmk6oicKIE+1EyGjeds9mwTF0IruWmVI=;
	b=S/ritmzylmgSy4XZnaoh3SCFEcUzu9BrZp6DaAVIxYRwiH1umSiTuYH+eA7QqbxbCtNV
	 d6vwHTz8+xx26EJuaQYjjkBa2OZ7ka4g3O5Ib/adudh9xdlnzGl5BNjvfzKIJ+muPvzNt
	 nLU8YmMfzfFf1Uf/kGh2qTU18tINC9e6r6iH3C5sOAdxDH/C7L0WqGB0SzmP+zl1oCjMI
	 9WTHBHl8b+psMfIJ8ktQydrVq6cOv375IiKVVB2BKZtWDCzsnBV65fqisYCo9w8nAdDVu
	 03tQbOTkkpawEHifoo08GA0xEebS130YLGTotZI8J/gTY7/jt1PF9mB9Dvrr5yDocpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If7mWORw;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04756606A6AE
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04756606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If7mWORw
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d2f3d65dso26732286d6.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 07:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177167; x=1797781967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OTyh81AMlmBUmk6oicKIE+1EyGjeds9mwTF0IruWmVI=;
        b=If7mWORwcSQDOC92PnxT8SWEUTU2J634HzmB/okL7k3SNl39lsrpxQSZiWjW8tUyDV
         gqupUhyd4S8PpGhyRwFwQfYjX1g2yS2WtxeD7RJPz+ZY8AWcIM9eXjEE4rXoM/MbLMFj
         TnU30uHj54Vusz0fLO4hggjFwwaJnUZkt+bKW1Xtu7ndmbxbb3HqFR/K/ywb00532IHM
         hycCJ7pAPTQHCxRnMYomZQtrkCfRwB7WpnESUFLRvJijtIOIs0ziqNTnEehS9OvW4OIb
         SZwrvbH4YZx+/fFK/xjFHidy15IVsQtTR0CgIQZYnr5HHj8yZee7LhQY8vv4rZxfJ5sh
         y4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177167; x=1797781967;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTyh81AMlmBUmk6oicKIE+1EyGjeds9mwTF0IruWmVI=;
        b=YwRsIZOUlehmx+LKAwUAl7Vtk6XqP4A5eR/tLvL9L+Xo5IVMJ1z7Bf1ZkJoM4H68WU
         SIOg0q2b78mdcAlBj3AP0HLINU5QgBzmhtgxXV4XYTREBdD1a7b4KggjjVBt3G/uiwPv
         vxvtEnAIhUxS/3LgjI0UTJkWO4PFNiMzeixBgjDVVc4ScIVpJ/kzqZxYHBls4dIcAbNc
         dlu8pSVDisOfHAnruXCoU2qtOY0rbnIfYZ6ZYr3d2e/xjl88+ORSdLmPAOHx57fMHNy8
         iLjxATh28gSgro/cgIr0oANUHWwJpwCUzo1E44v/7l4tbxT8J4s6+2YuOd8KyiM3Qrfr
         AtDA==
X-Forwarded-Encrypted: i=1; AL+hErFydYSvbRI7pX2cgsYtA19WBEVOWB1k5ZVtVpcZWxu7anBddEaKks6qsT0lvgPMVFXWSw+wBSvueoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYWUEDYKzhF5yK+d0SLarw2ZviK00NhSJBkuxfxAJCbZDMsQ2R
	zkeIwv684q/fRJBnR2ghCD7AWKaG8wN7ks1M17dDDJO/ABpzB71VsO9j
X-Gm-Gg: AZFdTZdlI2pLfacIKRrB1OlhCFr/BX+qFJ82udkYAf9Kwew4sG41lwY3/2ZJ5+Mr5fL
	Q1sPU02rG1mR2+jXjzNiY3YOeznsnNNAs/pKYhYJITGZcWPf2Vm6cU3d6Fzl8bl4Orj3832lx9S
	Xpiwy0NhM0++i5045yNA9zSVqOFW7XXIPpJakgEcNIQuq7CXPbIu12BO+RKhf0rb/zf8fbgVPKM
	Lh6QtsGwChN8xBsCJQWG+Z4uvQxXCvBn7gH+u9JnGzAoXYm1/rj4bzaB/gSjtYx7Jm0Tn/nPlc4
	O0gstBlL7TjINvV3BFwW1pRMkISYemnYIcbLH93JTgzWGfiWKvUv52XUkNrOt6q48lAUuGvmK8E
	vPuONoLAqStpXxPec7Uqit8sNws6BZiXlKgsy6LLq9KevEcQAtYFAytkjTOxlcyjga2BazVClTE
	W4VlDJ1pExg/uGmFsSx2zMDhV2KOQP9LzX12PbFbRCoWX8KjqMm0BbXpm6zyWW+nFD1c+8zyB8m
	MkaoVifLZg558x50FYI12EYnHubl9Smb2kx/tzTkMqLUeKTCg2VNSOb81KHpibxFvHZ34t3CFjS
	PxtLlDaw3ctC+Jtjirac674OvY3lTFh5ziI=
X-Received: by 2002:a05:6214:194e:b0:921:cac9:9962 with SMTP id 6a1803df08f44-923fc1b7bc1mr77452226d6.27.1797177166960;
        Sun, 13 Dec 2026 07:52:46 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407b9543dsm16019936d6.14.2026.12.13.07.52.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:46 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.78d1bf854ca3bbe7@gmail.com>
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add test_shmemzc_05.sh on the loop target with --shmem_zc, --htlb, and
-g (UBLK_F_NEED_GET_DATA). Run fio CRC32C verification first from the
registered hugetlbfs buffer (zero-copy path) and then from anonymous
memory (fallback copy path using the FETCH_REQ / COMMIT_AND_FETCH_REQ
buffer), and verify that UBLK_F_NEED_GET_DATA is cleared in the
negotiated device flags.

Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Changes in v3:
- Simplify skip branches to exit "$UBLK_SKIP_CODE" (EXIT trap cleans up).
- Move flags lookup to _get_ublk_dev_flags() in test_common.sh.

 tools/testing/selftests/ublk/Makefile         |   1 +
 tools/testing/selftests/ublk/test_common.sh   |   4 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 132 ++++++++++++++++++
 3 files changed, 137 insertions(+)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index 2021ef6431..730dcc0fb4 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -64,6 +64,7 @@ TEST_PROGS += test_shmemzc_01.sh
 TEST_PROGS += test_shmemzc_02.sh
 TEST_PROGS += test_shmemzc_03.sh
 TEST_PROGS += test_shmemzc_04.sh
+TEST_PROGS += test_shmemzc_05.sh
 
 TEST_PROGS += test_stress_01.sh
 TEST_PROGS += test_stress_02.sh
diff --git a/tools/testing/selftests/ublk/test_common.sh b/tools/testing/selftests/ublk/test_common.sh
index be99f4618..cec20fac9 100755
--- a/tools/testing/selftests/ublk/test_common.sh
+++ b/tools/testing/selftests/ublk/test_common.sh
@@ -126,6 +126,10 @@ _get_ublk_dev_state() {
 	${UBLK_PROG} list -n "$1" | grep "state" | awk '{print $11}'
 }
 
+_get_ublk_dev_flags() {
+	${UBLK_PROG} list -n "$1" | grep "flags" | awk '{print $9}'
+}
+
 _get_ublk_daemon_pid() {
 	${UBLK_PROG} list -n "$1" | grep "pid" | awk '{print $7}'
 }
diff --git a/tools/testing/selftests/ublk/test_shmemzc_05.sh b/tools/testing/selftests/ublk/test_shmemzc_05.sh
new file mode 100755
index 0000000000..4311510647
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_shmemzc_05.sh
@@ -0,0 +1,132 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Test: shmem_zc with -g (UBLK_F_NEED_GET_DATA) on loop target
+#
+# UBLK_F_NEED_GET_DATA is cleared when UBLK_F_SHMEM_ZC is set, so
+# zero-copy writes from the registered hugetlbfs buffer keep iod->addr
+# intact and non-matching writes fall back to the buffer passed by
+# FETCH_REQ / COMMIT_AND_FETCH_REQ.
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+HTLB_MNT=
+OLD_NR_HP=
+
+_cleanup_htlb() {
+	if [ -n "$HTLB_MNT" ]; then
+		rm -f "$HTLB_MNT"/ublk_buf
+		umount "$HTLB_MNT"
+		rmdir "$HTLB_MNT"
+		HTLB_MNT=
+	fi
+	if [ -n "$OLD_NR_HP" ]; then
+		echo "$OLD_NR_HP" > /proc/sys/vm/nr_hugepages
+		OLD_NR_HP=
+	fi
+}
+
+_exit_cleanup() {
+	local devs=()
+	local dev_id
+
+	[ -f "${UBLK_TEST_DIR}/.ublk_devs" ] &&
+		mapfile -t devs < "${UBLK_TEST_DIR}/.ublk_devs"
+	for dev_id in "${devs[@]}"; do
+		_ublk_del_dev "$dev_id"
+	done
+	rm -f "${UBLK_TEST_DIR}/.ublk_devs"
+	_cleanup_htlb
+	_remove_files
+	[ -n "${UBLK_TEST_DIR:-}" ] && [ -d "${UBLK_TEST_DIR}" ] &&
+		rmdir "${UBLK_TEST_DIR}" 2>/dev/null || true
+}
+
+_prep_test "shmem_zc" "loop target shmem zero-copy with -g test"
+
+trap _exit_cleanup EXIT
+trap 'exit 1' INT TERM
+
+if ! _have_program fio; then
+	echo "SKIP: fio not available"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+if ! _have_feature "SHMEM_ZC"; then
+	echo "SKIP: SHMEM_ZC not supported"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+if ! grep -q hugetlbfs /proc/filesystems; then
+	echo "SKIP: hugetlbfs not supported"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+HP_SIZE=$(awk '/^Hugepagesize:/ { print $2 * 1024 }' /proc/meminfo)
+if [ -z "$HP_SIZE" ] || [ "$HP_SIZE" -lt 8192 ] ||
+   [ "$HP_SIZE" -gt $((64 << 20)) ]; then
+	echo "SKIP: unsupported hugepage size"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+HTLB_SIZE=$((HP_SIZE < (4 << 20) ? 4 << 20 : HP_SIZE))
+NR_NEED=$((HTLB_SIZE / HP_SIZE + 2))
+
+OLD_NR_HP=$(cat /proc/sys/vm/nr_hugepages)
+echo $((OLD_NR_HP + NR_NEED)) > /proc/sys/vm/nr_hugepages
+NR_HP=$(cat /proc/sys/vm/nr_hugepages)
+if [ "$NR_HP" -lt $((OLD_NR_HP + HTLB_SIZE / HP_SIZE)) ]; then
+	echo "SKIP: cannot allocate hugepages"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+HTLB_MNT=$(mktemp -d "${UBLK_TEST_DIR}/htlb_mnt_XXXXXX")
+if ! mount -t hugetlbfs none "$HTLB_MNT"; then
+	echo "SKIP: cannot mount hugetlbfs"
+	rmdir "$HTLB_MNT"
+	HTLB_MNT=
+	exit "$UBLK_SKIP_CODE"
+fi
+
+HTLB_FILE="$HTLB_MNT/ublk_buf"
+if ! fallocate -l "$HTLB_SIZE" "$HTLB_FILE"; then
+	echo "SKIP: cannot allocate hugetlbfs buffer"
+	exit "$UBLK_SKIP_CODE"
+fi
+
+_create_backfile 0 16M
+BACKFILE="${UBLK_BACKFILES[0]}"
+
+dev_id=$(_add_ublk_dev -t loop --shmem_zc --htlb "$HTLB_FILE" -g "$BACKFILE")
+_check_add_dev "$TID" $?
+
+# Zero-copy writes and reads using the registered hugetlbfs buffer
+_run_fio_verify_io --filename=/dev/ublkb"${dev_id}" \
+	--size=16M \
+	--mem=mmaphuge:"$HTLB_FILE" \
+	--hugepage-size="$HP_SIZE"
+ERR_CODE=$?
+
+# Non-matching anonymous buffers fall back to the FETCH_REQ copy buffer
+if [ "$ERR_CODE" -eq 0 ]; then
+	_run_fio_verify_io --filename=/dev/ublkb"${dev_id}" \
+		--size=16M
+	ERR_CODE=$?
+fi
+
+# Verify UBLK_F_NEED_GET_DATA (0x4) was cleared during ADD_DEV
+if [ "$ERR_CODE" -eq 0 ]; then
+	flags=$(_get_ublk_dev_flags "${dev_id}")
+	if [ -z "$flags" ] || [ $((flags & 4)) -ne 0 ]; then
+		echo "UBLK_F_NEED_GET_DATA not cleared (flags=$flags)"
+		ERR_CODE=255
+	fi
+fi
+
+# Delete device first so daemon releases the htlb mmap
+_ublk_del_dev "${dev_id}"
+_cleanup_htlb
+
+_cleanup_test
+
+_show_result "$TID" "$ERR_CODE"
-- 
2.53.0
