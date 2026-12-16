Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A174606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zadq6WWd;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=I/1EdLlN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=; b=zadq6WWdRwOA73
	tnUQ0dRU5S87wn/e8kyPJ+z8BmnejokpWzfXHKTqc8uF4dpWvQol4K1gpAcGPSOiBroeK1bk8syxM
	Sr1+uFjfvlKz0Q7VDtJ/rzYgKT2cg3y7Uj0cPHbeweY6NN2i9SGNZFwaA38iCYVTG1YzFYUJ8+UiB
	q3avFIT4keqk662yzLsK312sMoA2eYatPqBTN8EdBi1VehQUwftvIvehKi0xGcPRs0vURRGUgfA1P
	FajyTxDS+atRF45e78Ttvc9P6Bn5hMtcrLqn6bMWxfdzkOPUcG8Lj1sM33dRwAG85hPk5aLmci9Oc
	l+xEByzHUGtqEFUfjabA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpv-0000000DHpf-2sPX;
	Wed, 16 Dec 2026 10:02:15 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlps-0000000DHnZ-3F7E
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:14 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1330958f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415331; x=1798020131; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=;
        b=I/1EdLlNfLQGyk/15GdnpCoHZzB6x2Nq3xX1VTm18SdwP1m9p0ifnZ6eNVah6SPt52
         r8SEfmGRB0k1t/flTXr4kNlNm/gOx8H+KChC3UPXg8YiUdmEzdoZF+ZxaKgPXE9By4hn
         PrDW2JQ82OTiDSAiNGNHPvLOyO4GjCuxPr386f1DFcIBSSeCQo8ArPO2SJr2XjSN/QOb
         y7l32gpmb/OhFa0/dYC2mGilB+y8AWeeCGt0d4GZgELLMiPPgDGMwBHWoXQCmye27Onc
         5ieLLG9seFQ4kQz4Y0Dan85mTEId3A8jMTMwVWE+DXnCzjfnZOuO89ghsirLqpv31t9g
         biXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415331; x=1798020131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=;
        b=fPg7RxAR3uejO0dmwvjEJQcdlWDsXIoZpXIxs1xz/byL1lVuRYDICpNk8Gopw6zico
         dkrEokSiBcJBg1/LrLPPVnjtCBHEZUbM3SpR9bp5w13nbqWMHPSv7LRs9AWjo+uXwoOi
         roOUkJBSLI6Q8G1LQzlZUV0oToWBtb1ZNZM3Gz4K3CRqeZbkrjtab7Vho9T2UVvwLRvQ
         WQAeKNynNA9BaEg19Zl6WBuRh/5YXCPm9g8ljnQhIdxIc7sjKkqVXWYPOUZcVMaCpJRf
         spU/CUSMjnKgsiAdEW5w9AqeoZ+MS8SDD8ByOg45rruLyQs09Q+lfS50Nf7kDObfdlPa
         GvoQ==
X-Forwarded-Encrypted: i=1; AL+hErH8AkzUCRRS7cvc0ByBDZ2SeCtw8NxzD4lyWLwBz6oYSSNExLQX6e5qD2N9pG7YpJIkWMWg5QAUKwynYmfQT5bZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFR7lI+EQFjSZFF3VNTqAWJtXOqcFf3Qo7ryMTzs7jBfpGsN2CP
	2DWVOYTUX+1fTpQXLEQoSy3Qf21JqfPDzZxSe39rc1fHkQWuUGimccdvR8AXnBKU3pg=
X-Gm-Gg: AZFdTZcJbLMByrKXpOrGUGIMNpnDQ1LUIepv2b8IzMVcSQb4n4BMo7ha9XLAMvCJTyW
	Gviu434q3I/+eT+JuyjaPg2A43ZFMQM3tHZskXLy1xM4nZe8Ff9zSd+SVEA5qqN/0HRWQ2S5Lw/
	jqD41pkE7frQlzKk468jPsPucnQotFrQFYEroRjGqQQlixDMTZv3IaL8Q2cZYtTTdYHuSkYRbwZ
	wwB3hrzWR2/EZKefhz0IAGa1QnfnuYmCPu8b8DVsXKK9GKuUAAH2VBrS4kNOj8NaN49jGNkfZcY
	NsElq+Ld3IO0IvLc30NFT7lgcDmz4TiStLC6xaulnId/zzse15oWF1s+Rg/olK/7iVJX7s6t/VO
	H/05Qco2Dy9dARvq7k5M1h22Ra4xko0yhPvDtP8hkH/nfSg/07427ClSSFoyzHVxWShJQYTTVMW
	C3kUoZt+jKcywkqc0ZiZs0QmPEne/aseG0QEpKV7qCqGY9i6ShWuVpfUBE9D1A/v4b8HVMCTVsx
	RvNPlNIFDBmBcOjWlcr5U0Rkwzry23ZwhcbWsKxT0HNBI0hoS8Oh6E2+uiUNWuqmVEfqkCde0PR
	g3sDydTp6fKqTNf61zJRdpaZFX4leBCTZYokClU22g==
X-Received: by 2002:a5d:6f0b:0:b0:48d:facb:5937 with SMTP id ffacd0b85a97d-4ea7a886af6mr2637865f8f.7.1797415330593;
        Wed, 16 Dec 2026 02:02:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm440023f8f.15.2026.12.16.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:10 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:29 +0300
Subject: [PATCH v2 3/4] KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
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
X-CRM114-CacheID: sfid-20261216_020212_887759_C5C93BA8 
X-CRM114-Status: GOOD (  11.80  )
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

This is similar to commit 69adec18e94f ("KVM: arm64: Fix reporting of
endianess when the access originates at EL0"), where the endianness of
EL1 and EL0 are different.  The SCTLR_ELx_EE bit is the endianness for
EL1 and SCTLR_EL1_E0E is the endianness for EL0.  0 means little endian
and 1 means big.  The __is_be() function assumes that we are in EL1 but
we could be in EL0.

It is very hard to trigger this bug.  You first have to have a GICv2
host whose GICV region isn't page aligned which means KVM doesn't map
GICV into the guest.  Then the guest kernel has to map its GIC CPU
interface into userspace.  Finally, EL0 and EL1 have to use different
endianness.

Test SCTLR_EL1_E0E for EL0 accesses in __is_be().

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: new patch
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index fe931c6b8817..bfa593174f23 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -17,10 +17,14 @@
 
 static bool __is_be(struct kvm_vcpu *vcpu)
 {
+	u64 bit;
+
 	if (vcpu_mode_is_32bit(vcpu))
 		return !!(read_sysreg_el2(SYS_SPSR) & PSR_AA32_E_BIT);
 
-	return !!(read_sysreg_el1(SYS_SCTLR) & SCTLR_ELx_EE);
+	bit = vcpu_mode_priv(vcpu) ? SCTLR_ELx_EE : SCTLR_EL1_E0E;
+
+	return !!(read_sysreg_el1(SYS_SCTLR) & bit);
 }
 
 /*

-- 
2.53.0


