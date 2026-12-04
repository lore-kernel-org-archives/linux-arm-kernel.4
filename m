Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3B7606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CDO5GWCA;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Aws5+27y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=; b=CDO5GWCA0F9Ceo
	bRQ2K1AeAcMGbHunuwHyr9iOx3W8PpdncUiF31aHX1eFdjuY8HR9/F3IzsFtSqzTqrWFs5XLsJ74e
	W4rZKPKLnATawq4Qhpfz/0Sxo63TZu96aeHt4rkYa1sVA2ODsKeTyQn+WAthNzYEu7wbLh92Ono/u
	4ncuDiLgFnm1TWOITrENX1Sddly8sf7PWcFCp+q+z7h2QXhCpt7/yTG9gyAD9RllaqyxoOjEpw4kf
	Kct+dn0bDqguuQjJIod63CB5Now94JduLjhfht0WwF/o5Fck2M/Z1s3ELKkBFxkkNXK9ZMqEbSLKv
	NN3MuSbaSgs3JqJzThAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOy5-0000000HDF8-3jOx;
	Fri, 04 Dec 2026 08:48:37 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxw-0000000HD8j-1kTJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:33 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-491846221ffso563970f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=Aws5+27yodTFWD6HqBVfSqyM11fdq7Vlg1QrWnZFNcN8DuFcHXVx67CHrxGsLBv5tI
         Y9ssXbfnyFHkb10Jag5xtRXRwrCvViX/PsS3Hoxyob9yuz08sKzUvr8sW7ghM10OyY4b
         3IPrsJPNMvVNcPGgGNJctjewo4oz92BQneshVw143yOGKIrtDTV5ftHgVL5NAS4H91Cx
         48ewwRopFOYEwO6eAA+T3fMr+1byeOlQVQoGOvKXwnWcwMLbiK9tHT3GqKWDYY0WNolf
         49a32gGla3xICP5AMi1zxj0VYLBYhy2oFYsBCmdWodYmaG07eHbUu4dd3CdyVbLYvtw/
         zh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=m6TYRt0URcFpxZha18ap1sDe+nffgJXgaG7VegIeqV57CfOp/Ti4nIxinUI8RWVCIN
         ZYNVj0cyUk9/3emUYMUmn1Isvt4XqtKgYM56SA6eY2dVmBXavMS8cT7NYKEABj4YiI8W
         r++qyKmERSiE1AM4j3RpqrXzgquwIn2A0vSQ3UNd6n4GMttstMoVQM5Zx/zM5GP3IQeI
         xmK0Wm5bBhAoHvxrlnvHkshrFg07ZYteFDOpqLD4C0KoEL3ONSOSKc+sU14FWSM1ebrl
         pKe3HCz8UQwjUHahqkuZKq8PZ0iNiui2TxvGteniqT7hQdPxYQvL5d9wT5QxVPsAcro7
         RLTA==
X-Forwarded-Encrypted: i=1; AL+hErEIJthpMG+YZsHynqLCmZWF2VZS9J1khExrr07a8fpmQD8pgfF7aRFzksyIwc4VOK1cchj8VkpGlyxuEDnSwmcW@lists.infradead.org
X-Gm-Message-State: APuU4Z9fcIpWFAqpy72X/Lu9tvEWbd/YdIOvmh15bKgkysJF+Ye8lyxN
	0EXO9V+BlLTIPY8wzz1w2Gl/pz41QDyqzPKrxbBtI5WVW9KB3tF+MTrv24kkySry3vI=
X-Gm-Gg: AZFdTZfAU05/9vZ7ReJLpTid85ryy0Y2zIKH98n4ArIQYONh3gKmefoZO3X7xFBCtWD
	xLy3Lc7d+e9e1AyI5TuN9Xrrqajk4bI7wIn1WEy+v9yASF7BPrzDlnxqgw6T9AZa+KGhTrMjI5v
	rR4EqDe3mpJhqYZKRih8S8klLnBqt+zZr0MnHFfSuJ7oJ8eUDuJwVJp9Ba4AzPd1z3JG90/uwxh
	7uHyglmmcAi/yr7tskcdmRqoMQYPh7ooe4y0WxnrkJP2wA2I7DTs7/DigqW4hYsoSn4HwHVTKdw
	YznDf0g/Zsf5kOw4Do2vLcriurFVNG3ESxDMt283a5GZVr+OpbxqHFXboAboBn40nKuvyLq37dt
	2/tVNfS/uDIjyWEjPmzFN06Bh8oRxxW6jF3xyK8eScmEsvKFoFZyE0exaOHvrV1Q6LsnoCwykBl
	fqZ/xhQ4VqH0Mq+IJhQlkEGABw48RNft94WmogkvsdbiphYgYGHDmNMUzCjFMrQ2OV3Klt9wRGx
	VqALuSzzZ3T9QBl+gVrkKKio9dVSG4iT+0zsQZl+i4nt7Wdz4uE29oBFs8Mjg3fzCsz8+THfOZc
	xAd46d4wvX6oynP2Gyc=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_004828_483906_1AA62CB3 
X-CRM114-Status: GOOD (  11.75  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0


