Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47792606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 22:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g1jdMutJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELpLdoJQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=; b=g1jdMutJY1tUDxqlTZePTWlu48
	GUguNGQOz610cgYHiwWBqBNiNicNAFrICwrvX+iEDgQqRYgDv0cB2y7P0f75B44gzQIXt5zCwlg07
	CKbLMKen3IfxdlxIFljxEGZy62mskgK3xGo0P7LM2fP8y32fAv/4GrB0PFRooummZOurijY+no5G6
	qhXqPesUuHK/VPHL/clIBhzzRfhC+X9584ix3ncTfXfAxgn53MO7PidNJghvzOX8gcJDo9DG8Dv83
	dmng0aqlyqelbf8i977mSdIymtp5rntgraSVmLOJGg+jG2g2//TUnmv5pZ/gBPShhUUC7BH50O/1B
	R95dGrvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVOW-00000003hLA-0tRa;
	Sat, 12 Dec 2026 22:16:44 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVOU-00000003hKX-0DCB
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 22:16:43 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2820725eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 14:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113800; x=1797718600; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=ELpLdoJQZ8+eIjBFi1jsg/FyblOhAHP9MMJFE1pxWYVRdfVRwWCRKjuIhqGtx47FlQ
         6fya7ONtgE4v7lSG1daU12kXv3k/LY4YCG6f5PExF2CfH0uRsWp3tQDoZNOVhfzlNqX1
         s7Ys4WeRREGtHI6eYq0sj7ZZobrRtT0bdEAp1mFi4IhZtdMYmazbEV0vjvBTH4oohhB8
         Xd5TigRw///MgcuMtYeLnFdGBGzD2OqqCkZYa99xp4HbdcTxYg4EiRhqi/8fFzK8JT3K
         eTD2GXv56dnhDi5S1XkMm1A7CnMk3VA0P8xdiqb9s26BxOGX6uuOCtSVdZl7BiCOAiBG
         DaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113800; x=1797718600;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=q1LpC38g6J3MCULEOm3gD34MNRJmWrQvLEoDDNuvmsnUxW6CPzZBhEaJJVZYjHo9VA
         namSUHiMIUwvllFXYaT08HKXbpy4TbTTqSKFAQnJuY6bhUVHY1//WZo3oqGf0fsMae72
         2gAxQvIdFX409b7oTtwA5Hn5Y/Ny6t7OjODmNN/09moKBrAfwafGF/L8Y6OLmIVxpOFY
         nFeu6nQj4ry96DAOVOQNVBefj8RGKZLTD8FF/JOtj8BS+GpB4t+CpgMYiklVZd2WS/3K
         d8ZkTeY7lXlaHAb0BjyvXi0XnGMlhH5AxcEy66oYRAVlC3AhJh99cnkO0rGkEhFByjvt
         udww==
X-Forwarded-Encrypted: i=1; AL+hErEJfrSfJzK2q9VZ22cdjnrEMd5MYvlulZDMdn89JE7PXUfjOlAh1TL27Y3qtJDtYP5MiueV1Gg9RylShDkCIlQV@lists.infradead.org
X-Gm-Message-State: AB4q+uFzDvL5SENRz+s92U6WS+67oozsle1coEB7hV2zT55C6Co/3SWF
	eVy7n6P4QqUiCXu/wZjLRF3tzQPRnmqt0p1rRq+bl7LBowT12tbvSRxd73Jg0XIjbIIpfJcMprv
	hEFpRkRaJGYRivqK8KXOgNg==
X-Received: from dybun13.prod.google.com ([2002:a05:7300:f3cd:b0:383:9b3f:7909])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr3109680eec.10.1797113800182;
 Sat, 12 Dec 2026 14:16:40 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:36 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221636.2988785-1-nilayvaish@google.com>
Subject: [PATCH] KVM: arm64: Avoid page_mte_tagged() on hugetlb pages in MTE_COPY_TAGS
From: Nilay Vaish <nilayvaish@google.com>
To: maz@kernel.org, oupton@kernel.org, catalin.marinas@arm.com
Cc: fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, 
	suzuki.poulose@arm.com, yuzenghui@huawei.com, will@kernel.org, 
	mark.rutland@arm.com, yang@os.amperecomputing.com, david@kernel.org, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_141642_087604_FB179E01 
X-CRM114-Status: GOOD (  12.53  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When KVM_ARM_MTE_COPY_TAGS reads tags from the guest,
kvm_vm_ioctl_mte_copy_tags() first tests a hugetlb folio with
folio_test_hugetlb_mte_tagged() and, if the folio is not tagged, falls
through to page_mte_tagged(). That helper is not meant for hugetlb
pages and warns on them when CONFIG_DEBUG_VM is enabled. The tags
returned are still correct: the per-page flag is not set either, so
zeros are copied out.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on,virtualization=on) by reading the tags of
a memslot backed by an untagged 2 MiB hugetlb page: before the change
the warning fires; after it there is none. The tags read from tagged
and untagged hugetlb and base pages are the same before and after.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kvm/guest.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index ba4570c52a91..941d40bc20f6 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1045,9 +1045,14 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 		maddr = page_address(page);
 
 		if (!write) {
-			if ((folio_test_hugetlb(folio) &&
-			     folio_test_hugetlb_mte_tagged(folio)) ||
-			     page_mte_tagged(page))
+			bool tagged;
+
+			if (folio_test_hugetlb(folio))
+				tagged = folio_test_hugetlb_mte_tagged(folio);
+			else
+				tagged = page_mte_tagged(page);
+
+			if (tagged)
 				num_tags = mte_copy_tags_to_user(tags, maddr,
 							MTE_GRANULES_PER_PAGE);
 			else

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


