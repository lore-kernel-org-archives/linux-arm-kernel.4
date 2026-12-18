Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D471606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLU6p7Y2;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=LYm/2yTT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=; b=BLU6p7Y2y4zKks
	+qIyOdoUhzU88wtntoAswvs76IuBfdyzsI9b2VTZUQGqvrEGQGIAWf5p9sf313ZfTp+Um3kMoIoTk
	DlJz1upDjbHoGnlaQwe3g4Jl9/RJSJwo/qmjfVShjZHG2Tavi09iM81nxa9DwQHpZR1YcSMDFE6ZX
	daXMtD3bwLEXeNiNbK/XwE5tIIfTTTZ55fZVreq+64gzEL+/ZKIGf2qU2AJEsP1JJQGNidUrYXfpC
	eTh5xOOHm3hKTw+TbwhT0VKzCDts3t6rxSKW7xWHcanoNIzhk8StAIktATID5u8wjRTtMsdQipzBv
	1ovJ25lPKDCqHr1PuJug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW34-000000028vQ-0p85;
	Fri, 18 Dec 2026 11:22:54 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1s-000000028fY-3zvw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:49 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1433764f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592899; x=1798197699; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=LYm/2yTTRfrz8ScWhx9+RBL6Of6m+9E4w3AuupNTSerJebim2NVHmf+eUnyp62jRHI
         dfAm35nNLfN5lJVONXJO04/vgPz7lWqiuL5xulxB5ViXaiouPpF36u6p3b5sJErMYEuE
         YvSYfEbWnCMe7tAoAK8ETw9LPhdOIMvFohpGwiaLOMv/OKkD1tBo5VOHp9rRm4c8pBmq
         g5LriVwMXTfzzXn44nbH/6FKVBG6+tDTvspTz+mScK4oB/nFWW6irPJjL1bWun1urTKi
         jkTFmr+MB+0ViZfU/Xy5wRWtbQ7i9hxu+K04Z0gRcY8IIM6xXTRjgvRwOA31aebWer7A
         /4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592899; x=1798197699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=A+QoyN1Dce5IjOGcs9bc1O+lirGpXKZh9K6rH/o6wJtbFUSGJXerRvGRO3ZCqm1YJt
         1vp0/KRHpQekUtTWbo3cSPzRsa1g6OuzSHHamEgOHxmqx/BJeudKVbUtCAbx49t0MmjD
         3oCcv7kT9G4Yz13/c8RTtYgWSTQ2/nPZnr7f+rvEgj+gJb/s/GiftQdHn+lpcVxRRMw3
         m/gY6ZmRI2PCMJc1TFZOrenz5ggbDqNIBTK3acBCw0n9UUCQtolSXzuDBlRL+rAUBrkS
         Zcw0P/3vWHK73uL58rzM7t4NBWlPt3HoFsxss+Wq7AZqKP5rOHm8PFLIuyR8SNbxlvmv
         Wzeg==
X-Forwarded-Encrypted: i=1; AL+hErGpQyq/9/j0gYTRejMtgjQ8Fv+DrWU3LPnhwUOnM4OMFaF2rO0BtYDciebZfzJa7o6GEGQ9qr7jCtutF1Y/seYs@lists.infradead.org
X-Gm-Message-State: AB4q+uH/PE3+ZYII2rhQdAjrkiwjqqOI0dxnuxPpnjfp5IRlInfNKbj1
	Eenx1xO/CW/3ygX7+hsHTA/MKXKWrXk3ByBcro9U6b400hNNULaCgeeu3jSKUlPlcQg=
X-Gm-Gg: AZFdTZcsp6dGX9ytq1i9gvu0zniXKOC4BSdBV3TreIYGplFmAVxV2ATniq6PdPSkH1i
	RaF01VurqO32F3JHRFlOGjeJZE9bFnA9cUX7wGQNfKSNHPjRuKuTpTOAt0fD7eI2irrU//3NDgM
	vm9zTi6MCs9wb/2bOrQSNtBrM/mq5FFKSx/ZQjn67gMj6dhiGFHCrCxtIx3DyecV6HQPSPzSTEd
	cGtMYXMUi0BBSAVOUirhrMYIA+/ay8d4BBpy8BDdMy6vZ2h2ABnnuemOo09Kiqc+I1obRRUz9CA
	ZVkpNIGdESsmIa+5SNaaDZt0fpyCVO64dc2FiF0eQKLseSKUrUkPWeDxK1XQ+2tY+NGaD14VEBw
	l7i/AeNUxn/8wk0h4yARigw+UVNaLRETWQWjviXsT54MWpE5yVDG/Ty6Xp9L4biakckkdWVPI8X
	kKN/+SP4NejyVc6JzdM12PXVeGCY6qIAZvKAeqRz5yCm+upj/0BScQDcEt5kfLceVEO/MNNNQGU
	6BdDA6XWE/jQpPhXBlieh8iV7tmirp1X214OAEQrTfwTRDaRb/Wo12aSh1QE+mBRaaWtC6Hozoi
	6UeNVM9KHX2meeAKea1h+He6aYzw8den87IROH3PPiMhc0N4eTVW8legkgVURy8=
X-Received: by 2002:a05:6000:45ca:b0:4ec:278:9e1f with SMTP id ffacd0b85a97d-4ec1df53df8mr6600235f8f.12.1797592898865;
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12308885f8f.18.2026.12.18.03.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:06 +0300
Subject: [PATCH 4/5] KVM: arm64: selftests: Update the mixed REDIST_REGION
 and REDIST test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-4-b4fac7ab895f@pereq.eu>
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
X-CRM114-CacheID: sfid-20261218_032141_646778_F3ACDD75 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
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

This selftest checks for bugs where we mix the old
KVM_VGIC_V3_ADDR_TYPE_REDIST and new KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION
redistributors.  It registers a REDIST region first followed by a
REDIST_REGION, but it uses index 0, which is rejected by the index check,
not the mixing check.  Add a REDIST_REGION with index 1.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5752ddedbaf8..fbf79032d619 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -237,6 +237,12 @@ static void subtest_dist_rdist(struct vm_gic *v)
 					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
 		TEST_ASSERT(ret && errno == EINVAL,
 			    "attempt to mix GICv3 REDIST and REDIST_REGION");
+
+		addr = REDIST_REGION_ATTR_ADDR(NR_VCPUS, 0x100000, 0, 1);
+		ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+		TEST_ASSERT(ret && errno == EINVAL,
+			    "attempt to mix GICv3 REDIST and REDIST_REGION index 1");
 	}
 
 	/*

-- 
2.53.0


