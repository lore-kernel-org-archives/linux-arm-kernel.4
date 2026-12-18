Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD88606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXArAw/x;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=AqDNjrE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=; b=OXArAw/xTb5Pmn
	NOR9Y2mhWuBUQTB39K8rdLDRmoOJ2S+SjBjsJWQ++sEoInCVKXinlltI1sNME+Tbvj2drR/Nqg+2+
	Wvhu/2HfFdXHKbo2o/zWAHgYGQBkK/SxBBGKLzhF4CuYhzUmW/ZKr0TmBd+w9XxzySzLMFi2AlSho
	qT0G54zIl8Ip5TIutHp/aQxwW+ape1g94srkv17opwepOzLdTR39sbsyXVWVQYCEndMm+Cwwc5E8v
	qbmZomX86JWItsxs1F2EG6oS5wGsCeWV1geumx4nuMsfU3PmSXPXLpBxRsYsPL1m8M78GN4n4k6LM
	cHrnkrFtbDeR1oJDALIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW33-000000028v6-46rX;
	Fri, 18 Dec 2026 11:22:53 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1v-000000028gN-3YX8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:49 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4636675e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592902; x=1798197702; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=AqDNjrE/GW7vBw5LS3iwDjD/27x329PJOllN+UJdCrqsGDLAqtNuXMCMLh4us3olU9
         6Ng/WBR1pjP+4vzHiZRwTU/2mLRvR8P95Ggxtqk8wbUL0Nw6WHRl/vq0UJiGf8wLNCUo
         qGjL9eXMUcznftzScUcApus5QYy01jC4+bjdZgBhKh3jgox/Y1QXHPHI3UvTVJruRCLR
         ru+U80+mCk5Kwps4gBfd+Ng3gf7fSdlJ3aTrkx5yx+dPYE4ppTUwb/lOzkh6puJHGhTn
         +QS1WD7Qnv9lCNNrejCPJpy3MCQLqf7uRNDpbzlmzoVUht0y02VMZPD5dOd2czmCTg5D
         svPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592902; x=1798197702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=Ve0W0Le+1l1+OvAgYxV9zPd4VxtS1TeS8v2ru4RBEaG20o9ckOOpDkCDNIDW6S1eQ9
         mUEE6VyC/uLe+F0nYyEWvUJzE4aTFb1Fb2Ntw27tH7H6KDN3/zqZy34smRcvWFY9cvBB
         i1AmrTjcpQ6A5kFHIduIypgE1xNibN/YZqZu8OR+s8RekomY4dZ0gmksYfu+lUFRzgdf
         Nx5Kp1ZUUbz9lG7ii7kTAU2QbaayqrHX1cl4VwtL2EDdNReuHnvAvANdeZseUmBJjnhQ
         KKWSUFiEUKTMHb1FwRPWn6EPoU/+xkL0YpRrQi/cRK2tgHZqbpiRBcoNgTfeblfiK9Oy
         vVpA==
X-Forwarded-Encrypted: i=1; AL+hErF9Pz13qsCoECE4qm5MFuMonPuINCjKre8AV3SLBL7KlDrvLio3ALA42YDNoOb5viVrhrApMfP68id8ZNZ0zYm4@lists.infradead.org
X-Gm-Message-State: AB4q+uFYFNStuYcJMly2/vCY4L9nSe0UGglE4v3tXlyNFTMio3YH8iWG
	B/C5U8U1XMVrEZiMWWWenY+WhW1Ftjnhn56QyAq2ECmbZHNWC7DJfrC5cTGhI9OPPc8=
X-Gm-Gg: AZFdTZeWenbDu2OIPaiInla4xjKsO/1whDGhHV48yk69rXZZqItdbrApl3LDwXI8HAM
	rFp9mJRZJl2Z/LgKHRqCjUnRLHI8U2Uab1kNP68p6UtrSBezMQO7NgLxT550jas+bne20k1Kaet
	xIo7ut6wc/Mj4loEK0u5zwk4Ag37fDzJ6AtbMmgzX06hp84rS6zIixvKkyIs9L60XPNOwPx8y9O
	LiNRTH9lx4Ub6007PM+41MDuCX5HbzNbCFte9BNy2AeSo9ICrNUgTI+K/GGj6Fgk59JzV7Mu5gL
	YIkoUSbwxyBI3VOXAmDLz+hCar19gwldMkIo09/F9znXOjOa8Yw8V+ECJJa2ZFC1HtKep420QVT
	9oLh20N5mVcb7c+dDip0Pp9DxQaeq/amokosq9sa8QOWSjz4YJaaqm9wqI7DFsYeVys7gr9enx5
	UNAwr33srBvoCNXKof6i252AT88wIyXiPwCDrLokhlxAMkysnSBrqRIyPXzdU6eN6xY7YnLs2zn
	CXYblAedeOzSY7Y+ve46k2yIJUUtvr3sGD0uNQRfZuTE6ZB3B/LJcGfvj5x7UzowiLBRaRIyYfH
	BWSC0SiPkI+MLuY51AWZ4Xcn1fGLfmAlSHzsfAiU5g==
X-Received: by 2002:a05:600c:2d2:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bd98fec4a5mr103954215e9.4.1797592901809;
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm20240493f8f.7.2026.12.18.03.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:07 +0300
Subject: [PATCH 5/5] KVM: arm64: vgic-v5: Read the VM id after the init
 check when saving ISTs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-5-b4fac7ab895f@pereq.eu>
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
X-CRM114-CacheID: sfid-20261218_032143_971772_97F9369C 
X-CRM114-Status: GOOD (  12.96  )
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

This is a correctness fix and not a real life fix.

The vgic_v5_irs_save_ists() function has a race condition because it
reads the VM id before it takes kvm->lock and config_lock and checks
vgic_initialized().  A VMM could race KVM_GET_DEVICE_ATTR against
setting KVM_DEV_ARM_VGIC_CTRL_INIT.  The vm_id would be read as 0xffff,
but then the other thread finishes the init and vgic_initialized()
returns true.

A VMM which does this gets what it deserves.  But the bug is also easy
to fix by only reading the vm_id after the vgic_initialized() check has
passed.

Fixes: f9846846c4df ("KVM: arm64: gic-v5: Implement save/restore mechanisms for ISTs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..a7604256fe80 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1388,7 +1388,7 @@ static int vgic_v5_validate_ist_attr(struct kvm *kvm,
 int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 {
 	struct kvm_vgic_v5_ist ist_attr;
-	u16 vm_id = vgic_v5_vm_id(kvm);
+	u16 vm_id;
 	u32 statusr;
 	int ret = 0;
 
@@ -1406,6 +1406,8 @@ int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 		goto out_unlock;
 	}
 
+	vm_id = vgic_v5_vm_id(kvm);
+
 	ret = vgic_v5_copy_ist_attr(attr, &ist_attr);
 	if (ret)
 		goto out_unlock;

-- 
2.53.0


