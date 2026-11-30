Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E79A606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mUyZLYiA;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=AdyBcmES
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=; b=mUyZLYiAeifFPj
	5BnkAC4A020BZScpX79noaNI/TmygiYDrL/FrhkTQ5jjVqwzG2ZC4oeuuV0w3RbmH1ZtEHtYYD20V
	VnESZfLYAI45c8IUwupZLLOcg0yYg9VaP68O7LmFFus2Hv9UtQ8dAISCP/a0Te8iNPQX/GTJ5X1em
	eP5VbUikEECkbDNnwS2HYvtErlVubaYunyywgs+bDIgn0Z0ekm5Ou2yKmX4+iASKgGlz/882efI6c
	oz5myxb7CIL4Z2XEgBF2ugCRO5+92/Mo5nkqTduvAo0nRZ38KO2d4osFg+Ub8RNZEtez20yUVAFMe
	MRWc3X52sJNDJBq+H8yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx4Z-00000003pGV-0mZh;
	Mon, 30 Nov 2026 08:49:19 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx41-00000003ox2-3YyD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:47 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so96304555e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028524; x=1796633324; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=AdyBcmESuQz42qC/2e3j4ikrwC0EtqTaMpr//FvxkXBaSGtAc0trGTg6ZjVLqmLGaF
         +pGLF/Er4RMNfjvY/81HprZ5rpM6HEIRCjD7pIgrkstKde3v0+flUciW7wN76tr4GZqd
         bx64onjW34jmt1finIjqorcMhphR5Z1KsAnzFgIzPWJM3QJTCBI2hNRKphewSZwfPk0k
         ZIT1U1Mo2Xd/Pu30hArCnEvKT6iFJnxrRumZAPUzoYbsjldgogdy4YBGURWI/m+dVlwO
         tgyXmqmqmtFYVdCHIU5gsuLskYAdfE56bdk3LmZnB5/dsyFz/wGK2A7j8WyLt5fkbhGF
         HffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028524; x=1796633324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=JPnrFKBXomGft+aFtWw81xjWCufpYEksDxci56rw/YwrZkwTy/x7rPnBemgVgV6g9m
         j/2A66OYALcx6ZIPMoUljGs2HFrwFA98bJ30pLxJ15lJrLFBebgAIsn5rtK9Uu8w4jkz
         E0NoVjTZrTF+QY2Vw35EwdvmNNvyR1fbiYMQc58vyuFBzfoDoXUHfv47TkSpmh2ZyVhY
         arVuVBVb1s8nLNlqnzO/okD3OiAdARUnBxq2cfyBDPJw3vaTBqXuOWoympDwUqU7X6ze
         w/fMN0QcN5EnsXU95pYvH9J16B0w79OH0tfkSmJ6teg9VPMLR0JFd7UT5N6JHTiUdUDh
         5dKA==
X-Forwarded-Encrypted: i=1; AL+hErHXm4qhCoOlhdvnFdgvq7RhRyYhMoc8+mUqLzZ6vWv0Kq17UJWgnyQRceJL6F9r372W1eNRw0eucbiMO/0Y8uSs@lists.infradead.org
X-Gm-Message-State: APuU4Z9iC+0okAG4eSHoUf3wcvO16wlJySHMuKAr9uPKug/PMe97vBt9
	jKvQzqpGJJQDWG09kw1d3FAx9sPErdS8pbSnIVKuMFBqkfTozgKWzHMLNL4H8Q3QrxU=
X-Gm-Gg: AZFdTZeHa1KzWVhrKw4EzTH7KjbQfpp2wr8BSlGquPqCeaAQOu27kPEwWvMbqDcqpwn
	oeLs3Cmu2Flez2XAbvjgt9YsSqdt+xCd7e+qcDTn1HAhhA9TbbQg9fZx9RfCuO+IyJFLftxjqjG
	+z6Itp88acS1HqzobRlHp9hPzrS7pIeEkRp8lXPKYNN1YnkzHA315XQ3R38bupnxzMGiNM7vWeh
	GIJmwOPQmCv3U0HKrGy7dlux0txTral3Fo8snu7f+o1BaoxUM//Z+WklK3hkYWBwVHXDDmVicd9
	1VBtZj0mQaC5G8mclcuiSeQ5Oj0nSAxVmT8HTmlTMqtyjTV4P6Lagv3uqGPQCzpYs2/uI3ZRD4s
	J296Qlu5XQS2jsqb8n0OpKri7ryiLpdF8Uk/NJS6be6j3Oa4H4tT1toUxwJykxTi6Uq1RFBb82Y
	sMeNAS8mLA8ELwYZmhrJwC9WFbHEoBpidsvJNyLyxKn7DG2sICXEJ44rCyHUzTUP5cLEeksu4TL
	DDC88EKa5I7UXp9spmx+mh369JdoGLQfOOxCFOPrLKbXEymXcxhMbLiU7cNbsKGIH0lIp7lEk21
	GZPU7WIFm+yCdAZMFC4=
X-Received: by 2002:a05:600c:5246:b0:4bb:60ba:49e0 with SMTP id 5b1f17b1804b1-4bb88930707mr690379695e9.26.1796028523703;
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm966400675e9.2.2026.11.30.00.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:19 +0300
Subject: [PATCH v3 7/9] KVM: arm64: nv: Don't deliver a pending SError to
 the wrong guest
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-7-864856664b26@pereq.eu>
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004845_909044_FEB90294 
X-CRM114-Status: GOOD (  14.59  )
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

With nested virtualization, when we inject an SError that the guest
has masked, we set the VSE bit in ->hcr_el2 and the CPU delivers it once
the guest unmasks SErrors.  The problem is that the bit stays set when
we switch between L1 and L2, so an SError meant for L2 can be delivered
to L1, and the other way around.

When we switch, clear the VSE bit and set NESTED_SERROR_PENDING instead.

This matches what kvm_nested_sync_hwstate() does after every guest exit.
Then kvm_nested_flush_hwstate() injects the SError again and decides
where it should go in the new context.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/emulate-nested.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index ee71dfc4b861..d1446081fbbf 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2792,6 +2792,18 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	return spsr;
 }
 
+/*
+ * HCR_EL2.VSE was set for the context we are leaving.  Store the SError
+ * instead, so that kvm_nested_flush_hwstate() routes it in the new context.
+ */
+static void kvm_nested_stash_serror(struct kvm_vcpu *vcpu)
+{
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE) {
+		*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
+	}
+}
+
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr, elr, esr;
@@ -2823,6 +2835,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_disable();
 	vcpu_set_flag(vcpu, IN_NESTED_ERET);
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	if (!esr_iss_is_eretax(esr))
 		elr = __vcpu_sys_reg(vcpu, ELR_EL2);
@@ -2909,6 +2922,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	__kvm_adjust_pc(vcpu);
 
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	kvm_inject_el2_exception(vcpu, esr_el2, type);
 

-- 
2.53.0


