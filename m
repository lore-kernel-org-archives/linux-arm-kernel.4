Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BE9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=19+/CWad;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=amnqBjlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=; b=19+/CWadmRtBS+
	EqFRvwFgeIdqUtqz84Z4NB07FejqNuRQ+hC/9X/EPN9vER8qLUj6r8NBfWyWG50AxSD4EfIVER/sZ
	qOtL1/GWHJPeTU459dqyCUpwVKD+Q8PoLtDL9CqbUt3VoG6mjNGxkDU7Y6C4WusAqaNi6wEPIHp7w
	mBOGRHHiHKfO+/h+ZVeQYFsLgSjZU8apm8COyo1gcyoFV6Er2SKE/NcXcf2rH90TEP5JhRwyHokoE
	jFAWsci6CxgVLGYWfffvJ3E076koqcvD2jtdpNHB3Vj/TqxszKclz8rsEOPAX2cFgAS0QE6LgYWkD
	R/2fpZDPSqxPWfGX+Xag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3v-00000003orY-2JdF;
	Mon, 30 Nov 2026 08:48:39 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3t-00000003oq3-0j6B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso97480385e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028515; x=1796633315; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=amnqBjlTEZwMHY9dEKNLeyV8m6hy+P3Dx9A0vv1il/6H6LV+2IUx3GBCV6x48MA3g/
         IMDl9GG1LaB85jKSWenuAON/hV0Un3kgEPOZlD9GVxEihD7PdXacSe9aSpYDzcnStVcV
         /9LnM/LdTJvtM+nfnCtkvQftuhP+kM/3DeSzxOMfCcLzzS0auAJagnPyt+/upxbMjasg
         7lWtr9QNXQBQdR9rP9OFtx4QfV6fHDN2VzCpuz6EURK7f8WZEZ9BTNl1C/kHVP0C2rNH
         Aqm5R8/DdpiayVRIqVX7XSMqmrwRd/e+h/wDHarCeoPtmH6GBvl/1X6PHdHrM75lMxSm
         7/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=dEFcvmjQWKaaPGoqC7l5vTcGdB4EN/7W4QMA0scgjZ3+lXGht86U7T4JarvnMj7Xm4
         5epRGpu+4rUE6Noe39AwFxmjVMTCC0Uh0gXtJci3H+D/geBXhQ5WrHtVwMW08vt+JkUl
         oS3o1ApJNuHPOp9cahFRksxie/kPRfruxKfnEVvrwrflOOUVxzoud3Qv80XRMyQpRt2+
         diX2pomRHxk+iaIrTcvYDvHpGhDu/OoXUTz/viv4Oh28e78G4Dh8hVcn1QwCOEBRDBoF
         q1RvqYyTjK6J9g5klRrYDG6JSgxKbWgwqvv4PkdZCA6fKnu2PP8MglUFE8BXpHSQ+zpx
         0wTg==
X-Forwarded-Encrypted: i=1; AL+hErGe9HqX1I2tRYv4SDTc+PufElYEp0a+H6+9UvT+oP7vKMecPtWkaSeGaymtpInA1NpMWI+He4t9PVWgE0js88NY@lists.infradead.org
X-Gm-Message-State: APuU4Z/qos3wDiF57C5003N0e9KzGQ4SxslA3oB9M0XGQVs1B5/JUq++
	LC5lZKc259jcJ4vQOrSEqx7NClf483jHZmJr6cNp2uYyffYAPhDOYijgFl1zsUSaUgg=
X-Gm-Gg: AZFdTZe5HK8oJ2s0zMCJEnj3yL6q0hQwCAUTBqbZLYgcRUg89ORol+t4CakeZsrr0bn
	W4/KBNunRUnDqMbb4BWcMp1iJtruSIHrS00t4jJ4V4dm/7PGYKK6H7v1xxC0J8OIkW5K6ia6wjt
	nL52oPeJQ3e3BoNlMQpONceH6O133/d+z/gWMXO/DNARubcVzIY8YRczadpDXU3zHEJ+imAGzTW
	+Zia0j+QA86y4DunD3jlIlyvCCEfEIeLn6/InZCSwSjvFxuPQseBmt9Cn+mfzyu6Zuw21EFAFgv
	Tqmw9urlsdY4/CiWRPb1OdPkQwuUU2CgSOzzR1z7D4qjiTogQBS7D1BxnUmIqpKdFPsS8qMREYQ
	RKRphv8qn9Pc89RacqAVSkoDed6OeArUhwPOkgficYZCSg51CS8XjsITYIZlWawHjmvhJUC54Cl
	0VIOiJlqFA7TVQiy9UEfrlH39Ur+/dD2O6PEoBeB/PJYc9VduSrCnJcyTQeIrsDX1AuZIsVLuqD
	y0RRIlH/DBy65RGeCM/wz8v8roavF2LtfNEkF8dY9czG1cSU/eyMmlCtFJun5cAoVOs90qEmFiE
	dKQSwsL8eXzCASsSnIc=
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr598027515e9.15.1796028515134;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm746281595e9.9.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:16 +0300
Subject: [PATCH v3 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-4-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004837_237619_30E7F7B6 
X-CRM114-Status: GOOD (  12.67  )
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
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


