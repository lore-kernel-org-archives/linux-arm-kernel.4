Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27DC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AP4Qvxd5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHxqRNwF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LMoowXTXujHzslQDeBcELEm8wgK7hwDMCQ6nB7BuVvI=; b=AP4Qvxd5e3EWUjIrHbam11QFXE
	mUzAcnWx5SFs1ZG+2ByEoveYYppVDUYNB/FOBcxeNj5r+H2v3spGi1B1rJpDx4Kl1KSJuDQxd3tyZ
	380WyAqsw/F+zCZeX1uDq+m+7Iw7sdv6wmI2i8Hmv2iLuShkSAbtsph2CISfyQnfbKsnia5QoCJxp
	1xbAUpSdaWeeAZIsi1jG5iTVCLWckYAnKeL+ZCUuIbN31HDtx606CtQ/eRnoUe/pWqQx+AC2hhoLg
	FkJa+/cmv2u8jZ3eLY/TT/s9i9n474SZ8WxZV6NkOF+P2VOQwRur+jLaX7lILdAqawrtf5HqdQ8Ze
	Eh4sFm3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQ31-00000003KCA-257Z;
	Sat, 12 Dec 2026 16:34:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQ2z-00000003KC3-0dk5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 16:34:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 248F960DFD;
	Sat, 12 Dec 2026 16:34:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797093247;
	b=k0OMAMTAGiI9zNglir6htmZDcbnnm6NB8NafUIkxh+X516FcjB9Mes2M9ZEN9RnWSXqd
	 ClXAMfr9kdT511Ykl2Lm4MjUCdK2ow6q3XnzraEiELZVUT0pckUujUB7CmDA9ds6Ko/6O
	 CYznLoHh4o+UpLrwXFxtC8zTwVU9H3oxVa5bxXqtAnPsifs2daNRmDdjaQPYj1dMS76x3
	 oC2yKwmoqN3l2spJrp2bSXTf9a+nHxmJDhew2GzAUHoA+Sala19N9JzmMl5G2SIvKxmP2
	 LLd+x9u8z35xWgQdntBgI5JRAgaMpahh/WqPoMVPAkfgYemCHnaYEkrVz97dDfxXs1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093247;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LMoowXTXujHzslQDeBcELEm8wgK7hwDMCQ6nB7BuVvI=;
	b=tSu8uFxana20rcIfbo9AqoWsXcL7xSVEDn1dGMQONFmSO4hgsQPomI5VdsrpUKXGoJX4
	 QRK62di7rR8+k1vud0OtYmOWzxfeREZ6d/4H5zLkMogWvGJbkG1yKDtmKAUuS0ejvqbPs
	 crN2E8JF2ZpqGl9VWXSdNOccW8NsLwbbwt+aRHPZDDEpmr0YMs47xC/EEghQCYKqLHSDN
	 qXWdJfZUb2/b/ru9KO2kfqcaw0r/PA+0t7g0DziM98HSQi3B+so6fbFB9Enzl3DYilvkh
	 c0aXMf3s0hOeSddyDrRJrDlku7w+LcoC0TIs1zpf4ht2nDKBKDsqv7GnnXmHA7n5/2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 659621F00936;
	Sat, 12 Dec 2026 16:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093247;
	bh=LMoowXTXujHzslQDeBcELEm8wgK7hwDMCQ6nB7BuVvI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WHxqRNwFaPFD0B2yeBlVa1hq/4NN7+s41YNZxNFx2e+29YMdQoQnf7RWsSM24lT8U
	 dWYU8xHtBps2LXkAM3P9nKxDnxk//Yiy8dZhxyLBikVsCId469HBOO7Oj17QQd7jjb
	 o6LJAxRZ9dP2lubgEmxBx8/3Ua3jhg7UreZXoMXmHNSMSP3b14Y9kxnS2JZDV9QCIs
	 nj/cUFI0poYjFBaFatV0EM7/UsijCXBXW4BDQa1+Zxx0hKDrPOLIgVjuB3rgCpF0ia
	 ku6lG7dceJ0AuyLDP/J4vpJGnUJIjrxRoMjuryio3T5SrGt/pwwbho+zDGbmn8Tn6n
	 VvFqJ66202xEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB7C152F7A;
	Sat, 12 Dec 2026 16:34:06 +0000 (UTC)
From: Kaan ILGIN via B4 Relay <devnull+kaanbusiness03.protonmail.com@kernel.org>
Date: Sat, 12 Dec 2026 19:33:58 +0300
Subject: [PATCH] KVM: arm64: Fix kernel-doc name for
 kvm_pgtable_stage2_flush()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-fix-kvm-pgtable-kdoc-v1-1-567b4f57cc6a@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23EJ6KOpXooOP1RZ7oSGB9O9Jx
 4GZKZAoMiWYmgKRMic+jwqibcCs6vCEbCuD7GQvpJDo+MGQd7z8rfRGGOxp0Grr3DAqbVQPNb0
 iVe/fzsv7fhDvcaNmAAAA
X-Change-ID: 20261212-fix-kvm-pgtable-kdoc-dbdff79abca6
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Gavin Shan <gshan@redhat.com>, 
 Quentin Perret <qperret@google.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Kaan ILGIN <kaanbusiness03@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797093246; l=1635;
 i=kaanbusiness03@protonmail.com; s=20261212; h=from:subject:message-id;
 bh=MG5MYuCon4lX72Ryqiq5HAtpTcm2EjZhPHgmX3bcQvQ=;
 b=OvyvcRZr3nwDUdWy3d4ePQpzN6KhhHbMgteG4tGp314+jjJJ1Y6v8MxVv0l8XsLAAmhSG9ruZ
 1qkJ0yj+RSZAbHT5+mpGgtksyxRAw38wQO7DqOAXs1LYYd5TPRn8qUK
X-Developer-Key: i=kaanbusiness03@protonmail.com; a=ed25519;
 pk=NHMGNZtXSnIQvzAIImDOo6XPrVDzVfPJzAEqTXSSEt8=
X-Endpoint-Received: by B4 Relay for kaanbusiness03@protonmail.com/20261212
 with auth_id=1856
X-Original-From: Kaan ILGIN <kaanbusiness03@protonmail.com>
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
Reply-To: kaanbusiness03@protonmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kaan ILGIN <kaanbusiness03@protonmail.com>

The kernel-doc comment for kvm_pgtable_stage2_flush() mistakenly uses
kvm_pgtable_stage2_flush_range(), causing a kernel-doc warning:

  arch/arm64/include/asm/kvm_pgtable.h:816 expecting prototype for
  kvm_pgtable_stage2_flush_range(). Prototype was for
  kvm_pgtable_stage2_flush() instead

Update the kernel-doc comment to match the function name.

Fixes: 93c66b40d728 ("KVM: arm64: Add support for stage-2 cache flushing in generic page-table")
Signed-off-by: Kaan ILGIN <kaanbusiness03@protonmail.com>
---
 arch/arm64/include/asm/kvm_pgtable.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/asm/kvm_pgtable.h
index 6d6ed8596847..53c76e1fa487 100644
--- a/arch/arm64/include/asm/kvm_pgtable.h
+++ b/arch/arm64/include/asm/kvm_pgtable.h
@@ -802,9 +802,9 @@ int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
 				   enum kvm_pgtable_walk_flags flags);
 
 /**
- * kvm_pgtable_stage2_flush_range() - Clean and invalidate data cache to Point
- * 				      of Coherency for guest stage-2 address
- *				      range.
+ * kvm_pgtable_stage2_flush() - Clean and invalidate data cache to Point
+ *				of Coherency for guest stage-2 address
+ *				range.
  * @pgt:	Page-table structure initialised by kvm_pgtable_stage2_init*().
  * @addr:	Intermediate physical address from which to flush.
  * @size:	Size of the range.

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261212-fix-kvm-pgtable-kdoc-dbdff79abca6

Best regards,
-- 
Kaan ILGIN <kaanbusiness03@protonmail.com>



