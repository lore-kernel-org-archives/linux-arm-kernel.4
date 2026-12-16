Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC30606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ps/FdTgF;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JNqY45h7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=; b=Ps/FdTgF/Ny5VU
	4/Uy6RvcS12y5zvRr8DT0FXttLFCHEuPhId92A3pAzo0u5cWFLqpLs05UvP8i5YtvUueA6JrbDyla
	3lBNs6OcJufpFzT6SfgHblw9IXBI7o9o2NdVqTQDFXZ7Bmc8Y0cIu4dL14G6WqJRsF5v6VfvG35sO
	L09CbOfqlvd/EsQOToH8h3XSSwywYyon+BEfTSIvHdYL+IlholDMzKIvuxj+Dne9YSi7GriqeKOTa
	OLr+Rfw/yqHqtS0nawtrQPHtD13g7dY43t7r7j7DK89w0kyRgcw90TPMz7/dqIMI6U4AluFiEhd/y
	VEKx7AAtnyi995buYuXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpv-0000000DHpM-26L8;
	Wed, 16 Dec 2026 10:02:15 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpq-0000000DHmB-1I2q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:11 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c559e9bf774so253255966b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415328; x=1798020128; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=JNqY45h7PqaS9FJbGOsY3b0nVxvguzUvzQSTM38bOkSVzAnpgk6R+0IfeY+cQLLY61
         h9fOjVBAylH/h2BTdVkAuUb2UDEI5eITz86v3e/XPSV9WkaNbArwVxz1K0/dG0Dy3AM5
         sMYabQgFHFi/wg2INIwhwRLe37OTMd0j5wT/4hoY01k3oj49hTPAfragYc6fYgaqzIJe
         rIdgtBt1NcIgOcCmlOXS2F4af5DcDFImtwpR9enl/xm9x+B5h+Jdtpd/8j+W5OOfLgJl
         4xqBlahDk21ByAYte1efZVUiMWWRadFwRXMeOT9LGxejGMJTuraws0DvJ3tZcaaaLn38
         L08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415328; x=1798020128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=JjrI6znaptmd3Sm/ONR7mFtbIkYxIFIAlCcrYBajpYM2pjjv2zHMX84Xz+X+AW/MoR
         rWCeNvtpd4Rfd7snVvKM1qMwpgrn3fnI19Q8mBSd97RKTdsFZQ18AbJTyOp80gX2dCLO
         6bpPqjtVmsnbp+M83jg08o+WDoqPBKYl7vz3IOeIL3LCZ7tDKCllobbEPKt/m4JyViME
         drVdvKaEMVRZI0NT/BB0lOOGb8JzG2WZ2T9GqW2+D3PFJjUj7Pv04ZHc2oeTe0i8Nhcr
         bXzvQ5EczbfzpmxlZ5WgRsoMj/yjXpJdfz5QFvyJfXZmiJyRxcgtZCSylEFo/HzGn/k7
         q1Qw==
X-Forwarded-Encrypted: i=1; AL+hErFCHnkix0GMs8arlUuCWdSxDxeRa/Oyl92IGZeHZu9YnN/ZqvOMxeKHEQOC1AIjgHhqismIi0ImXTZmst9PXTof@lists.infradead.org
X-Gm-Message-State: AB4q+uFOEz9CtCQNPE7cmPTl4Ap1e/aGSbNJ5vaezMkl7S0+bzHFGkkO
	K4TqNLOUhiJLtzsLEAsh+QDNM3MiuvGb0vOBM7Cz+78aUJsEj2oUOkh5S4xbOJpuSh8=
X-Gm-Gg: AZFdTZfppY6AnDQs1ZOl+vJ0zf2h8gu+9D50+1+rV8OGRiNZ49QztYLdP2kelc8/qRA
	64mjUcko1On0gnURsF5xxeK1sO+Iqmp3o3+f2tXDg9d8Rit+ssnV2kfNXnnRjsiNQAL6laXcYEh
	Bh6UYUZdSswpkv2Sk//uRzrN+or9InRyk3EO6gICU6sqOlBNRdwajYJLJwSpjWPeu9cL5WFGkHt
	Foyhe00p0DyhAAFz4rMYq5cNSfwmzLCezf/kFsWwFVSwGP8QHEQtnoZiH8qp3PGUwvWRhFffHQ1
	k7o+2kxCg0wINjQvmwQX9eZJSbR8GBut6sSIPwI7LUvKTwSbAthpli1+pNqNwYIWO9Ouu0U1MhM
	BfULO0Xau+TeOXbR1VmlS1Azb3Q6Y9xQPld43tt83GicaPcb0HobnQ2AxzuG28cF5Q6fUM+SXwp
	7bnbAe8SnT/xAkXGDryNJU7bVPq4mZeUsxrwKPnyv7HkTO+oRmAqXUoOzMczlb/R7h+Hh+XsxUt
	+q+/1EibWN7mXuf8/1gFIBsQbBThjPzVdgJNQonc5mIAkeEiw+vOA+LB595h7IG1Zl3Ia04hjRc
	KGgGqeChtNcMZpbOL3w3P/bAcHKA00WPkgSDEOFobsE=
X-Received: by 2002:a17:907:d16:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c5675031fb8mr134823766b.16.1797415327260;
        Wed, 16 Dec 2026 02:02:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm5347895f8f.44.2026.12.16.02.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:06 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:28 +0300
Subject: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020210_394049_7DB8154D 
X-CRM114-Status: GOOD (  13.29  )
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

The v3 version of this function, __vgic_v3_perform_cpuif_access(), tests
the vgic_model so this v2 function should test it as well.  After my
previous commit this test should never fail, however, it doesn't hurt to
check.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: The patch is the same, but now the bug is fixed in patch 1 so the
    commit message is much shorter.  This patch doesn't fix a run time
    bug any more, it's just hardening.
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index f0605836821e..fe931c6b8817 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -42,6 +42,9 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 	void __iomem *addr;
 	int rd;
 
+	if (vgic->vgic_model != KVM_DEV_TYPE_ARM_VGIC_V2)
+		return 0;
+
 	/* Build the full address */
 	fault_ipa  = kvm_vcpu_get_fault_ipa(vcpu);
 	fault_ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));

-- 
2.53.0


