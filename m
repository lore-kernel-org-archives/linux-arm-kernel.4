Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A6A606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 11:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eq25C6By;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HJc8qoGu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=; b=Eq25C6ByCkIcQC
	OnzGEmMc3dZ8w8uJYHaQpDPpHgiqklAevhjBn6ot1kkNmKJkGhdoJQ0UCJseLzy3a/6/9pble4HqM
	FgnLkMjpphMc3kvaZ1bH6NwgUJVcQ2ZKGbM4MT0y8oWxLIE7+POwLQkAEYIcnltmF8IguJnUgZlOc
	X2VtL6EAY0VT/65EfySMRdjmsawcjLQJRGXw40mkeAiiuvGNJzRrXM07jfliTK9sF2nfnQG/6kKFx
	jQxC1yud27Rnaj/tnA6zRgevv2Y+YDvCvD7h8TPZgMcc+aUp6IyVF6uUxA7W3JGjgkLV1NB2CJ7ia
	vmwFHMYQkAeSpj92VtHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdFJ-00000001uQi-10a2;
	Sun, 29 Nov 2026 11:39:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDm-00000001tZn-00n7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 11:37:31 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so89791225e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 03:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952248; x=1796557048; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=HJc8qoGuo2nUpnFyIv4mECubtX5lH4lVT80pyhKRlDTsiI91l9XDY0IvliEQaQ8Egy
         +eh6tpdPC7NxIhvXcsOK6bBRKG5Lo7I1de47d76gpkt4l9Vc8s8YZB41mwKk/GQi8BD4
         10RZeCi4c2se7Pr6rOSKZ8w0K0p/B48SjSgbFciExhsevfWYeOG9C82B3ODFXbv2zzPX
         cnLUDmeZItDxvJXC6NTGLgjX08Lh12YkqrfzZ08vBrkJ4C02RlemHDp6mvfELeawUbjf
         R4vy1AIKg2i6IyeHGXeawQhMoZ8gKs1kaEKoryJxATZqsGpEZsJ7FYars2kxyRODtxhf
         b/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952248; x=1796557048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=LjOzKtV82PF+RDRQ1OnB+g0Pk4gpFWPAhZ13GNFZnZgSzOOYCi6iYBPNC07rt86dyA
         4UQmF0STVJ4ujNkkGWS8NfRT3s5k9OonrkjWcW9HejF8yGqImdYpVp6Ma9fKZ5agTiQA
         Gw4TMg8AdBw21svVVIMB59O3rMnMai9K4HscvyfNBZxOJqluzrRW885/eD05+mafNVVp
         L1Ufk/wl9NuV6Cmj6kfMMG3qymX9a72JQwJKWoljp9daK3HiT4xQbAbv4TGUnoxlOi5o
         Ez28vG1e0Dq+1U8EIySjgfKbQtdEm+ZA3D2fErByzC4O/HOny5hKIKqYGkWHPCE49l16
         mYcw==
X-Gm-Message-State: APuU4Z+lV8TihHR7yiNEvkQ7quEAJkQ4UEXJZuyNGgClJiRGVm8O9TNX
	XMkog3w/xoQFNeCehPwyi3d/Y8quOjMvDy547l7WLqNF66T00aXK9hoM7UtbGJajja8=
X-Gm-Gg: AZFdTZeAzDlWXcJDnZGVMXwxbAD6FYOTKehKxjMu9eNox/ek6h4Wqo00MNqzyh4AzL2
	yfT+xuXCDJfZt3UDoJ6Q6ENmRvh/bxQ7ofzsRKmCMf/Kj2hxv1E1VS2byOBFDYOcW+chTMWV3Pd
	nzfXqicBsBO5iAyqyShQVGaTYeS/srVLBTVEAKpNDosH27QN0bB2Q5zBVgf318UfDAnRtuMHIMx
	xy8BIHQ7Ces8o3B75kuKEpbuLG5DdV9lvQ/N99Av+Fe+6hmpDOBECoYVHLrY9x1oj2e2Ov2KFmd
	9nI9FjD5tiO8rPNTDdkZSxK77ZfY1wN9VzbBGmBtxF0j6ZzaowEeU5v5TWEym/z4gjogNtVYa4f
	IFmFPUNVt8q0eerMQ72L/N/5BZ576q8msCsqN7KgzaDRbTe1/Pw3K3OOXzl+pIDaMfvZTvgHghi
	SDjQW3SDURiSqDlTSugEtGU4vObQVwEuojdodHD2OM53pvdCXdFLlCs3rNyTHZLOt8JKMKsdgXt
	sfME9NBOQwlmkzCmYcj6t21iUJmg4+4vMT/kMNRBrFPepotP+Zzg9qeQKVk4Vfo4B5dxcG3rzFu
	TLatJxArylfkKfbNNpchCBhM11+fyj+p0LcKQJjPKfG5SGVRgxGEwsCvFVb8IdZjLzNjFNGn9DJ
	0o2oKcDuAihIMkLE/B8OfNVEn2gEfgpIn48TJZ+P94DN+dy7XVA==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr633843655e9.31.1795952247989;
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:44 +0100
Subject: [PATCH v4 11/14] accel/thames: Install memory mappings populated
 and dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-11-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_033730_079795_FCD172B4 
X-CRM114-Status: GOOD (  17.19  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GEM shmem helper maps by page fault, one at each page's first touch
and another at its first write, which its write-notify needs. The driver
installs the pages of a page-backed buffer itself with
remap_pfn_range(), writable and dirty: the A53 in the J722S has no
hardware dirty-bit management, so a clean page would still fault on its
first write. Contiguous buffers keep the GEM DMA helper's mapping.

This saves those faults in the first invoke of a model.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Install only the pages of page-backed buffers; contiguous buffers keep
  the GEM DMA helper's mapping.
---
 drivers/accel/thames/thames_gem.c | 48 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index 3c2846bb5297..930444a732e7 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -834,6 +834,50 @@ static void thames_gem_shmem_bo_free(struct drm_gem_object *obj)
 	drm_gem_shmem_free(&bo->shmem);
 }
 
+/*
+ * Every page installed now, dirty and writable: they are pinned for the
+ * object's life, and the helper would take two faults on each.
+ */
+static int thames_gem_shmem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct thames_gem_object *bo = to_thames_bo(obj);
+	unsigned long addr = vma->vm_start;
+	struct scatterlist *sg;
+	pgprot_t prot;
+	unsigned int i;
+	int ret;
+
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
+	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
+
+	prot = vm_get_page_prot(vma->vm_flags);
+	if (vma->vm_flags & VM_WRITE)
+		prot = pte_pgprot(pte_mkdirty(pte_mkwrite_novma(pfn_pte(0, prot))));
+	vma->vm_page_prot = prot;
+
+	for_each_sgtable_sg(bo->shmem.sgt, sg, i) {
+		unsigned long len = min_t(unsigned long, sg->length, vma->vm_end - addr);
+
+		ret = remap_pfn_range(vma, addr, page_to_pfn(sg_page(sg)), len, prot);
+		if (ret)
+			return ret;
+
+		addr += len;
+		if (addr == vma->vm_end)
+			break;
+	}
+
+	return 0;
+}
+
+/* Only the GEM reference: the pages are pinned for the object's life. */
+static const struct vm_operations_struct thames_gem_shmem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
 static const struct drm_gem_object_funcs thames_gem_funcs = {
 	.free = thames_gem_bo_free,
 	.close = thames_gem_close,
@@ -853,8 +897,8 @@ static const struct drm_gem_object_funcs thames_gem_shmem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
-	.vm_ops = &drm_gem_shmem_vm_ops,
+	.mmap = thames_gem_shmem_mmap,
+	.vm_ops = &thames_gem_shmem_vm_ops,
 };
 
 int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file *file)

-- 
2.54.0


