Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD82606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=buJslBQM;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ABpP4Pz/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wksYw1nWKHZuhG8lQrQ+JCc7QXWkWszKjC0D6R67R6w=; b=buJslBQMOJ31kw
	p9sD7xHWSQCFFRXjBTslFfS9J910fvH0gQkLEEP3ZwVL5yeRgSMMaOyQhRh8Bh5rmhc+sMTk2imjK
	tqN0d/SuvT+jO69KjHvALypx0RX7NRIY+JJbkeXPAv2Mxns3Z3t0llN1sRAZMfNirknUjUPDjrtB/
	2CDu7T8wiHa1SNnrjTImLDn99BhRt672n1JHlmRhr2YdnsA5N8ScoaISagn9w50fMB0MkrQkHfsPs
	zJwzQ7vpLZXusd4CibfxABCetdFo325eFEJ/r5Vfd3CXtjJKMmm8QD44zE5dtLaqweK7ota/BpNn3
	dEVGl7Opk5mDDqKluXqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXMv-00000005TOA-0tUZ;
	Mon, 07 Dec 2026 11:58:57 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXM7-00000005Rj5-0GDD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:58:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644684; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wksYw1nWKHZuhG8lQrQ+JCc7QXWkWszKjC0D6R67R6w=;
	b=ABpP4Pz/jDSa0iShWEaM6hDTAdnBVTMUsUUhQ5WNAXck1DxsjEvG/z/5FJtNQkgnw6aEhu0P2NVOJjO1q9N40lmuRkg9zbi4MxXgXY0X1SjUf2L0QqJ3J0M5K+d98qHAAIoQGSWdeQ0F3u0mbXzlTQ7KHX99Rd0ShecjW0dmkVY=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R671e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuLF_1796644679;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuLF_1796644679 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:58:00 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 28/33] drm/panthor: switch to iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:46 +0800
Message-ID: <20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_035807_294777_00E6BDDF 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migrate panthor_mmu to use ops->iova_to_phys_length(ops, iova, iova,
NULL) instead of the deprecated ops->iova_to_phys. Only the translation
is needed to probe whether a page is still mapped while walking a
sparsely unmapped region, so pass NULL as mapped_length to skip the
length accumulation.

The failure indication changed from a zero return to PHYS_ADDR_MAX, the
loop condition is updated accordingly. The two loop predicates are pure
and side effect free, so they are reordered to keep the multi line
condition within the 80 column limit.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/gpu/drm/panthor/panthor_mmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 86d0b8f9e7d7..c434e3bf89da 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -944,8 +944,11 @@ static void panthor_vm_unmap_pages(struct panthor_vm *vm, u64 iova, u64 size)
 			 * are out-of-sync. This is not supposed to happen, hence the
 			 * above WARN_ON().
 			 */
-			while (!ops->iova_to_phys(ops, iova + unmapped_sz) &&
-			       unmapped_sz < pgsize * pgcount)
+			while (unmapped_sz < pgsize * pgcount &&
+			       ops->iova_to_phys_length(ops,
+						       iova + unmapped_sz,
+						       iova + unmapped_sz,
+						       NULL) == PHYS_ADDR_MAX)
 				unmapped_sz += SZ_4K;
 
 			/* We're passed the point where we can try to fix things,
-- 
2.43.7


