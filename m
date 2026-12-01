Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361C8606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1Oa6p+m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZV/Ev+3E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1YSOcyPav8YpaHePMalUSx1OWVXI+ju2RyUSccIXWw=; b=Z1Oa6p+mP9+bd5qqpUNOp+0uVg
	TJUnjoSSRzQVWZ82ZQBnKEzLQzW2eJzntSp/TtbrgpgPDuurMmWWspryY/R3iYUbaLh843mksBnoY
	rsKRJnbabjq1yZYtgsOUe1UtW3Ua6FUeOTdsohNoLCbv/BWW9CtQ29cStGAKQAqLDgQ1/1k3UslcW
	6n4ctlYWrIUYQCElfNkaKGiY2OYjQ7wBf9blOKhxOkv8E9FfosecZwQtZgX4I2btVmeuAkKmbkkk+
	tihfaMSR4vzcOUQCYtPJIplqafOzFsTGCmKnud60GdYL9GSXk1Fpfli//8cnvu4b+yfGSKWmrBOaF
	OcRpqM2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFt-000000070zJ-0LR2;
	Tue, 01 Dec 2026 08:30:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFp-000000070yP-1rx7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:30:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C98E442C0;
	Tue,  1 Dec 2026 08:30:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113824;
	b=xa5EgIywq/x7RxAHD/f9lcrEgDx7fVM+jVFHjCgUHLIMw5nv2Z6Z3MPE4QlH+/tASaMG
	 aUTxBM6qNFFzqbCpSHDei33qxekC0UAQDSNoAFSOy/3sHt+7zwkXdxqbhrpjSPQo+RADo
	 LXVlg/7IEsKn39byFERSn5efq24wNAMAd99RXzdp0UjI7jHgWZ9Jx2wxC0oIZpIIcABbJ
	 3wvcKB8Zr5s3ZnlpLiXHnARAZEZQZC5ZP1J/RmdLzB1bEezX5CVVZ0FETMG3KBuGUc1m/
	 T9z+DSP10O31dU/MAYZtI55D3cVxeXCF/go6TCH4HvFpl3oaZCuQGI++wd/uCYTaQow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113824;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q1YSOcyPav8YpaHePMalUSx1OWVXI+ju2RyUSccIXWw=;
	b=YHSsqOt7ss/Dj6cVu+owvrjihJ2q3DjNVyJTb209wHnGzNxUM+t4hJ/yrY4F9l00qKeM
	 15IXt+Gh3KDixP/O+AOllMcF5SckAkSDCmdI+3OxKBrhCvhVpq8PP0tY8Ognc3d+6gPKn
	 Azufy6FJxt5Tmnlc+zmIioWFjH0TQKpdJJvBtZphF+9d+pn6V7wzFsovcfj6KqpqCVu9Q
	 gK2qnD6r+uQye7Lbn3KqUEUyhygAi1eB62YjChWX/9fooFVFOLJe+g4oMJwhFLq9BGiiU
	 WrNRsPRX2HVbx6Oz5Uumk7tTsKPS0DrepSwRMLaWRF3fia7hEIvYTJJT6EafwoMaIew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81E0A1F00898;
	Tue,  1 Dec 2026 08:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113824;
	bh=Q1YSOcyPav8YpaHePMalUSx1OWVXI+ju2RyUSccIXWw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZV/Ev+3EBfn5rbQYkEvR4d40422SRDq3AW77TKgSU5YJRoH6IjTTwrd3M/hyekHyC
	 aEBKUNQgPrspwPCUYWVl2GRlJaVj4O4STJhN/2BV+eUfdgVNKZCpXtg2/9dfZ8yX7q
	 Uni96NEpyRqt5xb7a9ZY/3C+8dsf9kQ6QNd5iFfVprB7IF+hs9EZoBaNSTQKuFKpc3
	 80JIF5oQYbD2zBmnrthQko7+xkgAIFTikn3fP4ja8tX+LsPnTo/U8SKWWRvINQXa0W
	 QRpX3cW8yPKg9DNkPFnFNdKe9QIVNddEWjT0IEjB9QpW0JMde3EOQvRfvR91Ycf4S9
	 nWBBPhAC+OuiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DC034EC6F;
	Tue,  1 Dec 2026 08:30:14 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:30:11 +0000
Subject: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Christoffer Dall <christoffer.dall@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113813; l=2104;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=be5TfSDZpCG7mo6o9M/ZFcgh3pZYxjgqFpaD4tyos18=;
 b=mRD2NOdvGGo0GEIoV5ogmRZeAG2QRY90F06IylhY2+gtD1mfC5TLV9e+Ld20ryXxDCN6Zxn1S
 B8UWsiAV/MjA0ZOsAUw4kZ/jYCciNk2FWfzOVLi3JHOyYb3msEnr6Yi
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: raffaele.tranfaglia@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
index field: registering the first region with index 256 must fail with
-EINVAL, and reading the characteristics of the non-existent region 256
must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
both cases.

Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5a30f3cb039b..5752ddedbaf8 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -274,6 +274,13 @@ static void subtest_v3_redist_regions(struct vm_gic *v)
 	TEST_ASSERT(ret && errno == EINVAL,
 		    "attempt to register the first rdist region with index != 0");
 
+	/* The index field is 12 bits wide: 256 must not alias index 0. */
+	addr = REDIST_REGION_ATTR_ADDR(2, 0x200000, 0, 256);
+	ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+				    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+	TEST_ASSERT(ret && errno == EINVAL,
+		    "attempt to register the first rdist region with index 256");
+
 	addr = REDIST_REGION_ATTR_ADDR(2, 0x201000, 0, 1);
 	ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
 				    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
@@ -346,6 +353,12 @@ static void subtest_v3_redist_regions(struct vm_gic *v)
 				    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
 	TEST_ASSERT(ret && errno == ENOENT, "read characteristics of non existing region");
 
+	addr = REDIST_REGION_ATTR_ADDR(0, 0, 0, 256);
+	ret = __kvm_device_attr_get(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+				    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+	TEST_ASSERT(ret && errno == ENOENT,
+		    "read characteristics of non existing region #256");
+
 	addr = 0x260000;
 	kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
 			    KVM_VGIC_V3_ADDR_TYPE_DIST, &addr);

-- 
2.56.0



