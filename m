Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14502606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwD2KLLa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHzfrUL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=; b=hwD2KLLaZfRwFE6Ylqa6IURvGp
	o8DRRNsbAPT1LJFgu1ZwaQWe6CnQ4FzrVjdiun2fNlmLC837sAastsUQvMELzWVr1JuNxc2RdNmqH
	HxLXXmVFm4ZqDVrR1IOAfgKTXjAeIXWjMtn0+LGp6ZO2IowHCZPS0XNhFTmycvcXT2kbJqAlacsMR
	JLABL1v5P1Fq13UJSZPtCQ+nwvtlT068l4uBULUqBIRifLF7aTp4z0FBu9UeF89aln/4p+jKPiZLS
	k4cRH1Oh3PpHHyEtfoyYT/5XX7Bbx4r8n5P+5+6WnLQL016K1MBo5qisV+rXhD6CPLRpJcvxWxY/Z
	R4xNXogw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie8j-00000004b1T-13jH;
	Tue, 29 Dec 2026 20:49:49 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie8g-00000004b19-1Jzz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:49:47 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4290966f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577384; x=1799182184; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=;
        b=AHzfrUL4Z5LoiMVQxd1ReelOlW5X5mq8ZzgzY4Fh+XMlgI0/cVDs16goujcaLtu+zg
         M6qWXogJOdzoB7FZYiTRuos4t0mtZHc/jNLJer0N5GSLvtF3GvbuKTyDzMZFKzJZDl72
         6TFcEbH+daEg8taWCyxCO4qv/EJ2NYv5mQ42hTMGDdVsXbQA7SPjvhM8yYc1wfhUaXsk
         rVS6cd1UOPGJRl6Y4jiq2RnsR4eqczZW73X1lVTcpE1TEJoyVH129voiKM9EgUsIRadH
         eEiY/bhhpZ8yxczT526Yjt38qLUzsqyNFm5GEZPzfExz8z90DWg4WNSLTrlWH6aHyR+l
         rnOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577384; x=1799182184;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=;
        b=R6V7k80Qc+i3WC7aD3eDpLvcYDuJPjP5XxIPw4fzw2DyYFPHPCxcZlW1kQfgb3/F2z
         ZRg9iXn8rG5dCCW+xFEhrCSx7z+2Uoo5kdVet13OqS6VKEkDyV6en+sDkHu+d5jpPhux
         9LS/BH+PWqkbEUPNGEaRyDPI3ANrNNwwL22kNfVizFrrjWQfzF7XkQAOZCO7C7lYEWjr
         Uc2eiUt+Yc6DU3OcJUAmSMoc+eUP3jFvdQ38W99+aMU8KgORYzX9TbHcd9cRL2yYVQqt
         hMyDxp8ZHkKiaAytZACrqD6kclEw80Uhbs1dY/SzW/AXE5mXxKmlAXLYfRTzxgKzW96p
         tqAw==
X-Forwarded-Encrypted: i=1; AL+hErF1aYmz5y0QdiA4QiZVRHaUC+ss157gIfVg+G5mj9P0WghG5vVK4BN2Xspjry+HvB010bzUu3T3/QysL3tYToA6@lists.infradead.org
X-Gm-Message-State: AB4q+uFlrNlBxmGu1fNQtxAcRXiKLPp12Qx2wcxmxZvT1vbFIQXBmI5i
	jiEA64stKF0WMZy1kRdh3u1fcdo0xV7ZzB1Z3d85kaArKomj7Tk89sNf
X-Gm-Gg: AZFdTZcC4vb5N7tcMOyMDMueiA98qBDGkAHDex176ZGxIocGbat+TE7LBopB7RsOqpn
	+aFcVwie9AY/UzRea/F0OmKMbeiltoZIkyFitQ4KJwPzk9h29iwIt8bHJXV+yDQZ+j9Fqsu427N
	5LWVau/9TZ04nOeCRSqIX0kVN4hE5XlPlTt2LuDpxCssdhMBgVcD2RwuIqnfGBUS1ytdwmiRted
	dIqR4jyllSunCcH2UZRfKqm7303pxeu3FLgHfxicfX2jcd+UPTqa2pkcodec6m962//OOI13mo5
	ztwsSs28LKvWjpaqF0y2SWDZzF9RTydrHMgINkPO3nx9nOU/zOVFqPJxczFnCdFQah02gPYig52
	vNv1ncdR2hlEUeezT95yxmMeLXttJqhbK5aWbZWhpq7M+Dx+5W7aIvUmh2vOvUpnyZ6n7t/psY1
	kw5BWr3L86wcHbrLUR47Gp+XbMPs8EFhVcb7nuvU8qZsB6TeSkrS9SoM0Mwbw02uZjVie4S0nYx
	l2yb1NaLqpKOutiYakc+OQxEjTNtXBnseiTsrVF32VqNAgUiI0llhHsaAdeNT3Z+iKJ0bNFDuHR
	YhF94Qo94CpSb27IehuG8lxgTSF9KDyloMOLW0B480N4f6vYzwmWaOkYRXKJrxMJmR9ksoN4TRk
	3ON0KIZCxVlPCB9Uynj1J78CqhVWK1rrtSnoBwf1Mx43qt5DaL7XEuJjUfqqo4twfJ4Tibyv/ch
	mEGOQ9K/twp8SbCAlH
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr352004845e9.3.1798577383822;
        Tue, 29 Dec 2026 12:49:43 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm756496475e9.15.2026.12.29.12.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:49:43 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	pavel@kernel.org,
	lenb@kernel.org,
	james.morse@arm.com,
	ardb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] PM: hibernate: arm64: Refuse an image that doesn't fit the memory map
Date: Tue, 29 Dec 2026 21:49:25 +0100
Message-ID: <20261229204925.124019-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_124946_400012_47927DDD 
X-CRM114-Status: GOOD (  24.96  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware may reserve different pages in the boot that restores a
hibernation image than in the boot that created it. On arm64 those pages
are NOMAP and absent from the linear map, but the restore code only checks
the kernel version and the amount of memory. If the image has data for one
of those pages, the final copy in swsusp_arch_resume() faults. At that
point the devices are stopped and exceptions are masked, so the machine
hangs with a black screen.

On a Surface Pro 11 (X1E80100) a 4 MB EFI reserved region moves when a USB
drive is plugged in at power on. An image saved without the drive and
resumed with it had 2 pages out of 788429 inside that region. They held the
EFI memory attributes and memreserve tables of the saved kernel.

Ard Biesheuvel described this case, USB drive included, when arm64
hibernation was being reviewed in 2016 [1]:

  The only thing that does need to happen is validating that the memory
  map still matches our expectations, by comparing the hibernated version
  to the memory map supplied by the current boot.

x86 compares a checksum of the whole e820 table. Here a region can move
without touching any page of the image, so check the pages of the image
instead. Do it in prepare_image(), before loading the data and before
stopping any device. If a page can't be mapped, refuse the image and boot
normally. The saved session is lost, but the machine doesn't hang:

  Image mismatch: memory map (1024 pages in 0x45000000-0x453fffff)
  Failed to load image, recovering.
  resume failed (-1)

Written with the help of an AI coding assistant (Claude).

Link: https://lore.kernel.org/all/CAKv+Gu-3iATexGcGCdqvvWsEya64iMpLKcDhSh-d70MfmV3ZwA@mail.gmail.com/ [1]
Fixes: 82869ac57b5d ("arm64: kernel: Add support for hibernate/suspend-to-disk")
Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
The log above is from QEMU (virt, 512 MB) on master ec4bfec84a86. The boot
that resumes gets a device tree with an extra 4 MB no-map region in memory
that the image uses. Without this patch it hangs after "Suspending
console(s)", 2 of 2 times. With it the image is refused and the machine
boots, 2 of 2 times. With an unchanged memory map the image is restored in
both cases.

On the Surface Pro 11, running 7.4 with other local patches, an earlier
version of this patch with the same check refused the image once and the
machine booted. This version runs there too, but it has not refused any
image: a separate local change keeps the moving region out of the image.
Only one laptop and one USB drive model were tested. On x86 kernel/power/
was only compile-tested.

 arch/arm64/kernel/hibernate.c |  9 +++++++++
 include/linux/suspend.h       |  1 +
 kernel/power/snapshot.c       | 37 +++++++++++++++++++++++++++++++++++
 3 files changed, 47 insertions(+)

diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
index 8c39863d2..1d1f2a903 100644
--- a/arch/arm64/kernel/hibernate.c
+++ b/arch/arm64/kernel/hibernate.c
@@ -344,6 +344,15 @@ static void swsusp_mte_restore_tags(void)
 
 #endif	/* CONFIG_ARM64_MTE */
 
+/*
+ * swsusp_arch_resume() copies the image through a copy of the linear map, which
+ * leaves out what the firmware reserves in this boot (memblock NOMAP).
+ */
+bool arch_hibernation_pfn_mappable(unsigned long pfn)
+{
+	return pfn_is_map_memory(pfn);
+}
+
 int swsusp_arch_suspend(void)
 {
 	int ret = 0;
diff --git a/include/linux/suspend.h b/include/linux/suspend.h
index 10d69f476..1cce4552e 100644
--- a/include/linux/suspend.h
+++ b/include/linux/suspend.h
@@ -402,6 +402,7 @@ int hibernate_resume_nonboot_cpu_disable(void);
 int arch_hibernation_header_save(void *addr, unsigned int max_size);
 int arch_hibernation_header_restore(void *addr);
 bool arch_hibernation_available(void);
+bool arch_hibernation_pfn_mappable(unsigned long pfn);
 
 #else /* CONFIG_HIBERNATION */
 static inline void register_nosave_region(unsigned long b, unsigned long e) {}
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50..18c7e0774 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -2595,6 +2595,39 @@ static inline int last_highmem_page_copied(void) { return 1; }
 static inline void free_highmem_data(void) {}
 #endif /* CONFIG_HIGHMEM */
 
+__weak bool arch_hibernation_pfn_mappable(unsigned long pfn)
+{
+	return true;
+}
+
+/*
+ * The firmware memory map may differ from the one of the hibernated kernel, for
+ * example with a USB drive plugged in at power on. Restoring a page that cannot
+ * be mapped now would fault in the final copy, with no way to report it: refuse
+ * the image instead.
+ */
+static int check_image_pages_mappable(struct memory_bitmap *bm)
+{
+	unsigned long pfn, first = 0, last = 0, bad = 0;
+
+	memory_bm_position_reset(bm);
+	for (pfn = memory_bm_next_pfn(bm); pfn != BM_END_OF_MAP;
+	     pfn = memory_bm_next_pfn(bm)) {
+		if (arch_hibernation_pfn_mappable(pfn))
+			continue;
+		if (!bad++)
+			first = pfn;
+		last = pfn;
+	}
+	memory_bm_position_reset(bm);
+	if (!bad)
+		return 0;
+
+	pr_err("Image mismatch: memory map (%lu pages in %#llx-%#llx)\n", bad,
+	       (u64)PFN_PHYS(first), (u64)PFN_PHYS(last + 1) - 1);
+	return -EPERM;
+}
+
 #define PBES_PER_LINKED_PAGE	(LINKED_PAGE_DATA_SIZE / sizeof(struct pbe))
 
 /**
@@ -2628,6 +2661,10 @@ static int prepare_image(struct memory_bitmap *new_bm, struct memory_bitmap *bm,
 	free_image_page(buffer, PG_UNSAFE_CLEAR);
 	buffer = NULL;
 
+	error = check_image_pages_mappable(bm);
+	if (error)
+		return error;
+
 	nr_highmem = count_highmem_image_pages(bm);
 	mark_unsafe_pages(bm);
 
-- 
2.43.0


