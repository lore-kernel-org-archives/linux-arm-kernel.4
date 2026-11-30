Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B34606A697
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhGCQHkt;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JGgIOF8V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=; b=hhGCQHktqkyfPX
	I17A0AAC6WeeAWFcap1Rj5UwBWNxvol8aLxvoAxivj5oPtvmHQhg1cqgd+JNuBjtk+3LzbG6b+5iD
	EL/3hTpQFRSZ0O/CKMgQbXVi6GnXwmUbMPP9UUiudpq0i1F9pdECe/nQ/34j1SGl/Hc7o3SG1gtdr
	8RCMNo4mk6ekDQbSVL9JM3EVxhuevguLe473DJBuu8W1siFW/fz9dNn841mQiXkZNlu3eacJuX8bJ
	LrqjQ8O8vTvLetxrgcoYJTJzrHunqFmSH6sSqiROcyG6RERrbUK6ivGToHuNZq9CDmlKqgexFgQ0o
	iMgAUmoQSTw4M8FOp7Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3v-00000003orD-1X5f;
	Mon, 30 Nov 2026 08:48:39 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3n-00000003ooG-23wl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:32 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so87637025e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=JGgIOF8VyUH27TI1WnJDsth9rMuXz0OrCoGwSAsBJ+Dp/zB2au+pE968E4F4aQYsYJ
         /1bpwIpGQtZORJYL0Q3YKZAJU9IuWbJy/4XWV5v4UrE9HvLJNF7567IwCCn21/EKsjUf
         zp/c2MzrTCuZhfrXq/5VI22SNREV08PAHZ8Gd5dJS3jgg0LrunUqIRH7jJLsNwGG8BrQ
         IuLq5oAUxnHeuuPhenAKA8vBuiDAG9JQi5pFViPB6vJdW463PaM1lRYWAtrJ3Ol8/Sv+
         IZMF5zwZiNQiP14wqajxuTnicfE2L5RhDVCmBmwpZ5FAgixdy8YPPSwsuC9oHxkW8Ekw
         B1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=nCR9IzhbROSNywhsr6oMuy1+kv3AWo0gHlSG2ME/Mk8PuaP7K2wYReZPZ//+PCfxF8
         nz5T0rvByiwyg++bWddY3+Imooy1ufYwjXYDPYQN142dkyNq1NOu4D2reoVWTvecjTLW
         VKgkgm+GZ+OKgDOhHGK93jkY9ux8ghcf5Nl0l9fK7AuS5v22JJKCPutc5AD07KjTeelS
         Nx4GjC222wlVuxQtGYch7iiUcFxEz1Vo3Ocz01quADAqed0FpqcJOK0YYpMAroTQLb0f
         1EpNKwaWRujzNKfVtjdK7MF04ZKcGRg85Qwyjz4FJpPQk/3CfqCPOZQlBgJoSff0XrLH
         O5vw==
X-Forwarded-Encrypted: i=1; AL+hErHdLuvTmFJnY5wSEsfcsoeZW+Vky19yYdHHuN417ep/CeZp/i6xmIbgXbYLUvrnC+4qqn/jr/OBLmX9IJ8aTkjV@lists.infradead.org
X-Gm-Message-State: APuU4Z/B6O4WjSBOw60ajrWfgKR7fDyTi6EFcWH4aMY/aH0IR335JgO8
	dJtDJf9xT/T01fiUNwnyMF7IUjbgCQ/GKI720qoSTaacwVldpt+G4pvvjLxF+nPh1y4=
X-Gm-Gg: AZFdTZdmsVwWDRZ/Vx5RBXr/AM5NLEJIOgTDTEn5WNtOwRpi8lpyt9rAYHwu5njoPRx
	s95dV6W2D5wFFq0osRAtV06eCRBzq4dv+Mpc12n/VnPhO61zIHtVmxzCWIneloA0qNb7pG0ESwP
	suH3jFj/UjJUKVJQpdOuXy7kXlk1e2CAD1pyNRbhxVfOED2Oz5zIg2LVjY49QAsnllhLL7ga4PU
	YAI/vHXIT8jUWGgyqPDyV7xw1PC2rHYfNe0z6GOFI+iw0N9BU3SGO7Ty7vZC2EKa4NMC50xWA3X
	UBJ306PnaTevp2t+3MHOCULZ6Ayes8p5pnoRn1TJnlNh9TeUkiVWw0tEHJ83c/tep8NvAkGV7w7
	ladloPtGHpgvUfdMGiakEWnzr3FV6uFhi5QDjnqSFo/d2ELJ2dsWISJQEQipMa/SQjNQfMh+Hs+
	zQtTGiyg9pLey9AcsCNO0zPdpbp0EVCVi93wiSCw4ii/QWKRxXAeKCfIJSUzbFnR8Y1EzrwJvkk
	N+kYIa5lPfBA/yLjEcwaBhIdjuq9pLrt9ViLxTeJTj1tIWgDLASVL6ke038DBnuIGp9S3RLl2Ot
	5J+AuwKZPYTutWdxZ4k=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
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
X-CRM114-CacheID: sfid-20261130_004831_554996_E40CEF59 
X-CRM114-Status: GOOD (  11.61  )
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


