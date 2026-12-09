Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45992606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fi5QaIrg;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gFPNWNE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=Fi5QaIrg7Ld69R
	h+vRI54isFdImpkwOH9A7NVwvyxs7tgY27H+TyCEfhK+8/zA9y5cZPzxAbxQG8wk1UXHWt3aGhWCw
	rQbs84crA44f2a+WITNn2VWRYyhWNv34RF4RrLwzcKgnGdkq6vIqGTPVbGpC2UjO+FRbf5ztm/FZW
	xo4dp/SHDMIPqcY1fRRHgpx6twGamO45vbAFB0hTfBgCJZLAY8OMdPXW4knQd9vQTr7fsVIkuoqvO
	nf2ZcHaYEtpmMO8Mc6yBsWfleJg4cag7ehGIxVJeQ0J7LGQkwpfolHXKsSaXBzGYlQPXaaZTEpDwD
	j6qf+QE9JBzBHwwe3zRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvz-0000000CV9e-0R5o;
	Wed, 09 Dec 2026 15:50:23 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvv-0000000CV6B-2J3z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=gFPNWNE3hIB0ksp3RqdtrzaUjM8s6qfc8sfQ9XTOjjKQd3mVSb/v670ABLfHvppHPkaeGh
	iIqlCG/hPYk6fyTNR+lgIaqxDF31ScL2k1g58Xuuu5j50YZBFVw5izqlSxF91PAeEj4OM2
	2fO99fzdas2ipPiIoj9fOhSYUViQLP4=
X-MC-Rep: binary re single
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-YqXvaT0DO2SZd3f7xS0-Bw-1; Wed, 9 Dec 2026 15:50:16 +0000
X-MC-Unique: YqXvaT0DO2SZd3f7xS0-Bw-1
X-Mimecast-MFC-AGG-ID: YqXvaT0DO2SZd3f7xS0-Bw_1796831415
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so8625075ad.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:50:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831415; x=1797436215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=rkJQdEadz3gK7N6q1L92L7UbYcZcU1JRnzczUO0r/6t5631qbQMn9ebDiwK0BXj03U
         ecAF4U0YREdrGhzgy/ptuG+rVg9NoNZpN3WpDrMG/GAbkNG+X+DIjHN662hCcL/lt24M
         W4FkSNV1xMGhPVgHTVzeZF1EzalzeEzMy5Rd6BwkxMLrpavRU51LMzZZhE4US5wq0I7w
         aV/6eKaf/IBRvmu/8Q8W0i/ycXldFbewaMZr8nMd4gXqKN4WKpiLA7z0Bbx7JmtiTjfz
         PYLV/FCfw4k63xS3rfpOwL0EktcQf2FbYTqpq0p/nBtN/QqqKPwMyQUdeMrvavffKXux
         CmXg==
X-Gm-Message-State: AB4q+uENrD5VEOyXP9lyUrhii2BT8T3C3/0OO3bmpIw8fGuU2LzjPGxA
	rEK0j2rqCsKHUrWzH2hpkMwySPgXHEK8egp7iM0zo21OostWpLqMy+inpMhptB6RgAGI7YGAUmB
	m9eooXLYUXxNEmt9E6G8rsWbFBWfTgkMIWlAKMuVBIP5qBKvFb4bRhWpA5GY/brZgbBVU2YEe5K
	yL
X-Gm-Gg: AZFdTZc2DRFBI3ooemMxxsh4A4I1Yw/2QX7rcjRs7kdLV9JwhjzeBodqD/+reAtcqhg
	8C5pjDauEPO6xlxQJjLUe53squjy0YL4Gwit5+LEcDR6qpx85ZWK/eR+LfRS09CDAYSKjXUQF7h
	VG13vQVFw9YzoL+WxqSXKdRnG3ZtXfZEzD6JftGjMU+xbQ8txFpR/VD78TyYv3vBN405nZEg+Vj
	xoMNv2UN4ynmO5B8EZ6kvXVhLb8PaGz+ldvyj11LTnKEv+aSGFrCHYbWcWyfw/kO0lkiDTCL9Tn
	ZVSHvWdH4oF7m6kZ+JoQ42FLme/HcKiZxTXrHcKfyw9HMUyuT4tOMBYYwxUGrh/VAZxB7RFS7xr
	HSrs00pEY7DAUKLk0UAqp9zeLMUYSGffloO46yURgvJVasIsDM/4dQ1X5zIg4EH5exj/GzHztxQ
	==
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744535ad.41.1796831415170;
        Wed, 09 Dec 2026 07:50:15 -0800 (PST)
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744185ad.41.1796831414717;
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:48 +0530
Subject: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Abedn3yZA1suPFEhhwR_4j33r4_gZ1gPcHAnxjwIeaI_1796831415
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075020_511210_7D11D391 
X-CRM114-Status: GOOD (  11.47  )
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

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)


