Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18797606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9BhVOVS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qy6I/6Wb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=; b=y9BhVOVS0Yw1/u
	L8sv5Q8Cw9v4Ep1EfsHfAsEb/rjhwFGrSsWbPDkd1AUb5452AGfhkhbMsFq6MzWXHRkXaOV/uYu/j
	Kb6lI5969zPinoPuLhmwSKYsZg6e5psIIqwsPQHfsDihrfgWtBmL08okRGN2uxQYKfYx7AJar8VBh
	C5U6dYq0yFVgdOCj2+yBmpHFSqxheR18BpbHyc1RML03aBL3pGU4CO8pOTGXs0ZX8t9OnHvkHJQ3n
	Y1lMpJpL0US/oivg4/dMIBx1Nxh68P5YOxr8puKixLONBDaMbf1ePZokRw6CIySleMVN7ZVmwvz0r
	mC31hL0R3cE70h2O/fyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh3X-0000000AvLO-3OjX;
	Wed, 02 Dec 2026 09:55:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh3X-0000000AvKR-03cP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:55:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5111942B5E;
	Wed,  2 Dec 2026 09:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2185F1F0092B;
	Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205318;
	bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qy6I/6Wb5Xp5I1eQlKaMv77qoQkRyj7+UsnXpbMpy6sthJyZb0JnF8S/duIH3xIRb
	 EReqOhGIeBiXZ3jQ6HrKMPu+xLXPvcUPp34tJ8wXcxX9pQ1EDA0BUNsz6Whb7N54h+
	 x5srZE8N2Loz96mOV3/iM1ox3ku67JuM9u/er+qDpcLVVCuZNRWJ4fTOhbuugEp8+g
	 9U5Zdqfnl2hrUFTjKSVzS8YzOd7rFTAYPk9x83JM6RCQZic9zGH3i0K82f4Ssf+jeY
	 g614bUAPjnfxBQAu4cMAOOyQj3+o3mW/uXbbH5OUj7MyleM+w+3Pv4kfLPUkuA1Ks+
	 Ui1vbNvEd5MyA==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v11 01/23] MAINTAINERS: Add CoCo memory sharing and encryption entry
Date: Wed,  2 Dec 2026 15:24:24 +0530
Message-ID: <20261202095446.2029567-2-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

include/linux/cc_platform.h and include/linux/mem_encrypt.h do not have
a specific MAINTAINERS entry. Add a CoCo memory sharing and encryption
entry and list both linux-coco and linux-mm for these common interfaces.

The following patch introduces the CoCo shared-memory allocator and adds
its files to this entry, keeping the related interfaces together. For
now, use the same maintainers and reviewer as the TSM entry.

Leave include/linux/set_memory.h out because most of that header covers
page permissions and cacheability.

Link: https://lore.kernel.org/r/awQgDYK2Bq0QGpNU@arm.com
Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3ed1991cac46..4cadc468d28d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6754,6 +6754,17 @@ S:	Orphan
 W:	http://accessrunner.sourceforge.net/
 F:	drivers/usb/atm/cxacru.c
 
+CONFIDENTIAL COMPUTING MEMORY SHARING AND ENCRYPTION
+M:	Alexey Kardashevskiy <aik@amd.com>
+M:	Aneesh Kumar K.V <aneesh.kumar@kernel.org>
+M:	Jason Gunthorpe <jgg@nvidia.com>
+R:	Lukas Wunner <lukas@wunner.de>
+L:	linux-coco@lists.linux.dev
+L:	linux-mm@kvack.org
+S:	Maintained
+F:	include/linux/cc_platform.h
+F:	include/linux/mem_encrypt.h
+
 CONFIDENTIAL COMPUTING THREAT MODEL FOR X86 VIRTUALIZATION (SNP/TDX)
 M:	Elena Reshetova <elena.reshetova@intel.com>
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
-- 
2.43.0


