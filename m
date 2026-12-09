Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03F4606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MTY8t4Af;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ulp8/px0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=; b=MTY8t4Af9zvKFR
	QrxLCb6NPQ0bs35vaf/zAKy76Pf5SsJ4rY9Pbs5exDbib41Jc4D37w65Zn0s8vh05fEgFhaTztBXs
	mPOWgy0qhErkt/avrDgW2QpB2ZYol+oK913HsdGum17cr/zdrGzvjUCYV7GpH1zoXkE7omjBPOPn8
	E+R72m2SC6Ps44ykQnuhYvsk+YR9NyfDqX4/Epwo/a+HOhVVd+ioXqrvBaIhxlwWA8o2eqiTmUv8Z
	kmKwxtKybk3Hwm2HBK5DN0MC17J+oO+vR/T5lmhbpXGpii5KjPn+5vESeWqjDXaLunSpcSWgLkIkQ
	bki0QfKswkvdTrfYpYnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJw4-0000000CVEY-1ubk;
	Wed, 09 Dec 2026 15:50:28 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJw0-0000000CVA7-0EHD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
	b=Ulp8/px0fwCA5U8JdZ/XQWYRWT7JOvAi8aPZO7pytMuTqjksRHZrutp+laQPscbDf4mfyP
	+A1GJBJKcRMDZNN/vksBXCY0uOD/OJ2LA1RrO4f660phPi6L1lUvQv9BPuj91lkLaHM+97
	QgrsxW0uLWCbcyJMdM6VBHDHHpOaOgs=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-424-j9CniP-9Ph2pyBH97j6aBA-1; Wed, 9 Dec 2026 15:50:21 +0000
X-MC-Unique: j9CniP-9Ph2pyBH97j6aBA-1
X-Mimecast-MFC-AGG-ID: j9CniP-9Ph2pyBH97j6aBA_1796831420
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so6855545ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:50:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831420; x=1797436220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMvTqQrNwMhXwnEc1uTrXU9lVDrOhzMPalTC9QO2QeY=;
        b=G8KXvg2lTZYzMHrVpRcGPlfzHhMvZqfKWCetzzvSOnxhjE9RWK6DMQImijtjf3ef4T
         2dMpCBNB5RKj1xF6hBnO/ShwvJNVptZr5HjKoL88LEaNkrO8J9J119NKCk6erZwIM2gz
         0xJkDDUyzRuI0ZstEpUT29PMPaNBoaNzZPvPkJSZ554eEvVXH/6VkdC5wbx67u10E6og
         QTuErowbNFHIoJlqj3zEMGGN2EDGz+nvpNN9G6r2vMmmN9cdoaKmFQa1eKxqbDrSGvuY
         8vm60J3wCdrwrrCjVAW1XclPp93lwKpwqlVdt/4z7Y0kZJc9iC39E8nmTU+ZMdRlenQZ
         NjtA==
X-Gm-Message-State: AB4q+uHNxTK1LpyzD/Yt2TmTM9yFUdaNckTWnrLzzbzHnrMlNfmJLQjX
	DO7/Oyrs8R/6MnYCYgvZrXG415cTbip96oEJLgquH/2mEvy1J8mYwSu0xRHy9aBtL7/zbOkp7I7
	RNT+3J7JNxUg2/afVXNcQF89H5QzwIp//SADgMRBG6xf3iVCq//UnuUny1SqwCUHx+riy5OUZr7
	v1
X-Gm-Gg: AZFdTZe+t72124WuLbMEMRtxRSeCKqeSAmmQ+EoziduhxXzAEUZw6fIXnnj0QNpqtQO
	NplPDlav4FhabMeLHWvqCV9g4zsaXsazzkIU6ZzfxEkk31HiYwG9tuREYOrSlqH8NDJTNKEsj6b
	3UPBxkJmm03Fgd8BoogQYtqpKGx2INaDJ82+pZTVo4oOnq1bQyKSIsdwCR5Dcu45/gQzb1SLkdO
	9c+Kzr/9aiF+KfNiDP/qjOayYhsWBnA3jUH5i+A/ymMfRt4SCnmSpK1Gd29IgyFipbVtTEs7MCE
	Ijcr7HATnpyjvrFRyS208Vi+NxDHlEgSGqChGhu7VFa9Wx2BwR4zmR1Apb11pS7CMn/2fUbkID8
	yQRriQZVhu7QCuHvHRph+Vp0fbxn4+vdAmJzjXrvRIq7euNcfFsg402JeoxkbrUqjxgGHy+wYxg
	==
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33411915ad.16.1796831420076;
        Wed, 09 Dec 2026 07:50:20 -0800 (PST)
X-Received: by 2002:a17:903:1ce:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f42c55e7c7mr33411515ad.16.1796831419518;
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:19 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:49 +0530
Subject: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
In-Reply-To: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: N_iyddZWvXMJVrUr4EcovOejzsJeO7YSFblVMhXSrlk_1796831420
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075024_199717_35AE2DF8 
X-CRM114-Status: GOOD (  27.12  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kernel built with CONFIG_KERNEL_ZSTD is packaged as a zstd zboot
rather than gzip. Recognise the "zstd" compression type and decompress
it with the in-kernel zstd decompressor; size discovery, signature
verification and the load path are otherwise unchanged. ZSTD_DECOMPRESS
is selected so a gzip host kernel can also load a zstd target.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 81 ++++++++++++++++++++++++++++++++++-------
 kernel/Kconfig.kexec            | 11 +++---
 2 files changed, 73 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index 1d06b14d52c0..ec3e7ef5c2a9 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed bare arm64 Image. The bare-Image loader does not
+ * around a compressed bare arm64 Image. The bare-Image loader does not
  * recognise the wrapper, so without this loader a signed zboot image is
  * rejected at probe (-ENOEXEC) and is unusable for kexec/kdump under Secure
  * Boot.
  *
  * Like x86's bzImage, verify the PE signature over the whole file, decompress
- * the payload in the kernel, and load the Image via the normal arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init only.
+ * the payload (gzip or zstd) in the kernel, and load the Image via the normal
+ * arm64 Image loader. zlib/zstd are used directly as the lib/decompress_*
+ * helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -26,6 +27,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -36,7 +38,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le32	reserved[2];
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -45,19 +47,29 @@ struct arm64_zboot_header {
 #define GZIP_HEADER_LEN		10
 #define GZIP_TRAILER_LEN	8
 
+/* zstd payloads carry the uncompressed size as a trailing le32. */
+#define ZBOOT_ZSTD_SIZE_LEN	4
+
 /* Sanity bound on the decompressed Image size. */
 #define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
 
+enum zboot_comp {
+	ZBOOT_COMP_GZIP,
+	ZBOOT_COMP_ZSTD,
+};
+
 /* Kept alive until the loaded segments have been copied. */
 struct arm64_zboot_loader_data {
 	void *image_buf;
 };
 
-/* Validate the header and, on success, locate the embedded gzip payload. */
+/* Validate the header; on success locate the payload and its compression. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -67,27 +79,35 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    memcmp(h->image_type, "zimg", sizeof(h->image_type)))
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_ZSTD;
+	else
 		return -ENOEXEC;
 
 	off = le32_to_cpu(h->payload_offset);
 	size = le32_to_cpu(h->payload_size);
 
-	/* Payload (with gzip framing) must lie within the file. */
-	if (off < sizeof(*h) || off > len || size > len - off ||
-	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+	/* Payload (with framing and trailing size) must lie in the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size <= ZBOOT_ZSTD_SIZE_LEN)
 		return -ENOEXEC;
 
 	if (payload) {
 		*payload = (const u8 *)buf + off;
 		*payload_len = size;
 	}
+	if (comp)
+		*comp = c;
 	return 0;
 }
 
 static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
 {
-	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL, NULL);
 }
 
 /* Inflate a gzip stream into a pre-sized buffer and verify the trailer CRC. */
@@ -159,6 +179,35 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; the trailing le32 size is not part of the frame. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
+
+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
+		return -EINVAL;
+	in_len -= ZBOOT_ZSTD_SIZE_LEN;
+
+	wslen = zstd_dctx_workspace_bound();
+	workspace = vmalloc(wslen);
+	if (!workspace)
+		return -ENOMEM;
+
+	dctx = zstd_init_dctx(workspace, wslen);
+	if (dctx) {
+		rc = zstd_decompress_dctx(dctx, out, out_len, in, in_len);
+		if (!zstd_is_error(rc) && rc == out_len)
+			ret = 0;
+	}
+
+	vfree(workspace);
+	return ret;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -167,15 +216,16 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_zboot_loader_data *ldata;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
 	isize = get_unaligned_le32(payload + payload_len - 4);
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
@@ -187,7 +237,10 @@ static void *zboot_load(struct kimage *image,
 	if (!image_buf)
 		return ERR_PTR(-ENOMEM);
 
-	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (comp == ZBOOT_COMP_GZIP)
+		rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	else
+		rc = zboot_unzstd(payload, payload_len, image_buf, isize);
 	if (rc) {
 		pr_err("Failed to decompress payload: %d\n", rc);
 		goto err_free_buf;
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index 5b08d6785ec4..48c4ee10efe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -118,13 +118,14 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
-	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
-	  for Secure Boot. The signature is verified over the whole file and the
-	  payload is decompressed in the kernel, so the signed kernel image a
-	  distribution ships can be kexec'ed, and used for kdump, without user
-	  space first unwrapping an unsigned Image.
+	  PE/COFF wrapper around a gzip- or zstd-compressed Image that
+	  distributions sign for Secure Boot. The signature is verified over the
+	  whole file and the payload is decompressed in the kernel, so the signed
+	  kernel image a distribution ships can be kexec'ed, and used for kdump,
+	  without user space first unwrapping an unsigned Image.
 
 config KEXEC_BZIMAGE_VERIFY_SIG
 	bool "Enable bzImage signature verification support"

-- 
Git-155)


