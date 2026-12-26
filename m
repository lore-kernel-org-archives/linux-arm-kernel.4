Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCE4606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WuO81f1B;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZK9hRlB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4fW5JQ5dPq0y1n71Mzvs09Nzvw7TFCjq8Ys5yPGsdvE=; b=WuO81f1B/kZidP
	YK2XW2aMaSYzsjZS5woeOGF24g23c46aU8TVgsNyHoq1Pmtn5Sx0RCTk3nP2bdZkQ0elZI+xw/xFL
	8JuK9GSfNbaWJURpZmEM7kQrMb+WnMaZqRu2sNZ985eWAGXEe5UaNEP9bNrpg/8fIIJt31RKW2tjm
	dT1Czg3I6EcviA7WAs5yvviFYhEcuP/ovH5ltoSDB0hBclV8a71qkcL8+iSy2gqsIlh3aqipe88pg
	If2M4sxO3/G9u7l1CsbT4bRWOWCysezHafSBhq1zprWlwbkN46CvILW3GoauUquTvNIexW5ctTrfH
	cLIIKhjmUNjVIp4lyPbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNt-0000000HLCy-41wI;
	Sat, 26 Dec 2026 10:52:21 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNk-0000000HL7H-1O6O
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fW5JQ5dPq0y1n71Mzvs09Nzvw7TFCjq8Ys5yPGsdvE=;
	b=ZK9hRlB90oPoVrgHuOAJy7AwpnGIHU0yfWS8nweXcFV2XWbAPrQfeWltzD6GCnjFvaHr03
	65khub6ITosb/n4tokvBsbqV8V+uJloNmV731T+DfgV4/omhpWtzT5TXPJ5Rc3SQtvXLz+
	bGc680bq4DlRk8zQxUb1Q+EQ6l93uK4=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-227-9OtMO75GOJ2RclbpF2enQA-1; Sat, 26 Dec 2026 10:52:09 +0000
X-MC-Unique: 9OtMO75GOJ2RclbpF2enQA-1
X-Mimecast-MFC-AGG-ID: 9OtMO75GOJ2RclbpF2enQA_1798282328
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f72c98ec39so42200155ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 02:52:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282328; x=1798887128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fW5JQ5dPq0y1n71Mzvs09Nzvw7TFCjq8Ys5yPGsdvE=;
        b=HzpXffn/QX1V9jnKywTBfJYfCaRol27cwTw/tPzgz/se0jF04UCIWcComn9UL8PD9c
         LkaknU9//XWpnVAv1TGrupfXQ3l4Lzw/VLAa8+xyRmvHFaux3uv62ZKxcniSIcw3qwAW
         e6zohteux/ULwigATNWNfPLHZ1+MCd3WOzVaBVm0wK3OjBp5+BjZLV3hlUbDNl72jmbA
         UCft9rBqsQsiNhjya7zIYj5JUVZQ54RYZO7yAITpE0pKOPzLZSm66jSKkipHxU6IuH37
         jo28wxPOeIjOuv5oUKDaccoxqLn1wE+rQ/vHxWZ8XB9EUEVHkze1P4V+pTbZbQ7LsmA2
         DxRQ==
X-Gm-Message-State: AB4q+uGtelTOejkzceFti5XbCOHj8hDXSnn6tp6rfcljSf+YR9MgobDh
	lvxkZFOqLvxKGUFCYxmPorbEKafw9XL/5+tKJKQyjX2lrXzYOYAWa9fAEWuAoEAKY30aJ36OfN7
	B1eCXiRxS5njUOACV0C/JTMp8mgqc6j6jABUQd2IFiuooShi0VOSN1RhNwjpu8zJllYX61gq5gl
	+v
X-Gm-Gg: AZFdTZf5QtD7ebPoDSsdw8wcLL3HPe0xVAmr7gypmM66QjVeN+y6Dl2qI8vMJitUFMB
	9XWzHDLuQO5Ai+s9aeZIkIwBATHYYPaIdHoYTM9Prrerve1dtwkvgTnwwHA6A4Jws6u6TPaNfzT
	7OPUbimnszl6UDrsALeRdYh9bGph8Z9utYdoWfgakLMdE3dhFKhiWtGYraSdqQrVOpAweVlHTYY
	P7ZgzcKM7oAWGKIE1s1CiWXFBsXlrYbhYJ3WWmi9QRNlMHHPaSlgLPDPn3n1o5RC6dFx7A+Sb8E
	6U3VGlFr3B4PddYu08QvNHI3jBksxwfm1AGEEYF9AFp9+n2byZOs0XA1MonyncDhn+W/qt1gnuC
	dBIYuMMqO54Z47MmgOYgq7C1ui7iIhEnmbLhLMBiI3mRdkbCVbH99/mju71Xzk1B/MNSeTM/eHy
	OvUgsvjZNf
X-Received: by 2002:a17:902:f78f:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f772385abdmr115268305ad.52.1798282327486;
        Sat, 26 Dec 2026 02:52:07 -0800 (PST)
X-Received: by 2002:a17:902:f78f:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f772385abdmr115268125ad.52.1798282326950;
        Sat, 26 Dec 2026 02:52:06 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:06 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:39 +0530
Subject: [PATCH v5 1/3] arm64: kexec_file: add EFI zboot image loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-zboot-loader-v5-1-7e98991a91d1@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 8M31cfoNq6KPr7ZEpbM-wnl3OVG1of5IYkeDMWYgPU8_1798282328
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025213_301464_D619F17F 
X-CRM114-Status: GOOD (  27.95  )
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

On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
kexec_file_load() only has a loader for the bare Image, so it rejects a
zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
only interface that verifies the signature, this leaves kdump without a
crash kernel.

Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
option: verify the PE signature over the whole file, decompress the gzip
payload in the kernel, and load the resulting Image through the existing
Image loader.

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/Kconfig              |   1 +
 arch/arm64/kernel/Makefile      |   1 +
 arch/arm64/kernel/kexec_zboot.c | 271 ++++++++++++++++++++++++++++++++++++++++
 kernel/Kconfig.kexec            |  14 +++
 4 files changed, 287 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 42899de5fd13..88326306cdf4 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -91,6 +91,7 @@ config ARM64
 	select ARCH_SUPPORTS_KEXEC_HANDOVER
 	select ARCH_SUPPORTS_KEXEC_IMAGE_VERIFY_SIG
 	select ARCH_SUPPORTS_KEXEC_SIG
+	select ARCH_SUPPORTS_KEXEC_ZBOOT
 	select ARCH_SUPPORTS_RMM
 	select ARCH_SUPPORTS_RT
 	select ARCH_SUPPORTS_SCHED_SMT
diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index 442f628bf9ce..fbd96ff0c4a5 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -64,6 +64,7 @@ obj-$(CONFIG_ELF_CORE)			+= elfcore.o
 obj-$(CONFIG_KEXEC_CORE)		+= machine_kexec.o relocate_kernel.o	\
 					   cpu-reset.o
 obj-$(CONFIG_KEXEC_FILE)		+= machine_kexec_file.o kexec_image.o
+obj-$(CONFIG_KEXEC_ZBOOT)		+= kexec_zboot.o
 obj-$(CONFIG_ARM64_RELOC_TEST)		+= arm64-reloc-test.o
 arm64-reloc-test-y := reloc_test_core.o reloc_test_syms.o
 obj-$(CONFIG_CRASH_DUMP)		+= crash_dump.o
diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zboot.c
new file mode 100644
index 000000000000..e7b4315d4594
--- /dev/null
+++ b/arch/arm64/kernel/kexec_zboot.c
@@ -0,0 +1,271 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Kexec loader for EFI zboot images (vmlinuz.efi): a signed PE/COFF wrapper
+ * around a gzip-compressed arm64 Image. Verify the signature over the whole
+ * file, decompress the payload, and load the Image with the arm64 Image
+ * loader. zlib is used directly as the lib/decompress_* helpers are __init
+ * only.
+ */
+
+#define pr_fmt(fmt)	"kexec_file(zboot): " fmt
+
+#include <linux/crc32.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kexec.h>
+#include <linux/overflow.h>
+#include <linux/pe.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/vmalloc.h>
+#include <linux/zlib.h>
+
+#include <asm/image.h>
+
+/* EFI zboot header; see drivers/firmware/efi/libstub/zboot-header.S. */
+struct arm64_zboot_header {
+	__le32	msdos_magic;		/* "MZ" */
+	char	image_type[4];		/* "zimg" */
+	__le32	payload_offset;
+	__le32	payload_size;
+	__le64	load_size;		/* decompressed Image size */
+	char	compression_type[32];	/* "gzip" */
+	__le32	linux_magic;		/* LINUX_PE_MAGIC */
+	__le32	pe_header_offset;
+};
+
+static_assert(sizeof(struct arm64_zboot_header) == 0x40);
+
+/* gzip framing (RFC 1952): 10-byte header, 8-byte trailer. */
+#define GZIP_HEADER_LEN		10
+#define GZIP_TRAILER_LEN	8
+
+/* Sanity bound on the decompressed Image size. */
+#define ZBOOT_MAX_IMAGE_SIZE	SZ_1G
+
+/* Kept alive until the loaded segments have been copied. */
+struct arm64_zboot_loader_data {
+	void *image_buf;
+};
+
+/* Validate the header and locate the gzip payload. */
+static int zboot_parse(const char *buf, unsigned long len,
+		       const u8 **payload, unsigned long *payload_len)
+{
+	const struct arm64_zboot_header *h = (const void *)buf;
+	u32 off, size;
+
+	if (!buf || len < sizeof(*h))
+		return -ENOEXEC;
+
+	if ((le32_to_cpu(h->msdos_magic) & 0xffff) != IMAGE_DOS_SIGNATURE ||
+	    memcmp(h->image_type, "zimg", sizeof(h->image_type)) ||
+	    le32_to_cpu(h->linux_magic) != LINUX_PE_MAGIC ||
+	    le32_to_cpu(h->pe_header_offset) < sizeof(*h) ||
+	    le32_to_cpu(h->pe_header_offset) >= len)
+		return -ENOEXEC;
+
+	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
+		return -ENOEXEC;
+
+	off = le32_to_cpu(h->payload_offset);
+	size = le32_to_cpu(h->payload_size);
+
+	/* Payload (with gzip framing) must lie within the file. */
+	if (off < sizeof(*h) || off > len || size > len - off ||
+	    size < GZIP_HEADER_LEN + GZIP_TRAILER_LEN)
+		return -ENOEXEC;
+
+	if (payload) {
+		*payload = (const u8 *)buf + off;
+		*payload_len = size;
+	}
+	return 0;
+}
+
+static int zboot_probe(const char *kernel_buf, unsigned long kernel_len)
+{
+	return zboot_parse(kernel_buf, kernel_len, NULL, NULL);
+}
+
+/* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
+static int zboot_gunzip(const u8 *in, unsigned long in_len,
+			void *out, unsigned long out_len)
+{
+	struct z_stream_s strm = {};
+	unsigned long hdr = GZIP_HEADER_LEN;
+	const u8 *nul;
+	u32 crc;
+	int rc, flg;
+
+	/* gzip magic (1f 8b) + deflate method (08), then the flag byte. */
+	if (in[0] != 0x1f || in[1] != 0x8b || in[2] != 0x08)
+		return -EINVAL;
+	flg = in[3];
+	if (flg & 0xe0)				/* FDICT or reserved bits */
+		return -EINVAL;
+
+	if (flg & 0x04) {			/* FEXTRA */
+		if (hdr + 2 > in_len)
+			return -EINVAL;
+		hdr += 2 + get_unaligned_le16(in + hdr);
+		if (hdr > in_len)
+			return -EINVAL;
+	}
+	if (flg & 0x08) {			/* FNAME */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x10) {			/* FCOMMENT */
+		nul = memchr(in + hdr, 0, in_len - hdr);
+		if (!nul)
+			return -EINVAL;
+		hdr = nul - in + 1;
+	}
+	if (flg & 0x02)				/* FHCRC */
+		hdr += 2;
+	if (hdr > in_len - GZIP_TRAILER_LEN)
+		return -EINVAL;
+
+	strm.workspace = vmalloc(zlib_inflate_workspacesize());
+	if (!strm.workspace)
+		return -ENOMEM;
+
+	rc = zlib_inflateInit2(&strm, -MAX_WBITS);
+	if (rc != Z_OK) {
+		vfree(strm.workspace);
+		return -EIO;
+	}
+
+	strm.next_in = (u8 *)in + hdr;
+	strm.avail_in = in_len - hdr - GZIP_TRAILER_LEN;
+	strm.next_out = out;
+	strm.avail_out = out_len;
+
+	rc = zlib_inflate(&strm, Z_FINISH);
+	zlib_inflateEnd(&strm);
+	vfree(strm.workspace);
+
+	if (rc != Z_STREAM_END || strm.total_out != out_len ||
+	    strm.avail_in)
+		return -EIO;
+
+	/* Check the payload against the gzip trailer CRC32. */
+	crc = crc32_le(~0, out, out_len) ^ ~0;
+	if (crc != get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
+		return -EBADMSG;
+
+	return 0;
+}
+
+static void *zboot_load(struct kimage *image,
+			char *kernel, unsigned long kernel_len,
+			char *initrd, unsigned long initrd_len,
+			char *cmdline, unsigned long cmdline_len)
+{
+	struct arm64_zboot_loader_data *ldata;
+	struct arm64_image_header *h;
+	const u8 *payload;
+	unsigned long payload_len;
+	void *image_buf, *ret;
+	u64 image_size, text_offset, memsz;
+	u32 isize;
+	int rc;
+
+	rc = zboot_parse(kernel, kernel_len, &payload, &payload_len);
+	if (rc)
+		return ERR_PTR(rc);
+
+	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
+	isize = get_unaligned_le32(payload + payload_len - 4);
+	if (isize < sizeof(struct arm64_image_header) ||
+	    isize > ZBOOT_MAX_IMAGE_SIZE) {
+		pr_err("Implausible decompressed size %u\n", isize);
+		return ERR_PTR(-EINVAL);
+	}
+
+	image_buf = vmalloc(isize);
+	if (!image_buf)
+		return ERR_PTR(-ENOMEM);
+
+	rc = zboot_gunzip(payload, payload_len, image_buf, isize);
+	if (rc) {
+		pr_err("Failed to decompress payload: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	/* The decompressed payload must be a bare arm64 Image. */
+	rc = kexec_image_ops.probe(image_buf, isize);
+	if (rc) {
+		pr_err("Decompressed payload is not an arm64 Image: %d\n", rc);
+		goto err_free_buf;
+	}
+
+	h = image_buf;
+	image_size = le64_to_cpu(h->image_size);
+	text_offset = le64_to_cpu(h->text_offset);
+
+	/*
+	 * image_load() drops text_offset again, so the Image must fit in
+	 * image_size; its ALIGN() also wraps near ULONG_MAX and would make
+	 * it retry the same memory hole forever.
+	 */
+	if (image_size < isize ||
+	    check_add_overflow(image_size, text_offset, &memsz) ||
+	    memsz > ULONG_MAX - (PAGE_SIZE - 1)) {
+		pr_err("Invalid size in the Image header\n");
+		rc = -EINVAL;
+		goto err_free_buf;
+	}
+
+	kexec_dprintk("Inflated %lu byte payload into %u byte Image\n",
+		      payload_len, isize);
+
+	ldata = kzalloc_obj(*ldata);
+	if (!ldata) {
+		rc = -ENOMEM;
+		goto err_free_buf;
+	}
+
+	/* Hand the decompressed Image to the normal arm64 Image loader. */
+	ret = kexec_image_ops.load(image, image_buf, isize, initrd, initrd_len,
+				   cmdline, cmdline_len);
+	if (IS_ERR(ret)) {
+		rc = PTR_ERR(ret);
+		kfree(ldata);
+		goto err_free_buf;
+	}
+
+	/* image_buf is now a kexec segment; freed in zboot_cleanup(). */
+	ldata->image_buf = image_buf;
+	return ldata;
+
+err_free_buf:
+	vfree(image_buf);
+	return ERR_PTR(rc);
+}
+
+static int zboot_cleanup(void *loader_data)
+{
+	struct arm64_zboot_loader_data *ldata = loader_data;
+
+	if (ldata)
+		vfree(ldata->image_buf);
+
+	return 0;
+}
+
+const struct kexec_file_ops kexec_zboot_ops = {
+	.probe = zboot_probe,
+	.load = zboot_load,
+	.cleanup = zboot_cleanup,
+#ifdef CONFIG_KEXEC_IMAGE_VERIFY_SIG
+	.verify_sig = kexec_kernel_verify_pe_sig,
+#endif
+};
diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
index b7e29e4d4ad0..7c88bfb63e92 100644
--- a/kernel/Kconfig.kexec
+++ b/kernel/Kconfig.kexec
@@ -120,6 +120,20 @@ config KEXEC_BZIMAGE_VERIFY_SIG
 	help
 	  Enable bzImage signature verification support.
 
+config ARCH_SUPPORTS_KEXEC_ZBOOT
+	bool
+
+config KEXEC_ZBOOT
+	bool
+	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
+	depends on KEXEC_FILE
+	select CRC32
+	select ZLIB_INFLATE
+	help
+	  Enable loading EFI zboot images with kexec_file_load(). The
+	  signature is verified over the whole PE/COFF wrapper and the
+	  compressed Image it contains is decompressed in the kernel.
+
 config ARCH_SUPPORTS_KEXEC_JUMP
 	bool
 

-- 
Git-155)


