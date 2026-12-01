Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D01606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoE5JZkE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCGXWjtZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=; b=PoE5JZkEj2I/lb0u8NiGGQAubg
	XIm2z4AY71ANBlWh5sA4ATUF0sZykBWh5tzDMt0SBlWslEVlG/8ea4EPVsO65IBNn84hyVr6GgnWK
	jzdlPVoV+2ZMuqxTYTz5CkrYZo2KyDq8kFxFUBa30zdOrf2qYnS5V+drTXzw2qSy0CXzldvHv5T0W
	kQdhoJENABn7Ro02Bs/Zzsdwl+mbwDNFbzyGMvL4JJZH7p/pzhW3IiDBjuxPVNVy/lvR5zUeAyLGm
	2bdN6W1UURhRX2lVzhoSjWejngpDL8Cz75qWb+/jybC/tAewBOM1KqHqBEljSS/xtYTYpraGKRYfl
	X9XHKugQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFl-000000070wb-3yet;
	Tue, 01 Dec 2026 08:30:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFl-000000070vz-13kQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:30:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E027440762;
	Tue,  1 Dec 2026 08:30:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113820;
	b=O/SKciyihZ4IahDZgRfp0ENtHO9f2x+xvsMsi8A9Mbo3LG1rIIXDWb7JxQ+bxCiSPSAs
	 Z+rbuz+XC52HBmhRJkH3EfWJ2ou0ryYMDXVfIXThmSUqowd1hsSWXpWhpeGXy0y57MGt1
	 NB2yJHLOVfGL94iamn3LB/38bUgdzbFAh/hipywxRA2P6iar9JV4Xf3QPktGTpFIzcTVY
	 5V1PFeKoYCQZ/owPaAZxu+NYBb2eg8TwXc0qrywmf3BC/zsc8tuh2zYa32OhuDIdBJ5mz
	 +6wicRGI2F7NVde3ldD+kdEu7Y5I8tonV1W1tpULhrC4WymAUI357WeFNw9F18a9hnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113820;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=;
	b=hDIyl/MkVIMCtfrQFNlaxY73NyhKSJeTbIvKhpJdgLYJOBQNmqy74xWcQsWzngulbK0L
	 +inoHNn1aqbasi/K57sDvetyShu4zGYrl98p9ZNcKXECmxTgGABi2r62whkFpwj8s3mLN
	 NvU068bAs1pDcoRZgeeN5UapQEjp0PbKob7fJqfwcW0qIAL3/tPCscL+sN6p8V3wrI2Bg
	 GnygRqCnZc+s7Yl4wnZ4CW3znkojTAFtfdIyojXKPXC0j8hrVg/6wavuF/24yRtUyUzM7
	 vBybDStd2qP9G9UQJqAov18PKqqPDNgsssO7ATTB8QRi9DvKI6bIR1jhT9olxmODFzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6717B1F00897;
	Tue,  1 Dec 2026 08:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113820;
	bh=7m1vvHcDDhI0gmauJJxt/i3+h6Km1K1H0906QkCwAzk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fCGXWjtZJB2fMuSoMDqxOVOfGCjYRu/2Lq926MhNNFK7rDkRFaMceYVb+53Y8v2NU
	 pAfvb76CUzSeQsxkOP7DlyLEHYpmTyDEupVFGnEJJ9x91punzSBnzLs93ZFMMPeOqP
	 SmlcjHFQE2/EwwPv6xrVEDlhzuEeGh+hZ30I6ZT9x4RA3qFg9k7/6FbR71DriAU39X
	 4UP8Ve1Hse92ezPrgWIUONekxQGdYlvfojfmpTonw0J8N/r/Ywcj4rX28z5kIkB16Y
	 NXEbr0BDuovsGf0UAL6dbLayfbganYdqua1S4sGSeCTzIt+XIPS2jUUhs9PXrosHC6
	 U6IOL2iJ1Ft4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD5284EC69;
	Tue,  1 Dec 2026 08:30:13 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:30:10 +0000
Subject: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113813; l=1492;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=8lf+55TZIm4mW5j3m/ztJlxjqgiOO1p5JvNQ+39uXz0=;
 b=QDiadISJNiFz6M6ieHWJQI5UbZDANcUOu3vkWP4egUOlgya8Hm1uSDJjnzsU8ZfIHwgK9XAV3
 5xHPKG91hW8AwSzj7HxYq4PBOn+mOAfvmt7TBZ8eYgQwr1APLGPEKJd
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

Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
u32 instead of a u8.

The index field of the attribute is 12 bits wide, and the redistributor
region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
Indices from 256 upwards therefore alias indices 0 to 255:

- reading the characteristics of region 256 returns those of region 0
  instead of failing with -ENOENT;
- the first region can be registered with index 256, and is then
  recorded as region 0, although the first region must use index 0;
- region 256 can never be registered, as its index is checked as 0.

This was found by an AI coding assistant during a review of the
KVM/arm64 ioctl paths.

Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 arch/arm64/kvm/vgic/vgic-kvm-device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-kvm-device.c b/arch/arm64/kvm/vgic/vgic-kvm-device.c
index 1c205cb1361f..8bb9508b7a64 100644
--- a/arch/arm64/kvm/vgic/vgic-kvm-device.c
+++ b/arch/arm64/kvm/vgic/vgic-kvm-device.c
@@ -149,7 +149,7 @@ static int kvm_vgic_addr(struct kvm *kvm, struct kvm_device_attr *attr, bool wri
 	case KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION:
 	{
 		struct vgic_redist_region *rdreg;
-		u8 index;
+		u32 index;
 
 		r = vgic_check_type(kvm, KVM_DEV_TYPE_ARM_VGIC_V3);
 		if (r)

-- 
2.56.0



