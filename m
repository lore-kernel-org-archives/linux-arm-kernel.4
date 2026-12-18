Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC60606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqU7ibyf;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=LaekEtiv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=; b=oqU7ibyfUloozl
	gggAg3V/KzQUHFgbWk4YUPtSdt6T2KSRXK9bM8/N3JQAzUU//kYCpn9pCSSeKkKXtdaQVCjI/M884
	Re4yx6fnEHreIgvHVHjqkzDp06Epaes7XUxkvvBfSpkYCA8dKxFaM3KfEzLVsSsnnJWvpSZzpjEEY
	sn/oylOmKk49SyNHTKgKx9wWyg5oneOcniMpdBvuCJkmxPKaKTGIsKIB7tb+B8K5FUaO6eqHTLq6D
	Mty+LiQgv728BPtuSAqFkYTpIB2vR3i7ZcI08ujhL22LT7xAEk6WGi7G5mR3RX2ACQV5my/7Q4GgH
	0mdtU0PSfD/0azvtxskw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW33-000000028uF-2362;
	Fri, 18 Dec 2026 11:22:53 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1m-000000028d0-3aZW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:47 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1227747f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592893; x=1798197693; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=LaekEtivygdobXDU7JEFe4+qeYOI7V2aXdbA51dl/JcgVgLM9mhGVF+7SBpZ2KxinK
         uN9svT8UJ5rrVWdbiH7Qlx/HqPV0izu6K9wepmbMymatBb15eVvHNrPKpKxdrSewypYr
         Bq/2LvFqfQ/+byh3zQGKPu3VpbmyKn5N3MMfIw5plAyGf5OHAOFjY28/2EH+MFg2bq5/
         33LmP1j26iyoUlJk18GmkRDojbNS1l+zXE9f3ibk8I98XIJN1jESvM9myTtrPHrhXbRe
         /Yw+YkZMYaVHUMnjIPjuwmRTzKdAIh2X39s/yssSpPWjkWssAM0fQ+aeIUHZTN1jwCp7
         OLIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592893; x=1798197693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=JX6QCO1ac4g7js17q6AkW9DDJki5+dSt3qo2PJWKN1KTRtDIcyRgiNCztKW8ve4Wx6
         DYSFDOKw4olISNH8jqM9X1AgP2jGREaLxpg+yZbhI2Wjdu+XbG3Dm8Weitf4lFXsY3iz
         AWOw7IuWeOnqgpMr2qb6vfYA9xHXxX2yzi60VIGgGjlQQc0xF8Xj5hWySuuCYnNUBgyz
         ACmIlYZ4h1hjXo6pWmoaaffhBe/44ogV3sKWhg7Ai1A/UV9MWZNKPQZ/eE0gJXxJ0aOm
         zZrw5pcpLz5GFopuG9xTyXQFJguzbUCBhcSdiITsT8eYtwP7G9JFqHTVHV60M11vewQ0
         +Ttw==
X-Forwarded-Encrypted: i=1; AL+hErEwe9WPK6m/EfRxG1g6FVfyFqj6cyTD1uFCxZ7mROawa3a2bm7Rj0MEM3UcWWO5qBR9Vgil+D1OGZJEn0y033zG@lists.infradead.org
X-Gm-Message-State: AB4q+uHSIfsTfDe9vWcdtMQvCh9gC32/hCCZmG9DWQiTTO4o/b2YiEL0
	tEhM+oOoHVHAeSlxQ4ZpjIhxvCvUIcSonrfda9b4rl+y5dnZdd+SIsCfYx8r4cxstg4=
X-Gm-Gg: AZFdTZfxf1cjisPaionLuJJrIK+vGuM5lRXSFEQbZ49U0asOEeAJ+NUskUZTc2k6w9e
	ibiwPSwkcopqKty40gsEjBC2EBkhECkwhi74dSaoDQDBgYq4Bnv56jB9T1z9mT/mptCET0D84KO
	LZ+y5XVX0g66suTGsGDCW1mzFx7spP8QhwmplmrojmM2sFH5BdB//wSbcF+kffoYLctowDh+h/j
	RH33sGLPe/XlKXYVzjt3aW4/8bnOfvYActBP9CIHtpxKhpMy8kWSydUz8W7eHLfHlwVUMJcRL9n
	lp2mNSTfcfmAWG1kcbe2fAKpTFR9NDzb0PIzdWFBvuRBQfD7w9t4oYkehhzDfeDwutav8MGlszq
	kjDWqifjl7wZ+TkiNjvQAiYpHN4PmJ0MDkUhRjJKrXRTo12HJZ/bckYbxXVexa66PUSx75UXDS0
	WRIhooNH54jZ5T8QAQvEIE0wQfvrT2qMij24WNFnRIZrybOvy9nY2WnYnzrs5fiWK61KZ+w5cLA
	0kXnzypWfcwkXyAZoZ60dom+Ol43PKg8T/lBb2g57T25PwcwyKvHQYdLTIsA3qtqnoRgTIaE3yW
	9T6ShU5Yh+qejrq5LaHeC8fFnuK6aMSZmtxUwKbGQQ==
X-Received: by 2002:a05:6000:2307:b0:4ed:b3d4:4b4c with SMTP id ffacd0b85a97d-4edb3d44bdbmr1980497f8f.5.1797592892799;
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14758960f8f.47.2026.12.18.03.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:04 +0300
Subject: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_032137_514066_C7578165 
X-CRM114-Status: GOOD (  14.02  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kvm_vgic_create() function updates kvm->max_vcpus at the start
of the function but doesn't reset it back to the original value on
any error paths.

I'm going to go out on a limb here and say that I suspect most VMMs
will give up if KVM_CREATE_DEVICE fails instead of continuing to try
use the bogus VM.  Thus, this has very limited impact on real life.
However our internal model is a special kind of stupid and will keep
doing stuff.  ;)

Delay setting the ->max_vcpus until the end of the function.

Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..4af558a20751 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 {
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int max_vcpus;
 	int ret;
 
 	/*
@@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		goto out_unlock;
 	ret = 0;
 
+	max_vcpus = kvm->max_vcpus;
 	switch (type) {
 	case KVM_DEV_TYPE_ARM_VGIC_V2:
-		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
+		max_vcpus = VGIC_V2_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
-		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
+		max_vcpus = VGIC_V3_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
+		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
 		break;
 	}
 
@@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 	 * creates them.
 	 */
 	kvm_for_each_vcpu(i, vcpu, kvm) {
-		if (vcpu->vcpu_id >= kvm->max_vcpus) {
+		if (vcpu->vcpu_id >= max_vcpus) {
 			ret = -E2BIG;
 			goto out_unlock;
 		}
 	}
 
-	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
+	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
 		ret = -E2BIG;
 		goto out_unlock;
 	}
@@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		kvm_timer_init_vm(kvm);
 	}
 
+	kvm->max_vcpus = max_vcpus;
 	goto out_unlock;
 
 out_free_private_irqs:

-- 
2.53.0


