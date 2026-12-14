Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C31606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbYtgfyU;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EUosjDdU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=; b=QbYtgfyUZyKaW8fzuc3kV5Qwm7
	Ag6fA23LRN9eL+B5g0JsszbSmciaTYGFBAdG/ZWVEQStcGnedt+xdz2r3AlGR36kmSjmkhYGsTuso
	sK5g/aNE5+KtBFGEyPL9uOragpaFaf+cuROEdjh8dsWsph9obL8q/sPldj2G6EgFzVmvnlYjJr5I5
	bl6TmuJDLzM73Tv7VQNA4v+C70Dn4Dge1BuCXSZ8Kngrze/npYrwgqz2lPuuzMoAPUAgEzrjbv6N1
	GJFG7FkCx0CusVoufpBu80HZc0PmEQ6LbiwYOGlaC2M46ZcB7E5fB/YhFpgb2hLf/Rv//fzXuRoHK
	kKYeM5sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7c4-00000007xxI-0IPe;
	Mon, 14 Dec 2026 15:05:16 +0000
Received: from mail-ej1-f52.google.com ([209.85.218.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7c1-00000007xw1-0Qcu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:05:14 +0000
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ae474103so506945066b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797260710; x=1797865510; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=EUosjDdU7A0+23m8iyKIDYVnKevpdm7kyEgXdKGUOZFHERejXUCOC9zKxF0Jg9DRBR
         cvwnH7T7XJg3elvsMdfT38fQ2Ey6lrWKJtz/AA8jmFVllWUC7U/g4/kVKxw0QLUo5WWl
         lqnG8NkvkLjVTQaPymlRw00wlxi5Tn0jzRREP+R3ZRohutehQFV3NlWBofaSNaemA8HL
         SX7fVKSDW6+VkE6zqSdmCvsK/s60n+aRVHqJR2mzwZ+1rYE8I7k7+N0zqHPPn55QA6gE
         jjvAInYkFV8HNXpuExl2Iz1nkA4cLsGv12deCY8WwMKh81b8vpfAkf10/YULrCODkqdU
         plOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260710; x=1797865510;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ewa5qO5ePL1nJao0MI4pkhucL+84zAJcZX6VN2nALfw=;
        b=zhyXkEQJ3W/EKDO89OGl5ujqQ3vd4EPqhi54fvryITBvz1o9JasRPiVXj7pCutByIh
         Dc37klxyAY1DEjH1xIpmP/jJiuME9meDWJ+Ly6nh4SZLV7IsDUeMUAaU2gnxcMk0qgZ9
         b6I7kLIqO1UGfC6Vu0OQrc5n2BpPFlN30skpE9ZGjJo0kshpe9Q+KiElt32pOMzh1RuO
         PQkyyH6CrOfsEo8RXcFEQKRFPozKXGGy1yW9DERQK8+gXc95hZXodgr1PdZ9M678I+n1
         PHCaCXQHbPP1/qgq0LjcoEXiKrjp6UA1lf54//wCSbg6neYoWKzBYU6a3vTo1L+dlZZB
         WyaA==
X-Forwarded-Encrypted: i=1; AL+hErEtF2qQzItBms11ZD0GWjUC1ARlkXiyDfliJkyExVrFvd5t1KNC0Fe0ilKmpHJDGc1Us4b/zhHXZE4G7VTti7QC@lists.infradead.org
X-Gm-Message-State: AB4q+uFeOD+38EqiGAUo7Uke3u/mSXrS7Kz9OOvHliujaAttjiko6hS0
	JE/cAAAmPIu+2ccAnXfQ1wMpN14kTCEWfQQYOaGuynAB5DGsIamcpaqgYKcrrOyGNTU=
X-Gm-Gg: AZFdTZf8vdNGSkxl1iYYWD/IEnW/+8hik7L8Y9VgaqQcxamXOMfP733oWqLJ4GdcbDt
	5zBGTOEBqCYPxhxOwCtbeQ/amk601GVuLSD8H+uW0vN45ecyW6qwztF5Xgb5tvh8y/EqkoJUjsE
	9x8rXiexG/sC3eAp/Fiu7OJt3jTwO9WoR2IaDdO3NePPpxr6i0QrWpxmHUrNz37aw1gUqeu5IV2
	ykTG6g0+1TEMBMXZhC/qBJKmRZVm4ERxB08566r0YlwOjQxAFuzd3AgSfIP7OhJdsCtHTFPcmyu
	JJyS5jyxRfFogvSlXTDTrJqXtU6oZSEOtt9m8f7FVcW1veTiGdVgcr4icqfrTtmod5LlsyhBo7d
	viCfFGfhw8GL5al8b/3PfmK6YausTo8QjAKuc8H4V2LuR/yVduhlUDmbD+TDyv0h6G65bivNN1m
	aKm5yisNAH51yzmNwPRXqKrQ6Ke5jMIoPNQTR72r9voEzYmp1/8jFxkctvXaG+JjDpEHjMlnP5z
	/Y/yhAQwsG8Wi/WNnKZ1K+vdKMbnvy9Dz6TCwooAde5go+Om5JvJTh6eTl6CHHvXOWOV8A4eOXd
	xoLtXAQCa1mqMZWL9/6h
X-Received: by 2002:a17:907:6611:b0:c42:102f:15df with SMTP id a640c23a62f3a-c55f382619emr397054266b.8.1797260709662;
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2616casm10777277f8f.50.2026.12.14.07.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:05:09 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 14 Dec 2026 18:05:01 +0300
Subject: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a VM
 without a vgic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMQQ7CMAwEv1L5jCXiVlTiK4hDkrqtOaSVDVFR1
 b+TwImTNd7d2cFYhQ2uzQ7KWUyWVMCdGoizTxOjDIWBznRx5DrMk0TMhKsu2xuHnlpqY1+ug7J
 ZlUfZvr7b/cf2Cg+OzyqpjeCNMahPca6vf10N4Tg+GafQapYAAAA=
X-Change-ID: 20261214-vgic-v2-proxy-d72323c7d721
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Christoffer Dall <christoffer.dall@linaro.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 stable@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_070513_184181_D1E92ADE 
X-CRM114-Status: GOOD (  13.73  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The __vgic_v2_perform_cpuif_access() function needs to test for if
guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
tests for if you have a GICv3.

It's pretty hard to call this function without a GICv2.  You need a
GICv2 host whose GICV region isn't page aligned.  For example, a
64K-page host booted with ACPI.  Then you would have to run QEMU with
kernel-irqchip=off.  A configuration configured this way prints a
warning in dmesg:

GICV region size/alignment is unsafe, using trapping (reduced performance)

In that configuration u32 reads and writes to the first 4k page of
flash go to GICV registers.  Instruction fetches work so the firmware
can still execute from that page, only reads and writes are affected.

Our formal verification flags this as a bug because the vcpu can read
a few things left by the previous VM: the GICV_CTLR, GICV_PMR and
GICV_BPR settings and the active priorities.  It's not a huge deal but
it's easy enough to fix.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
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

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261214-vgic-v2-proxy-d72323c7d721

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


