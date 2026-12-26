Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zm0kl7EW;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7Y9VwRF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=; b=zm0kl7EWWIxFgl
	60KwTkY9FnW0wlzmMdgq8zx9hesgFe7g5eWEv9MlAy3Czc2pTAgIsqUKZwvvEjNPD/aF3XVyWkM2O
	yGCMVBe3Aqir4c8yWIFCb0NWtQ+6gmCgrbF5Wikt88iIsuyd1eaDsCl6g4i1nRCyl8Xi2A32i87nP
	hjeOT1U1QFzXaLrtHo0ZjvROrLvRjmGUxma2zYRLLEhzqWR2hSSvVKanhZOQdG101GFji8Q6nnbUP
	9FwmcJdIaB/GB4PYQ4fTbLqmmlRyFdMS/0zpH3i1TmNEzzvhLd5mG93iytyn/5f36WsFJBYX+eHnu
	vh72m8mvsfdI2EUubQsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPO3-0000000HLIu-2Fxf;
	Sat, 26 Dec 2026 10:52:31 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNw-0000000HLEp-2BAf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
	b=f7Y9VwRFYvNVVsVgwnyvFppLZsf7SjAkY0jLMmp2Czp38vUO8W+EA6pTM1zX3naujqyoWM
	t5DyJvCBYaHkmQtcCl4Jzwt54IH4kRKLDRyYb+GEF2Vo9nIn63G7CqgAq4xvxZ+EqKg4kA
	NqOPyE6yex5dhDs9S9bghtCMSVvd2WI=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-1Cd1BH3gPK2I7lw4ymATOw-1; Sat, 26 Dec 2026 10:52:21 +0000
X-MC-Unique: 1Cd1BH3gPK2I7lw4ymATOw-1
X-Mimecast-MFC-AGG-ID: 1Cd1BH3gPK2I7lw4ymATOw_1798282341
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f586c53ab6so42073315ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 02:52:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282340; x=1798887140;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUH+XSuTJ8wPr29SbpZXSgEHb4ivaCt4ohbPL2BmkEQ=;
        b=VeGPc6rPlNAEF0aCvBMxxS0ANTtzLbeEqa9KlZUYI1pUMD9bIcOksnWodZxJcTXlKo
         rmRoWhzjTE1DsLcnwInNQS/BLr7xM4YMI4/JOKWwJF8oVW0sUos5O7+vH6DxnqwgzT9e
         W8E6WElKY6IDal/KfaLz2/EtLsbfGR9bPnGlmCm+3n5BhhO/7FO4bGmy6h+tyhSD9oP0
         b/MWyoQdDPCxrB7LsSFgHRjzs4KnQ4Tj6zfnDHvaHzGag4xiLTtuSCP3PirM1br/BWkQ
         8acu4HNuFWGHBE40CTOVmEbyxGx+K3pjqRYnSEfoIJ6ljCTGggDYD5pHwucuAYOt+gfc
         OjOQ==
X-Gm-Message-State: AB4q+uHpRk/R0MiXeNVDSBsv9Ol5RS9cVGQnXYPbeyKioth2uymJ5e4l
	ig4HL04Q0J7UyNGGcWQQ7bqi5KIl0xjnUGu7+EzG0Z/j2siOh/IYKqM5ojnzp80wvH4uNxYftSz
	SjF021Dk83aoSQ+u6xSXOgg3IKJniSakUus5OtFMhEtDE+xXfZG6zI2+R52m47ApymjCFDwIzxB
	BA
X-Gm-Gg: AZFdTZeVMSAW4pDebwCkMC5VmV/C02U9VPNZw0BaOeczai6MVM4LYTLrdu9hrKS2s4t
	wUgR49re6TAAPJ34GXTPsnReNsAHkOJrg4T6Ih1zZ30wufUZBQUeC0FkxnKqRKOmaBLR+N3hXK9
	RgmLRQdC+/+dYgGoE7lvWNEIaj9EDysusj/SdybgiZpHo/W65DhTawZkZqOn2H3MjprcwW7U9t4
	GgIjJWj/KMWwCXLQnZ98yTbiPdCTxMCs7OKlmXeHILwYlFipOrMxm6/6TurYPzoGDro5HtQ/r5F
	L6tbRWD3IBAqQVoNqEBw1kAVUgMCF6o5q8oYISzYXJpq2QzfqH7npl3wHTnkJ4GnFya6lLYQerc
	XzK98ifXXg7sEbWBExFGuogsGpIqsl7tnsf/2zOdQysveTqmt9xELrQRED/ozD2nb9SzPcfL6uk
	26pSuYVU/r
X-Received: by 2002:a17:902:cece:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f7722707ddmr109216095ad.70.1798282340341;
        Sat, 26 Dec 2026 02:52:20 -0800 (PST)
X-Received: by 2002:a17:902:cece:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f7722707ddmr109215885ad.70.1798282339793;
        Sat, 26 Dec 2026 02:52:19 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:19 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:41 +0530
Subject: [PATCH v5 3/3] arm64: kexec_file: support zstd zboot images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-zboot-loader-v5-3-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zWocKOstL4xcsaS99xaNbENYZhdPXtQ1pe8XtdOLH6Y_1798282341
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025224_668870_1DC6C3E7 
X-CRM114-Status: GOOD (  26.40  )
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

A CONFIG_KERNEL_ZSTD build packages the Image as a zstd rather than a
gzip zboot payload. Recognise zstd (and the legacy zstd22 name) and
decompress it with the in-kernel zstd decompressor, taking the size from
the frame header or, for older images, the trailing word. Payloads that
are not a plain zstd frame are rejected.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/kernel/kexec_zboot.c | 125 +++++++++++++++++++++++++++++++++++-----
 kernel/Kconfig.kexec            |   1 +
 2 files changed, 110 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
index e7b4315d4594..2fc3c9ff0880 100644
--- a/arch/arm64/kernel/kexec_zboot.c
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -1,10 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
- * around a gzip-compressed arm64 Image. Verify the signature over the whole
- * file, decompress the payload, and load the Image with the arm64 Image
- * loader. zlib is used directly as the lib/decompress_* helpers are __init
- * only.
+ * around a compressed arm64 Image. Verify the signature over the whole file,
+ * decompress the payload, and load the Image with the arm64 Image loader.
+ * zlib/zstd are used directly as the lib/decompress_* helpers are __init only.
  */
 
 #define pr_fmt(fmt)	"kexec_file(zboot): " fmt
@@ -23,6 +22,7 @@
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 #include <linux/zlib.h>
+#include <linux/zstd.h>
 
 #include <asm/image.h>
 
@@ -33,7 +33,7 @@ struct arm64_zboot_header {
 	__le32	payload_offset;
 	__le32	payload_size;
 	__le64	load_size;		/* decompressed Image size */
-	char	compression_type[32];	/* "gzip" */
+	char	compression_type[32];	/* "gzip" or "zstd" */
 	__le32	linux_magic;		/* LINUX_PE_MAGIC */
 	__le32	pe_header_offset;
 };
@@ -47,16 +47,23 @@ static_assert(sizeof(struct arm64_zboot_header) == 0x40);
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
 
-/* Validate the header and locate the gzip payload. */
+/* Validate the header and locate the payload. */
 static int zboot_parse(const char *buf, unsigned long len,
-		       const u8 **payload, unsigned long *payload_len)
+		       const u8 **payload, unsigned long *payload_len,
+		       enum zboot_comp *comp)
 {
 	const struct arm64_zboot_header *h = (const void *)buf;
+	enum zboot_comp c;
 	u32 off, size;
 
 	if (!buf || len < sizeof(*h))
@@ -69,27 +76,37 @@ static int zboot_parse(const char *buf, unsigned long len,
 	    le32_to_cpu(h->pe_header_offset) >= len)
 		return -ENOEXEC;
 
-	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		c = ZBOOT_COMP_GZIP;
+	/* Pre-0b2c29fb68f8 kernels recorded "zstd22"; the layout is the same. */
+	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_type)) ||
+		 !strncmp(h->compression_type, "zstd22", sizeof(h->compression_type)))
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
 
 /* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
@@ -164,6 +181,68 @@ static int zboot_gunzip(const u8 *in, unsigned long in_len,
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
+ * Older images (pre-9bb15b6bedd5) append the uncompressed size after the
+ * frame instead of recording it in the frame header.
+ */
+static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
+			    const u8 *buf_end, u32 *isize)
+{
+	zstd_frame_header hdr;
+	size_t rc;
+
+	rc = zstd_get_frame_header(&hdr, payload, payload_len);
+	if (rc)
+		return -EINVAL;
+	/* hdr is only valid on success, and must be a plain frame. */
+	if (hdr.frameType != ZSTD_frame)
+		return -EINVAL;
+
+	/* zstd_decompress_dctx() also accepts trailing frames. */
+	rc = zstd_find_frame_compressed_size(payload, payload_len);
+	if (zstd_is_error(rc) || rc != payload_len)
+		return -EINVAL;
+
+	if (hdr.frameContentSize != ZSTD_CONTENTSIZE_UNKNOWN) {
+		if (!hdr.frameContentSize ||
+		    hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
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
@@ -173,17 +252,28 @@ static void *zboot_load(struct kimage *image,
 	struct arm64_image_header *h;
 	const u8 *payload;
 	unsigned long payload_len;
+	enum zboot_comp comp;
 	void *image_buf, *ret;
 	u64 image_size, text_offset, memsz;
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
@@ -194,7 +284,10 @@ static void *zboot_load(struct kimage *image,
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
index 7c88bfb63e92..95993a09dfe3 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -129,6 +129,7 @@ config KEXEC_ZBOOT
 	depends on KEXEC_FILE
 	select CRC32
 	select ZLIB_INFLATE
+	select ZSTD_DECOMPRESS
 	help
 	  Enable loading EFI zboot images with kexec_file_load(). The
 	  signature is verified over the whole PE/COFF wrapper and the

-- 
Git-155)


