Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EA3606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaLkIOeJ;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HMDB4MRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=; b=YaLkIOeJB8S4KU
	SN4KEK08dBzO9QNvOL5Pydcmk5YK99Z3U+SxzqXZway23t4fjpwUD637/7gtbpmmBZSGKZLQ5PRMM
	Dfcb114XEsCM6Z6zbJRa5tnpXpq7JvbLuAYqIQOF4HSUhd1ARyJ6Udn4R6ZywHnC516weoA+BClTB
	uhcStIDI/frVUTWjtQeS4o5JmfRCmMcyfS50uxGSK7viTNYOqtfZZp1BSnCC1X+br1YFd+hXZbNfl
	2ZvEb+oXeck784Vni6tk6VGy6m0V1s4QOH0fwjwkK1d2iBClcgjC69m8YsrUeFPfxOH+rKoJKQuK6
	KZPZizUbatBdd87cqlrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOy6-0000000HDFQ-036P;
	Fri, 04 Dec 2026 08:48:38 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxz-0000000HDB6-1ARP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:34 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5957175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=HMDB4MRWW5UL1H5IKHLx8JWs/BsGg+hMXZ7ly378UcOrzw1UFSAf4kxrcYKKeO61Ay
         lVj+0H+bl6r1SU79r/NtIsbWzLHfYSEvx9zrIfnhAzLByvOes/msxdjp34tnKuG+JQ8V
         Q8eGALW1rpICzJtZq1qKEtK2se4mc1Xk0k1d+WtdB66+mwAG+vylMPDhKKQsskiimbsX
         /N1DPxzIseWsb9D8bHB5LmmshzFrjisniXzR2azJ8V27LtvnO015ZC+W8HbwdbDXuRFi
         jRKMqZHx7Ni1yfBEP5whCCa3SzqvYJ5v92wFf8PYL3Z3tPpQrDlbh8KPjATeIf6+c2Rc
         PBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=uELVlZaADPQhtImuVgk65QxwSK3Ce19Mp2+KWlw6r4UwHpVxCTe7jf9TS8VoMsTQuE
         snNarPQGKwk9mbTApj2udPh5SiPbIkbWxj6OjyHoSA5hJTZOj1wHZJGErQBtPqOHdPOz
         cCCnC5ht/jJosQ0d81EfC9F6uOqHuWKh8niWLQHq3UG9/1Mqot5BRUcmyc74INhmdWtk
         9EfUonyRp67d8qD090E69eLBWV6UyKU6pXYvQ9NtwARSvmEl+xax1cU0uSj4O6poiXYY
         qWqRTJ02Whe8DOsOU5GmxC2ai+CfpWFJjcEM78jvuNt64bPCdBpoxkAcuYfvOrzSMIUG
         Djtg==
X-Forwarded-Encrypted: i=1; AL+hErEfkTAdJrroIxg9Ico80QbRyNbGAFbzo5FGEOOMBGru4ndQQNYZxdQ5LGmMqEGEy+2fWj3TQSkJOFT7KMUqgkd5@lists.infradead.org
X-Gm-Message-State: APuU4Z83tlY1aPD41mYPTbq5DUyOY9mWu52vcki5f5O1eEaxY20XcaNZ
	qkKKhIf1tdZenKU0W0pUtXHJb5hQs2rI+NHQS8x0QHZnkdz67gVcClR/JZAdYpsMBNY=
X-Gm-Gg: AZFdTZeDbkNCixChxLOTmS4hKHSoMaJGany9Fa1DAj/QNo0nnD8W9ldRk3amXd+ZKGj
	IipfEte601mCKEtyZIxhs87XA52QIKV2zzei8JSVUGjWH5j8hTMFHzF6kR56cF85m2uP/W/4GXG
	MMRH5nS6pVJ7gSGFeXiZtrAjn3IYrpXz+CvTgirN8Rqe06LROWJFStKjC4ALiBgWn7xsjlpheqi
	RESfFGDqb9duXWy17+wEy0lCDYd2HId/zj291orDtX8T0q8CoIliiE3aYDw7FUZQUs2bo3bFmpf
	alsxF0j1pqxD64anJOXW2vHNIIr1Agc/5eoQU7mak+Ul4yRGnibywSsdHjnnWEUCAoZaPBc/phZ
	LcIegk7ksHQWbyV+k2VBQ6vWF0o7lcwW9ZDzoziE1M3kKxd9YeT/POUtwwv4DSXpJtiU44OYU/2
	+L1avFaw2bg47LO/ifMkQMRhBa3Zqn8EjRBgMht1XCtTq3KWyZTZZxFxeFzZi7i0WNfDeo/bMQ5
	bZSgPK7+yzA8ZOkwbvdvbO/c6B+6BQ5E8dl7KDjqPgIqowWZ1nFyVCSuzjtObh/eMkOrvz00pq2
	fssmT8Rz87alIZvpmcuwRDSAEBfvJLB8qHE2c7aD
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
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
X-CRM114-CacheID: sfid-20261204_004831_477560_0461E661 
X-CRM114-Status: GOOD (  10.35  )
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0


