Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10428606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VKWu94Vp;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UB5IRm2M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=; b=VKWu94VphV7fQC
	k5Fum5OhuYSvkeUB0mOiYKfptNqkndwrZyVFCPIvISHMWGzkS7oYXvwYy1rFfFUbksg8KJZmZusU4
	IGjoPw5bazG8QyacSW1JFijbmRsc7LI3b5uh4FPbfs1Nc0oX4+naaZFqQEqs12Iif8jIsxHQXV+Zg
	S/i4tKTlDsvmznYxm5t26xIuaov5JluXAqAP8XIh1PZu3iS9BeAZq8pLKSRTTKzZRs7InE3EWGW2o
	VBBYNMRyQ3pEY6rPsaQEEKxWt5iaf4ibgUcVKd/Yz7XoyzCzZIU1xpZhaVikmn8uJJ0/TBNBzciBj
	y1zp07KcVf7Na9UrHDbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlp-0000000F97W-1alr;
	Thu, 10 Dec 2026 13:01:13 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlZ-0000000F8rT-2CdS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907649;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
	b=UB5IRm2MqUEWWnr2WezlSCUU7gEQjhiSiyMVAiajoo27ggzPwXuW3Re8NSEtOb3ueVroqt
	RiBmwCtZ9CS8Bq2RFq0F6dZ+iTnYS2Tc084t++tYc3kIDXknF4jLAET+tdb3ZB0LmJvQEl
	V9Ha6EQfyNiTUvtLCRtl+kQQkOwKz08=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-534-hiybVsa8ORqIzqQ9KxidBQ-1; Thu, 10 Dec 2026 13:00:31 +0000
X-MC-Unique: hiybVsa8ORqIzqQ9KxidBQ-1
X-Mimecast-MFC-AGG-ID: hiybVsa8ORqIzqQ9KxidBQ_1796907624
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so26952755ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:00:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907624; x=1797512424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rd0kThMMa8rS75ClXNxZ4ktOeHc/L008bm9QO+MFSfo=;
        b=jK9rGhLfajn2fivIF8dx8b0OGymPERP7vZp8U80o4QuKQOjCc6M9pn9VpT682EDdQC
         /hGWh6w3w8Fa94fJScEBChl6H0kiulnc3TP4L1HRXgKd6bSUjZB2vZHsXwoN46VYrJUb
         zd6hj9H+FkvfRzdUT4GyDNVE2G04nvyOMN+70QZpOTVBHDNDMP9Mpbw8u3vb2LpiiBjA
         imcUKFafZDHc8Mfh7YKOk7RxtIu09rUIP4SFHyhHWXsrDJEHDXlTskT8ry7Z2YEISBWN
         6KoxucFxWE7rPXg4XDcjWpKiBA6W/N81nl0DD9QRFqWd34nsuGvlMsXzAjgoBEvd62R+
         s08w==
X-Gm-Message-State: AB4q+uEodi4FzJa6PQVpTM3j3Bi2eIzWkTrFVUBWEiwKRCj/PR7IWNcD
	4iJcqIvN1/QNS8EhsfCbsRvrVeBoQslHGFahAP0WVMST+57ht3ciZlXdyMX9KiaU8uS/uCkjHAd
	fGvhF1OpSgwKtUyCDnEMVZe5vDCPKI0+bDab9lyZPCERHHHZMzGEFgOOh7X43Uilfcb8fU0gpCA
	la
X-Gm-Gg: AZFdTZefvXD67GKNBHfRnOYgUPqspcf5s3TIq7VWFzEUOjIa80XXTSPTd0WTjjoa3OB
	PEM5yVwU27a3VStPLT2kowN2/hRjJK8Y8xtCcBlfmK55raqMFW5k8IIezc44deu0QGy8pcarS72
	jwGXdIexd4LNj4WLCDD7qFmLAxieIC59OZucFVwkOPCKYTxX1dXnjijwhEdTRlNGXj8EXhncbkw
	np7qUtQswK26FQg4IHyPyESWFsJSoqfqDQOwvu2oE3Ctj2cNt2GD+SuuGfSY1/hxTQXhzNBw2V2
	1IXLgsXA4p+TzP8PVK9GAW+ILAHGhEO+PtYjooldDqqT5cFcmj3yFs3l59zUnx0sWzZE6rqQiPU
	vVh1n2KCFn5PHAklNQloFJZRx8u3++1NpMDONxGAYS0rjV/a0kY7dC0WiG7u+r1BlS9SLM0kTaQ
	==
X-Received: by 2002:a17:903:32c2:b0:2ed:379:158d with SMTP id d9443c01a7336-2f42c3ebd9amr63311105ad.9.1796907623338;
        Thu, 10 Dec 2026 05:00:23 -0800 (PST)
X-Received: by 2002:a17:903:32c2:b0:2ed:379:158d with SMTP id d9443c01a7336-2f42c3ebd9amr63310535ad.9.1796907622734;
        Thu, 10 Dec 2026 05:00:22 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:22 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:46 +0530
Subject: [PATCH v2 3/3] arm64: kexec_file: support zstd zboot images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-zboot-loader-v2-3-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WG-FrGWXpklBh8h8fA5LVaW2ID46V-08xOdLl4O_NhU_1796907624
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050057_651348_2FAF84E9 
X-CRM114-Status: GOOD (  28.97  )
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

A kernel built with CONFIG_KERNEL_ZSTD is packaged as a zstd rather than
a gzip zboot image. Recognise the "zstd" compression type and decompress
it with the in-kernel zstd decompressor. The uncompressed size is taken
from the frame header, falling back to the trailing word of older
images; ZSTD_DECOMPRESS is selected so a gzip host kernel can load a
zstd target.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 116 ++++++++++++++++++++++++++++++++++------
 kernel/Kconfig.kexec            |  13 ++---
 2 files changed, 107 insertions(+), 22 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index 0fc743b2d781..51383c5b0f47 100644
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
- * Verify the PE signature over the whole file, decompress the payload in the
- * kernel, and load the Image via the normal arm64 Image loader. zlib is used
- * directly as the lib/decompress_* helpers are __init only.
+ * Verify the PE signature over the whole file, decompress the payload (gzip
+ * or zstd) in the kernel, and load the Image via the normal arm64 Image
+ * loader. zlib/zstd are used directly as the lib/decompress_* helpers are
+ * __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -27,6 +28,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -37,7 +39,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le64	load_size;		/* decompressed Image size */
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -51,16 +53,23 @@ static_assert(sizeof(struct arm64_zboot_header) == 0x40);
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
@@ -73,27 +82,35 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    le32_to_cpu(h->pe_header_offset) >= len)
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
+	/* The payload must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off)
+		return -ENOEXEC;
+	if (c == ZBOOT_COMP_GZIP ? size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN
+				 : size < 8)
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
@@ -168,6 +185,59 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
 	return 0;
 }
 
+/* Decompress one zstd frame; it carries its own integrity checksum. */
+static int zboot_unzstd(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	zstd_dctx *dctx;
+	void *workspace;
+	size_t wslen, rc;
+	int ret = -EIO;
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
+/*
+ * A zstd frame records the uncompressed size in its frame header. Kernels
+ * before commit 9bb15b6bedd5 appended it as a le32 after the frame rather
+ * than inside it, so zboot_parse() reports the frame size only; accept that
+ * form too when loading an older image.
+ */
+static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
+			    const u8 *buf_end, u32 *isize)
+{
+	zstd_frame_header hdr;
+	size_t rc;
+
+	rc = zstd_get_frame_header(&hdr, payload, payload_len);
+	if (rc == 0 && hdr.frameContentSize != 0 &&
+	    hdr.frameContentSize != ZSTD_CONTENTSIZE_UNKNOWN) {
+		if (hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
+			return -EINVAL;
+		*isize = hdr.frameContentSize;
+		return 0;
+	}
+
+	if (buf_end - payload < payload_len + sizeof(*isize))
+		return -EINVAL;
+
+	*isize = get_unaligned_le32(payload + payload_len);
+	return 0;
+}
+
 static void *zboot_load(struct kimage *image,
 			char *kernel, unsigned long kernel_len,
 			char *initrd, unsigned long initrd_len,
@@ -177,17 +247,28 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_image_header *h;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u64 memsz;
 	u32 isize;
 	int rc;
 
-	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
 	if (rc)
 		return ERR_PTR(rc);
 
-	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
-	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (comp == ZBOOT_COMP_GZIP) {
+		/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+		isize = get_unaligned_le32(payload + payload_len - 4);
+	} else {
+		rc = zboot_zstd_isize(payload, payload_len,
+				      kernel + kernel_len, &isize);
+		if (rc) {
+			pr_err("zstd payload has no recorded size\n");
+			return ERR_PTR(rc);
+		}
+	}
+
 	if (isize < sizeof(struct arm64_image_header) ||
 	    isize > ZBOOT_MAX_IMAGE_SIZE) {
 		pr_err("Implausible decompressed size %u\n", isize);
@@ -198,7 +279,10 @@ static void *zboot_load(struct kimage *image,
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
index efb137be38f0..27fa9920bfe5 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -130,14 +130,15 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
-	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
-	  for Secure Boot. When kernel image signature verification is enabled,
-	  the signature is verified over the whole file, and the payload is
-	  decompressed in the kernel, so the signed kernel image a distribution
-	  ships can be kexec'ed, and used for kdump, without user space first
-	  unwrapping an unsigned Image.
+	  PE/COFF wrapper around a gzip- or zstd-compressed Image that
+	  distributions sign for Secure Boot. When kernel image signature
+	  verification is enabled, the signature is verified over the whole
+	  file, and the payload is decompressed in the kernel, so the signed
+	  kernel image a distribution ships can be kexec'ed, and used for
+	  kdump, without user space first unwrapping an unsigned Image.
 
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool

-- 
Git-155)


