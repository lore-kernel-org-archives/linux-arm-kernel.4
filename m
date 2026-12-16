Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812AE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFHCTOnW;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Xza2onzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=; b=lFHCTOnWv1FcSV
	50aeuLJBHGcTPv0pp2Jf96j6+3L6zjMTOSHzRr4d82K6SU1Xmyn8jKDQ5D4pfha+5DpFEBp2hMY6V
	n3C9BzRmydOSaw/M3JiYFX2mItQ9sGjYLNjLMcUrp4jysFVgxuVNrcGSRcnowD02V7DRRoFYHsnmQ
	gsE6CJPab3qFBp2nD2c+A6Db7ek9dKE7TxC9tqzrPxU/n0Dm1HjG36a7ahrL1oArZDL9Rec6YLesy
	iO1WQhc5csMLK0HU7h1J5GrY5jYC/3iHv+uVNdUSfoKb2Vc4bdkPrC0nmRIbdYHO85ePosdCTc+8j
	qieuv9eOY2yrVafM0g9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpv-0000000DHpC-1TUf;
	Wed, 16 Dec 2026 10:02:15 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlpm-0000000DHk9-2XSF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:02:07 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso15636135e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415325; x=1798020125; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=Xza2onzGoe0KqfxAlraiJCkcFhb4Dd76BPVf0Uaqajr3qdfJZ5UWPF4ktKHsPiHPNC
         fOwSEME4bwGKWA2dT2IAPBxM0CKQPWFWNkyE1Fohi27ZH2Sh/QFvPC8pPHZv5ChwuyZb
         C0j7VPyeQg2QCLV0hqu/g8WWtZdKBZFHnthB4re/kc9ovZHRKRdK2HJvrNw+Qa2XC2xt
         gdyKs2ePccEj75prTIGE8kfjN6PBn3MD5RKJfdnBl56cfZr2mPqZccVFrWuzDh1FVb8H
         czFHHz73JJxWWltaU9i4qgjVpWKYL+a1iPAaDtG76cjeZGp4ryM/oQYp6TEXRTdzbpFV
         9k0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415325; x=1798020125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=vgo3w5szAr9H6DcdlsSSOFdKs1BK3efO0fT+plNYhP9SDmU7543FJsvHjD7WjelUyx
         qKLP7JYgs3paf0Znln/JbzIPAWhr1E1PKsBo+lgLRSQvXir1p50SERZZPa9QIHX+slWY
         ++/qcmZnlAzYicREppk/l9yOiYH5uGxmCBfxU5IP0Av5lpV32O8zCKoDFE1XHQFeVh2H
         l7z051daynjK7muEnhMu2LyjsWJieiKeAG5efnq/2lHCqtIof4FU+K3gIb7Z5QuHhxQI
         xNdFtRYNFAd4qCO8y12DK7nqBcH+EnkqSnZw3eHVIqZ+O6SZ6Xb6ty7qSLMdu0OMYDDk
         NcdA==
X-Forwarded-Encrypted: i=1; AL+hErE+7W7E11VmOUvnYYAcG3bHhmr+/qidSQCxsuEGgnE42QUTNrrXlUFRfbdVptp+4+qnTFmIoRSo2rk5UuemabQ1@lists.infradead.org
X-Gm-Message-State: AB4q+uFIHo5azPQsIqsUnKCyWklx23HKeFzKbhoL2Kb1GUvh2Nv5iJCb
	EMPtiWNFyiAEnkAQlnA3jZcE3MNjb8j6yN/tukjB2Uxw+BGumB5ayliQTIthBsrOxNg=
X-Gm-Gg: AZFdTZfmCTA6A2hpxlxJPHz5OINd5W9lm90ZiVpp9r/K+4HnMdXGjDHsG9QvvOg+DH0
	8OvFg0Ffi67S4a9M4PYo3vCiz0RVTJpXdkneBUPEaJewOZ0a3DJm5/AwrVJ0ezuAoVDxRmIC9Vh
	MCX4hw2jBHbpJ+k5fIc1ppzujkjZDADJSRx/jLrqtUccI0WJCq4wKcltSODysAc6p7J5QshDOJ2
	KHs4YMjxKGKI0I52cXlTlWsC7unSOfZ2XYoL/9Ubs1VriWjEUmjBqqeerISxpiDSJjoMe5uh51u
	BFQeyWVBjjR/4r7q+7mUmR3YFGQ7v6X9EvdDUi6blTkoUTaqyE9fY+jTPp61ilHbDOZYbXEDIbm
	ByJ50YbxFg+MXH0pklKdyIFxN3/Zxn1gOIc4oGTLjmGK6oBupQoHxyrn5xDZInTXnNyjcxnoE8V
	8QHdjPdzCSaIkNCGA4lkEnRAqGzsEsHZyUFCDWcSnG409Y2C1K/x2BL9SEibutYsRTpdmeVNCRe
	c5rx6tg1QDnsXtZ5q0faXXnlusdkRxmeEKmdrWMxw5APoeb28JUoUy1vDGyyL58eVLQev+DAqZJ
	DhSLM90hL8DaU6APm1UvvckksQw/n98hBt3gPeaypg==
X-Received: by 2002:a05:600c:8b55:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd93a096e3mr32778285e9.3.1797415324291;
        Wed, 16 Dec 2026 02:02:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm178452785e9.4.2026.12.16.02.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:03 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:27 +0300
Subject: [PATCH v2 1/4] KVM: arm64: vgic: Set the GIC addresses to
 VGIC_ADDR_UNDEF at VM creation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-vgic-v2-proxy-v2-1-2f9b7b54a699@pereq.eu>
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
X-CRM114-CacheID: sfid-20261216_020206_664649_2AEBC3F6 
X-CRM114-Status: GOOD (  16.76  )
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

Currently, the vgic base addresses are only set to VGIC_ADDR_UNDEF in
kvm_vgic_create().  So, in a VM without an in-kernel vgic the
->vgic_cpu_base address stays at zero which is a valid address.  QEMU
puts its flash starting at address zero.

To trigger this bug, set up a GICv2 host whose GICV region isn't page
aligned.  For example, a 64K-page host booted with ACPI.  This host will
print this at boot:

   kvm [1]: GICV region size/alignment is unsafe, using trapping (reduced performance)

Then, boot a VM without a vgic such as QEMU with "kernel-irqchip=off".

Here is where the second half comes into play.  The
__vgic_v2_perform_cpuif_access() function checks:

arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
    49          /* If not for GICV, move on */
    50          if (fault_ipa <  vgic->vgic_cpu_base ||
    51              fault_ipa >= (vgic->vgic_cpu_base + KVM_VGIC_V2_CPU_SIZE))
    52                  return 0;

The ->vgic_cpu_base is zero and KVM_VGIC_V2_CPU_SIZE is 8k.  (Although
the second page can't be accessed).  So the vgic-v2-cpuif-proxy will
try to emulate 32-bit reads and writes to the first 4k.  These accesses
should go to QEMU's flash but will instead go to the host's GICV.
(Instruction fetches work so the firmware can still execute from that
page, only reads and writes are affected.)

Reading from the host's GICV is a small information leak.  It exposes
the GICV state left by the previous VM to run on that CPU.

Fix this by setting dist->vgic_dist_base and dist->vgic_cpu_base to
VGIC_ADDR_UNDEF in kvm_vgic_early_init().  This ensures that the
"if (fault_ipa < vgic->vgic_cpu_base)" test in
__vgic_v2_perform_cpuif_access() returns early.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: New patch.

Sashiko complained that ->vgic_cpu_base shares a union with the GICv3
rd_regions list, but that's fine.  It's a list head and it needs to
be initialized before it can be used.  Whether it's set to zero at the
start or all ones, doesn't make a difference.  The INIT_LIST_HEAD()
happens in kvm_vgic_create() for a GICv3 vgic and nothing uses it before
that.
---
 arch/arm64/kvm/vgic/vgic-init.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..85b9347b44ff 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 
 	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
+	dist->vgic_dist_base = VGIC_ADDR_UNDEF;
+	dist->vgic_cpu_base = VGIC_ADDR_UNDEF;
 }
 
 /* CREATION */

-- 
2.53.0


