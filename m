Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4768E606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWD9OxQe;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KTRQxAFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=; b=HWD9OxQe7M4rEw
	EubS2MEci1F/MEMvPFTxCtJBquc8JkGz/ZWcBu2LqSwgEnrel8KjFLiv81sSM+AaOSDDh+/Ux17u3
	/DBd9xSFJm1dBDqfK6TLqqjiFvFp6zP4XR39fG9JpzvZp/PDZABneZ9yUMNn8gh3bzA3aFyEzWDe8
	YijjiPATLYGBlY8KIoL5rNfFwR49q8L2Q73Y4SbQ90sFiHAIBTSjkWzDSrB4aUBJ5nLXq6DTTLOhx
	83FBFUoTpCKMk9XF2CzqQbzrRL2XVoI+WCWofH938pkK22A8TGUmJtgsKIlyAKAFIfAlvjoTnP9No
	/OOoykNWTKqdyR0+QbOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH7-0000000B3Hu-1oy2;
	Wed, 02 Dec 2026 10:09:21 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH4-0000000B3CO-1hbO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:20 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so97317795e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206156; x=1796810956; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=;
        b=KTRQxAFVyH2yIfXSCoDq4Cc4Mmd3sav7uayNRfnelaZvZfg5fa4OSJPn0U3+ENLiBX
         UYm0PRFfKpQFh/eFcXKi1uWHELUMgWzfxQl++J0GVmqw19nPoGUGyLsOQ3o3mp2QK4G8
         SIkZvIYlLYh2KrUkoB9HcjPqpzEN9m7N2hpp67Hxqk0D4XLOKdFIHy/i2RkXHAchJG/l
         5pGjocz9iAkURPKUIr1vLQx0KefbIJ4FZT2WT/LNSwziV5m88ChS2gIayWozlw6xdrtn
         HKblQKvC40r7+xzpK1q9WOXlMPa+0ZIK5bIFuGSrlMFF29D6B6bDK6fqVwaLwJ2GbV5Y
         B6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206156; x=1796810956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLANg1veOyesqjhIciLZcpBq/2okU5gIO9f/vElXg+E=;
        b=x8D9h3t9iM07Tf8AyssDgVqKRckv3u0tNoFYoNDIkxQueKwcWxizivZ9hyCjfkNejq
         LnHTqt1LNAj09p4Z1ulX7eB+5nYIF34Kq9BT8xDM3psRC9vjxYSfoDf2TigoyjoDwiDD
         AVSyeFwho7gk7gIjtNnc6/G1YAl1/OngNrgJtI6PrOQQTyGQyHrtJJjha8t0+USHW8ao
         k20TWjYcplk86xrCQPyI5LzWnO6yJY9eqoVhg10kz0scJIIz+/b4EGL9hL5ASR1QbnzP
         +Rt0wFS8UN0KZWC7Cr1ctIJ/EIxTwu/mIgnoZBI/qf3Mu1pfhf43Fd6sCHFljCLRSni3
         VldA==
X-Forwarded-Encrypted: i=1; AL+hErGwnitkJFU2yyX7sBt9vme5ZiIu1QMoYLDxQNfUBYYP1CglL9oAb9SA8Ji5X10USysJd7Sr+OVgzQXf5jF/RcKX@lists.infradead.org
X-Gm-Message-State: APuU4Z+6xanFCdByDotfcmY63UJ9Bo58HW7YBK+HQ/Uh7EOTc1Tmle6q
	PPwRI5G6PpN8jPNvXSKa1tC4nUzMXpZcLdcawpiKyAmkI/OpecfkMnpO9cyNUctfBjw=
X-Gm-Gg: AZFdTZcVhGOdtZJE9M3mWJ/gAeD0XCMYEET5UDkjhdjI1HVt9d5H5aJ8OLbJCzeNbua
	K6/RWBy48LDJcKdXBxFkal4YC7rH5BwjSFAdppmwsi9G6VU6N3fveKFVMRPvhRLlHwMzr0g2tPB
	pgHrhGsmxG4j+BGv6Tp4qGtinxQh9NGxvRK7k/i4+1M3jqC40rjQROmW5/pBTE9E4I7QzFw2FUK
	uH+tOHstkZxHXxk3VN8EPx3zavUAyZn/zVdsrW1TVtmle5qTuPbmezPZl4BR9MQ6NhnJ+pPDAti
	j25rgAUomzNeFS/Td+KQtZHdxbc0PWDHIPsCEZlE4clPX79sBVLW36L1oQKG5ekDrNxQv43Xljx
	zHvPTXPQ0ZsOzn6ozzM4G6PcVAURMvWBeZ/oMTfeMT/LxiMVL/WY1OwfGaNyIca72cBVCsH0amV
	MlU8nSUBk8mG7iFLBTqrVVGrthtnaoQVXR4pj9E8KnC1CaopVN8JuufNuxHZ1CZl7VEqCJLvye8
	h3i3Kk+s2AXL4M73a+wX6oWhiqCrXljzysSxClM2swDJrmvxnbjUI/kGlUseksgwXKUIkVNTHjP
	NpGxZ0xI/7T0J5LtHXI=
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr643508315e9.14.1796206156401;
        Wed, 02 Dec 2026 02:09:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78326265f8f.58.2026.12.02.02.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:16 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:59 +0300
Subject: [PATCH v4 4/5] KVM: arm64: nv: Check ->last_vcpu_ran in
 __kvm_at_s1e01_fast()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-4-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020918_543389_42CE74DD 
X-CRM114-Status: GOOD (  11.44  )
X-Spam-Score: -1.8 (-)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If we have a guest hypervisor (L1) and it's running a VM (L2) and the
VM has two vcpus, then when we run AT, KVM has to ensure that no other
vcpu used the same MMU on this physical CPU since this vcpu last ran
there.  Otherwise we could hit the other vcpu's stale TLB entries and
get a wrong answer.

Use the slow path in this case.  The slow path is obviously slower but
this is the simpler solution and this path is very rare.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-237810@kernel.org/
Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/at.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 4a1767704d22..164fee4f0b3e 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1457,6 +1457,9 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	if (!mmu)
 		return par;
 
+	if (*this_cpu_ptr(mmu->last_vcpu_ran) != vcpu->vcpu_idx)
+		return par;
+
 	__mmu_config_save(&config);
 
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TTBR0_EL1),	SYS_TTBR0);

-- 
2.53.0


