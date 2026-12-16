Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86899606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sg3eo61O;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=aeUfJSCI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=; b=Sg3eo61ORm9Ggd
	ToRdBlY9cmXtifZrZkunISa/gLVQsY8HbxLmmaBFwzF0MioPxlbIcUHTroPbjVTYKssHZ2hcaiI1z
	1beCQSbrZzcRLJHPUZSt6kbt7/fbha7Jx1wrEwXV0VKEoqMF5YcharpUvIvig883HAs0lR1KvIS6j
	skhy3wvW2IOsmR8cH6Zk/7EMQ31mTG3LAJeUcfYn338sed/CzV0QmGQ4XcRItuBZ7mNZL73+aNrTp
	2kkm7A3F9EBqOGBe5O6h+jJs/0hIIHajjfvYGP1U+uxDO5alHmTqUjrSmwBeZgCQtAmIJ60XXi6xD
	Y561IUmIx6lsHsuvpbAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlqE-0000000DI1Z-3p1I;
	Wed, 16 Dec 2026 10:02:34 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpv-0000000DHoo-2gS6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:17 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso15638475e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415334; x=1798020134; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=;
        b=aeUfJSCINOtNo05azoMQYmWUvwUMbibvmPzbRpqBzyaeMZnZnVq6yi8JxVjtW7G7lX
         I6EYzvy9qSw1KzMeX4T2Ywj6TtFbtQjeODbGet5+kDw3js88wTWUT8zWnM+UWAwifnpy
         Vka5faSdifD92nHqV6U8vPM3r/AYW9fjrN6C/uQtTH76CD1iGBsbdGEo8knt/ZSRlfvN
         TYUrb8kY8KvYHf7YSA1q2DxLAxWfkV2Twq0gbk6Guu676+SN9uvSxPi0xLxUU31xJI8X
         ZvDP4kpI/p2UH+0j6MMy3CRMo0gMl2+carOj3Qoh1TRQK1R5VA3W3Q4LpPK3UkZ5sIKP
         KdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415334; x=1798020134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIHnDf4OWOJOxSKHxFh19EPS+Od2FaVGqVrsss9POIw=;
        b=EeD9Ut4gMoINtqKeeoJreihNcpArvmHieyLQal3/sEczATmKPKi5tMZXHrOer0wCHA
         p/fZdKWpYPZ6AEiiozSonrHUIZREYPLue6UQMgSYMsMRpWQY8drtP+x1+Hhr9yZHsp0s
         x3C56KJBoHmxmihAEMzmxqt7QBf5axmrfRGRnR3NmndrkOmDOE5yuQjHLRJf2qIA7Nf/
         xM8HD9x74ln1PxSvW4sgR2r/MV43+x8wxaaz4h1c7swOE/S3jEx5SVV9em7NpVq5HQ1u
         7nSYn3fAmF/KNNpuKweGLh6yGCVYcqF0x9NJtDmqIizZeWIvumwgL1RA237CiEv+eTiM
         Bvvw==
X-Forwarded-Encrypted: i=1; AL+hErHl3Bz9rbXbnLryZyP0XwonBqS18PNnbiHVNLb5lFBMAceHL+FXW8Kx4XSdpOek+29scMZB/KfC1V22gWPYXBXb@lists.infradead.org
X-Gm-Message-State: AB4q+uHCkh/7YQKHkKWLjAH/EWradi9gAsHu9S/dwZ0zNLFCo08edT1t
	YzjIE6lfwY8jLlHliXJxBmH3t+F5f8u6J4T4cP5grH+J7F8sIF/FxV2tI/Mm6HkFGSCY71SB7UK
	pcjY3rnk=
X-Gm-Gg: AZFdTZc3FFPRzjAHLZdUZzrtd5bB8I6B1P6GaC8JoN97OLAysxBFBVLz5kfjkUMfU+P
	RygGeuXmr5Va1HzTMMKlZM5vB+r7T6rg990ZXu2I32iIPRnIky/doFNKqbp/swRuU3cRb7XXGVs
	lEa1vfFARg3jlW5H+CpHNJIrMpDVHAKaGqGQXrxRtZEB2Ko4lI6jc8w241k2HRm/tYUr+38xyFZ
	0uu5MXi3m5jGcCtqf4u1h6R0kg7/4/0uuaHgRMptX4lezNnK9hhgVaYPLzhTV+t6naZmEHKvTv7
	o8jTP59J1ewIcetpKSN5u2+1Ig0fRMk9IzJcGaXjrisnWEIyJ/4QfF6cKoVroocC2kom5WTABk2
	fffFu1jycCdQm43a4QR3tyW47Yr8OfyMOjoi68VHEtxkrFpL/0YvZaQWPeYdHBJ63yzknAe9WmH
	UuWrwoax6Tv4NS1ns1lXnr0KZnkHZlxVIWPHyRWfrQdy1yTHfI1AJdPJ9n7+lLmCZ27PzBR3Cy2
	glsDUolkN+5isfEoh3dGQJ0AyTJHg+JRJuBFjRJXXR5WTAd9V14TQwLCPVfOA5Y76YGremT5khs
	APlQmwSdZ1bFSmcf2oZO/mTC0gJt1KKkOayzoRVyVFieW1MZa/oPEmPZA3mNlLI=
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr29033785e9.9.1797415333644;
        Wed, 16 Dec 2026 02:02:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm99583845e9.9.2026.12.16.02.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:13 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:30 +0300
Subject: [PATCH v2 4/4] KVM: arm64: vgic-v2: Sign extend GICV reads done
 with LDRSW
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-vgic-v2-proxy-v2-4-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020215_798104_29AD0235 
X-CRM114-Status: GOOD (  11.86  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ESR_EL2.ISS.SSE is set, a load must be sign extended into the
destination register.  kvm_handle_mmio_return() does that for the MMIO
accesses the host emulates, but the GICV proxy at EL2 doesn't.

Sign extend the value in __vgic_v2_perform_cpuif_access() when SSE is set
and the destination is a 64-bit register, after the byte swap, as
kvm_handle_mmio_return() does.

This was found by audit and reproduced, but I don't know any real life
users who are affected.  Only kernels that print this warning during boot
would exercise this path:

    GICV region size/alignment is unsafe, using trapping (reduced performance)

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: new patch
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index bfa593174f23..b35992649cb3 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -86,11 +86,13 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 		}
 		writel_relaxed(data, addr);
 	} else {
-		u32 data = readl_relaxed(addr);
+		u64 data = readl_relaxed(addr);
 		if (__is_be(vcpu)) {
 			/* guest expects swabbed data */
 			data = __kvm_swab32(data);
 		}
+		if (kvm_vcpu_dabt_issext(vcpu) && kvm_vcpu_dabt_issf(vcpu))
+			data = sign_extend64(data, 31);
 		vcpu_set_reg(vcpu, rd, data);
 	}
 

-- 
2.53.0


