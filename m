Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13167606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AHZWyU5h;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T/MTL9sG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=; b=AHZWyU5hAjwQNp6cNURMLY5mmd
	BH9KhpDF0KyO8QtIWx6xDjyDbx4jaccoZyWhjH8aYkBT+6zVBVYIdj/YakNvkjU0V9uvcIXBi7A+5
	mS7J43q/GWYRcva9E8NvfplQ0hg+wTpD+mgtIQfpLsC3GQXEFzDDvrjoB7kTVMIPxJIgkShqfoh49
	N+joYZdGrbJ7jscSOXjGg/0N6Kv8axd/W+0Rbm07lfKiLFWJHyFn/LtrWRAEsSBikdn9yjem07IBt
	ZAE5fgx2C6wzzEf2EJXHn8SfRDe1kobJI9gUdmR2vz7sJcp9SwZci9rVGRTsvtu7VUKvQygapWWFR
	lcq+NMxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHf-00000008S56-0e8V;
	Tue, 01 Dec 2026 14:56:43 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHc-00000008S27-2zvh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:56:41 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c50e035a2d5so1097368766b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136999; x=1796741799; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=T/MTL9sGJt4rxRmToVVrBtOBmy/lczs8dNd7p6xvusjkzY864i2MvSebdMVzy9o9f6
         PfBy8/IQ02lt1ZTAq1JkSzoh414RzrF/E5uDd8r9JUEbV8xzjFnGUQ7KbFIhWzEkcghE
         aCJGG+N4PJlDpA8luqAmEF/QRbxqPQui0EVobUr7W68Ke2BRF4lvIOpdzERMq1goTAM0
         yXRa5LVIWFkpWJdYvf7MfQ+TkOwO4wrkRh1johASvGZIOdejwnCCwDP4RPn1UBaSgGZK
         VCmTpcwMpUpKCjK76MWAFTAVsZsfWuCI2HkCdnzgKg6QCYI6t4Dxey3Euqvduz7BCP1+
         mzqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136999; x=1796741799;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=drlq6NW5MvWv35gt5aQMt5IOmDZzudVbmbJEPvylh89i+bDYFM/bjlC2X194KHkWHm
         bS+v5puFd0FFeDjCbBKaKQ9ftPe55m748Z9IJKcUV460cmQg/OQhQnlPEQ13HIZrvdfZ
         ZLMXeVBEKNmiH0/ks7icVgSDVJ6RREZzbdSkfnLxk97uilTzBsR6E+/pwueEyySTzO8a
         CMarB3OqHI4NvNXeNx5/sQ2rkssMrNKEYtPXljEahwlAIh62iEE9loyxwT6lDPo1ilO5
         ELP06b358wxh+DecHL6ie9hSrDGAfufKGzjYhb3sPuhKNq12A0wORbwde5kMTsPODiOX
         KCgg==
X-Forwarded-Encrypted: i=1; AL+hErEznAl8R9w/dUcuOrO6CLjnPSqo9o0SjLASWpi1HLNYe92e+IFIpjCOwnLDm2fIv511h8b5WgtrFFmgEUXqlUls@lists.infradead.org
X-Gm-Message-State: APuU4Z/0S0k+hCAEsoGSJosSjv0xlBCHfLZdcWgaKdhK+hrf8EhulHBW
	dXZhE1818OqFXXEU1hinfUJCHw8yegOmVOrzGcBZa4MHGdqB4rOUd+eNdh5KIPkyKtL13h+2A42
	MQw==
X-Received: from ejzh24.prod.google.com ([2002:a17:907:91d8:b0:c50:cd62:3dd0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:b053:20b0:c46:7645:86c
 with SMTP id a640c23a62f3a-c513acaf9dbmr2195638066b.47.1796136998526; Tue, 01
 Dec 2026 06:56:38 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:25 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-3-5aab4a7a7ebc@google.com>
Subject: [PATCH 3/3] arm64: Remove mte_clear_page_tags()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065640_783536_7A78C44E 
X-CRM114-Status: GOOD (  12.81  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the last 2 callers to mte_tag_page().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 1 -
 arch/arm64/kernel/cpufeature.c       | 2 +-
 arch/arm64/kvm/guest.c               | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 0b429f8104f7..8f4a5c1d3b27 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -82,7 +82,6 @@ static __always_inline void mte_clear_folio(struct folio =
*folio)
 	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
 }
=20
-#define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
 	mte_tag_pages(addr, 1, tag);
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index e817d49037a6..b622077135b4 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2288,7 +2288,7 @@ static void cpu_enable_mte(struct arm64_cpu_capabilit=
ies const *cap)
 	 */
 	if (!cleared_zero_page) {
 		cleared_zero_page =3D true;
-		mte_clear_page_tags(lm_alias(empty_zero_page));
+		mte_tag_page(lm_alias(empty_zero_page), 0);
 	}
=20
 	kasan_init_hw_tags_cpu();
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 78020e1abaa8..e7ce89c232e7 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1074,7 +1074,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
=20
 			/* uaccess failed, don't leave stale tags */
 			if (num_tags !=3D MTE_GRANULES_PER_PAGE)
-				mte_clear_page_tags(maddr);
+				mte_tag_page(maddr, 0);
 			if (folio_test_hugetlb(folio))
 				folio_set_hugetlb_mte_tagged(folio);
 			else

--=20
2.56.1.839.g22a8290db9-goog


