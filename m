Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43311606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cu80EFof;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DskKR4Mh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=; b=Cu80EFofnBmIjD
	6Cfus7F8uasQjx+ox669cQN9qN7QNBHuhs6rmOZCXUX+q2Rx9Cry7HulHQXi1lytgfOVR+IlJ6hev
	hRKbvF3WY60TGaEvqE1Zh3pFkxnPGMZtfJ98l177lg4prs7ANAt1YIjkvGnOlI18hUexT5QeObEKv
	MRPHDU9wXC5jg47BxGbFIvr5ePeNSoann5NsB6JiXLxMefmy+4lZyz5k/6qCoZKK8jaRoVRoEHcj7
	tz6Hy39Kz8JJNneHLq6YQYGGQP4DxUxHhN7pIMSAZVz8uzK+XcV0z+PLtdK8NcEZJsYdeo4u66XP5
	nAavn55z8ZQZvEmBlo/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxv-0000000HD8s-2LNC;
	Fri, 04 Dec 2026 08:48:27 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxr-0000000HD5t-0Rg2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:26 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso270563f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=DskKR4MhuJKjIl9mZi50RJLPHB3Eg/ph+uvrWZHd7PbmhVor/8fU8S1/oMweUrTVFC
         dtJlf6NVcCly1UAgI/gF9ti2Xb883vRUYJbmMobATKCoX19I47g8uZbM0hnizqboENFY
         VKO/ihafyz2gM130H6pzfpieLW8W9CBzxYfxxedcgrL+UC4h9SlepVgdx/n757+ouGDc
         QSYhPaoQHseG0AdjRMrxIGzMSo8bdSFQ5zE10G9PDQ63NWQW7rkcvrBm9XiMEQ6M+AGy
         bG1rFIFW0LtSapjq4o9WCsSffy0ggllQ16HXBNJ4GRHbtTufqUPA1RDxQDo7mBcE1bDN
         Ck9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=Kn2H5xYz81ohjlF3QvQHGA8xPHgM1i6L/1cYlUZ+q1MFBgyY5Ssi2Isl+GZYfHnobJ
         ti4YxvaY5GwNmP0UYiTuQSNwyf/d818v7jL0i60V82fbblC451XHfhb/kCI6w86Cp6uT
         UtUIofuJPwzvDZUK0A5jul7MUrjrJF3LgAA5sbfm4MqQQfeacl/D1K6Lm9wjHMQpkctO
         B02ExdfOWON4vS306gTLXKFjV+1ANX/+x8A5kVxzK/aoAT015IFLsy7kRplUWedQiDpk
         AWS7sAWXmmeprkbMtFjRE1R1TT81O3co25J6wi6lVkxlNH7OUVpRDZxtX1Kdmt/za79y
         6FzA==
X-Forwarded-Encrypted: i=1; AL+hErG4z/g88XW/LBjK/YvsaHkajCVnep8qwKLBYT7QDqfNOzbWxfDtm/LkrauwZLggmaV2KefCDcXoAbU+m+UTowGq@lists.infradead.org
X-Gm-Message-State: APuU4Z81spEOX/4maTSUvy2O1wCNAvj4TatEnN9tuwE2XoppqeCf8PG/
	64oJ2P0g9h6ICbIhG9od1cfJh/dm0mxqNELePjGlstjbR52iy1nUgmMP5fx/exAUBiE=
X-Gm-Gg: AZFdTZdxNPStmHkLT/VaevRBVhrAKhV7LAgkLJEI4fE96Vdz5fPTdi4+wX2h2qvV/D4
	UV4FF30GkuyLy9isM1ySh4C8WcnqynNawnab1UZi9oP1+kqiLVsSQK+ahIQgaOoioxoMxRJm/CQ
	SUUBUay0ew4NUomsVenP+ghIxuKDuC0mpbXtmZbSMvJ49csx7LQjoPkgIkfBuhs6MlY6yCPHKqr
	9KqOmXezjD22JN4hCe5g8pp1sdTnNkbKlB6IOHyTJGZqJXhsZTNeVYeocfBMwcgFlP7Xd+yEfJT
	Z3VzJEyf5B0hTmNB8GLyexb4K4U0ggVNRLYuNektsgE+txVOKd2GiixMsUpZMVucsJS0jzGfBiJ
	VsLttgQGomg1S+XsKf/2jm/kSq7gvsTs9cptFXYCzV/DyAu/aBosxz/xtfl48kGq2NPNNzWR7oR
	ZjYIJKpltatGwYgalf/wuTx4DayZCtiVOJLhpN4ROo1I7zhjDifVOb7wD0qim57XK8M/GTsGeVe
	18IUGBhZAynRiAJ5WHqIqHigXqWYIYlK2gdzmCOCVPG/2qxI1ZjIoN3k+6URL8uFafLMGuUu6gb
	Co48Mar/riw8g7fGh4A=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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
X-CRM114-CacheID: sfid-20261204_004825_446403_BEE733C8 
X-CRM114-Status: GOOD (  10.69  )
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

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0


