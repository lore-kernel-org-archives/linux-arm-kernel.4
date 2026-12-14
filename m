Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1569B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MX6aRXTY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dUgkYI4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=; b=MX6aRXTYLHnxYjbGvcDvnzS4ey
	eK7Frz/HDD3yhKURMXHsKxP6KpqKU7KVBOB9R2PtXV4tcUSwMfiMuRR7DGtws5k+vB5JCY+q+S7/d
	hjZcYEfyTWKTTVv62tMWokLD9OW7VpA13SFwS9JBJL7c1a4xSwT8YFXpoc7TdugkEYdF4oYj/IL1n
	Vetj+NNzoq7hz6DlVLtk6DmvzEYaXz99Q72vyBp/RJOSH15RsCNPMtT/aiXkGKUF0ktnZwAZ0sbbA
	p/55uX6faWyCJW/Yev9dLW4oPqf0JTh2n4iu0Ips8CO+0UwF8zqHDcFJQdMAG8oYB89kgYNAkJ9Bw
	Cw2uNKzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFII-000000098Ac-27Jv;
	Mon, 14 Dec 2026 23:17:22 +0000
Received: from mail-oa1-x45.google.com ([2001:4860:4864:20::45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFIF-000000098AG-1h1o
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:17:21 +0000
Received: by mail-oa1-x45.google.com with SMTP id 586e51a60fabf-4eddb5e483fso41102fac.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797290237; x=1797895037; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=dUgkYI4DXJWx3vfRmAyXCKcDFwXrFgv9cSqSoukFHOMjmc4wS1g3zVFn7a0Ibyn23G
         x3vIU17kJOb6pBLPDtyleNbKykbPhREjoWj4JHJO86mBJp9Wor9Y23pPwU3ugiH5yD7V
         jPj7ms/WdkT/H1ZASsoZ6rKseYDc7BoiITHXtIn61OHKHOANv1AvSEikAVk00CBYamM1
         LMJRqgDc4oRW9p8LROjx/9C98uWv2Hlhm4O0GhCyu7+yLjoCoXjOLYYg8rgpe27MLdQv
         uRh/2Vg1Mf8ZcUQfxwu2f5jNUQuEgkXm4MZR9CE68iyu2IxRM9Og2Xuv/GNccEn2Q79d
         F1JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290238; x=1797895038;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=NedtZKNf+Y7UEdOJX/JiA/WVmO2VBpXd3BtgZsPcWDbbL+DgW81TiSt/MQReGNLbmG
         FTEQxasYYA31JCW+W2MSf8wroQ56wGfFUYx0AvUasuFWkVk73xiaTQsG0OjLJ7yD9wZh
         uL0QV4nJfZWjHTcPnujIuj5nIngKITFGMrs2DjiDZCCoFhrSrcWBx2kADVlCt+XsOBmI
         COBHf29lDWw+wInIdtJueCHNAe3bsLbMkDGV8hkK+quhIYpb81NWmCrdyMvd77ZLq/6z
         +Qhq4GWOo1Q79Z7mWkh/qhd3FLCqAgXSEGgxxOd/uLq8poQoYcmo+71txmyO2XrOFYDm
         O3wg==
X-Forwarded-Encrypted: i=1; AL+hErEtqwae4L6bKjkEDQ63FJTtrXff4X04YHyMWhC+a4SAfzjCML124Anx9ux5h9M9Otmx7NS2Nk5tPpMOHlAFH8fZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+vaHTHqUE9dHZgI0g/rSod1XlHvHVzx51JA5iZ0N+E0gHSMmb6
	TNrb/9dfxchEs/SWlMOUF0XdumsP8GvcGZ3M7mkGPlVsYplcYfSkZwjWDCqmfPDqMmoY2ddqGpa
	gd7FdTCuwiSF2UR81xMfYVxqgXQ==
X-Received: from jabha51.prod.google.com ([2002:a05:6638:6bb3:b0:624:483d:4bf1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e00f:b0:71a:f0b8:5dc7 with SMTP id 006d021491bc7-71df9e9ac26mr208358eaf.8.1797290237426;
 Mon, 14 Dec 2026 15:17:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:17:16 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214231716.2552730-1-coltonlewis@google.com>
Subject: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_151719_977347_339161A0 
X-CRM114-Status: GOOD (  12.63  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With FEAT_PAuth2, pointer authentication signs and authenticates
pointers by XORing the PAC into the upper bits rather than replacing
them. For kernel addresses (bit 55 == 1), a valid signed pointer has
the bitwise inverse of the PAC in the masked bits, while a canonical
address has all ones.

kvm_auth_eretax() checks (pac & mask) == (ptr & mask) unconditionally
before checking for FEAT_PAuth2. On FEAT_PAuth2 hosts, this rejects
legitimate kernel ERETAA/ERETAB returns with an authentication failure
and accepts a forged bitwise-inverted PAC.

When kvm_has_pauth(vcpu->kvm, PAuth2) is true, compute
*elr = ptr ^ (pac & mask) and succeed only if the result matches the
canonical address cptr.

Fixes: 6ccc971ee2c6 ("KVM: arm64: nv: Add emulation for ERETAx instructions")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of arm64 nested
  virtualization code.
- Patch, commit message, and QEMU verification test drafted with Gemini.

Testing:
- Verified under QEMU 11.1.3 TCG (arm64 VHE+NV2, FEAT_PAuth2/FPACCOMBINE,
  CONFIG_PROVE_LOCKING=y, kvm-arm.mode=nested) with KVM selftests
  (hello_el2, nv_vncr_abort, at) and a targeted ERETAA/ERETAB test
  covering valid and forged inverted PACs on bit55=1, bit55=0, TBI1=1
  tagged VAs, and VHE vEL2->vEL2 fast path. Fix not yet tested on
  bare-metal arm64 hardware.

 arch/arm64/kvm/pauth.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/pauth.c b/arch/arm64/kvm/pauth.c
index bb6c42e780583..299f44deaab12 100644
--- a/arch/arm64/kvm/pauth.c
+++ b/arch/arm64/kvm/pauth.c
@@ -182,6 +182,11 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 
 	pac = compute_pac(vcpu, cptr, ikey);
 
+	if (kvm_has_pauth(vcpu->kvm, PAuth2)) {
+		*elr = ptr ^ (pac & mask);
+		return *elr == cptr;
+	}
+
 	/*
 	 * Slightly deviate from the pseudocode: if we have a PAC
 	 * match with the signed pointer, then it must be good.
@@ -192,15 +197,7 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 		return true;
 	}
 
-	/*
-	 * Authentication failed, corrupt the canonical address if
-	 * PAuth2 isn't implemented, or some XORing if it is.
-	 */
-	if (!kvm_has_pauth(vcpu->kvm, PAuth2))
-		cptr = corrupt_addr(vcpu, cptr);
-	else
-		cptr = ptr ^ (pac & mask);
-
-	*elr = cptr;
+	/* Authentication failed, corrupt the canonical address. */
+	*elr = corrupt_addr(vcpu, cptr);
 	return false;
 }

base-commit: 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc
-- 
2.56.1.987.g2ec0ab4260-goog


