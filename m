Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42167606A696
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HDTFOkZb;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oVY9Dhf5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=; b=HDTFOkZbbEHJda6TKcvM8pHv5C
	j/F5iH1WkWmpc0bx24uk+h64WeGYo9I3SyzjEoWefWaTwSwNSGQwZIKpSRl8XxTokbmTPXanFYsKC
	9AL2+MQxX7+ymw3OiCe/9BL4a9tUiM0cbkEoUHGyh62/60OV7Mdfjrj9Cv5xpUcGRcJMSss2xsDDu
	mz65TtT1j8XvKNUEooN91cAa0QwSI9TE/brll7+UL46JW32JjGB52g5kwmDQdrbT91kQkwkhQlUoH
	w4VF6H+q4dhqsnEdOK4PZBwyjQvzRJkZF//LA/fwFcbTt4mqDJb+01SFxazV0RdkiAnqemS64rKq1
	+UarO0qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWj6-00000003xzF-1Iv1;
	Tue, 29 Dec 2026 12:54:52 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWj3-00000003xyS-2Zei
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:54:51 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso50709725e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548887; x=1799153687; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=oVY9Dhf5tf71+2+GpFcV7Ryb+9T9dUy/+kdjX8pqWhj8VieXtl4nO4fu0QaOKCWvC8
         JDqdWvnZDNfvyLUJU5/r3LWuI/45xvyvvHvPhmTb3XPt0V1VNnj/XwgpO/bvB6bOC+Lj
         Qi2GYZd8JLkWWzBNVpb1Wbp2rKhokcDF1ICVapAcXn8ZP7k1SsNRHBSonfjc9LeURuCA
         xgDFgCqMUw1VgDdF14Ah3eyPAFYW/L6PKxtZe5LFGUIJgymCiylv0DxBIDFpcir/YTJk
         pSNeVi8zuNhfkXDrND7TiCs2m8znMqfdjFs62ElTtYeBEJuYMj44kcBIgDGzgxjjXkB3
         dNxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548887; x=1799153687;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=YVkk2CpswuuzcfRlAAP2EScUAF0uAMNsrKCCWlzA6GwNkmT3Z57IBCwofjHT5lOIL1
         u5T65RRd9LhWUx9HpDUhkAVScJbvQEMQc1iZ5xCCqustigmCEel5J/PUQn2wgIxVMUs2
         HKIJgM97Q7y4leEd8KY6quvXfgwzkfkVAQove/qFzd0NelwLnuGbJ675bJWL694YUzLS
         0oIhB3Mzfc66aGmWOSNMiiswQ0DNpWHe9JX1JNBpcJ+4FJys1sPh3Gaue5A+EGnGlVkl
         2gGtHMxeWx3YN0gEVX4eEmDtFWtZUM7/Z1I/+k8v/0Oq9m9Ea6WY138ntJJHw+oRskeD
         xzzQ==
X-Gm-Message-State: AB4q+uHH+LgY5nDqaWT8nHJbGPcbThSNi53f+3yphMFSlhl45TxR7UHY
	xhEHY6wRmbE0NWi5TQtjcfe2Ce1L3PefiRmW01x5xpHP+HV94k+Up9v+k0VyiZ1eZfsOOn8Rsq+
	JI8fzAQo/6XoeTygqGZNwBVmiiOEuqTJgPmbv0+RSU04+5nDSx145CbicSEKU6f8G1z4YjyV4ik
	KncKjkZayrUHbOxknZ1nuBu2pnB0Jk9rjxVz0qu37l8HHsXWQGZbTxuTe9sAkGnLXuGw==
X-Received: from wrvs8.prod.google.com ([2002:a5d:4ec8:0:b0:4ef:6c6f:22f])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr398408185e9.8.1798548886984;
 Tue, 29 Dec 2026 04:54:46 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:15 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-1-smostafa@google.com>
Subject: [PATCH 0/2] KVM: arm64: vgic-v3: Fix missed irqfd resample notifications
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045449_690838_3F8A442A 
X-CRM114-Status: UNSURE (   7.91  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Punit reports that level interrupt latency in VMs for VFIO-platform
has regressed after
1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
due to the new deactivation logic.

To keep this short, patch#1 has the details and the fix.
Patch#2 adds a test for level interrupt resampling that would have
caught this issue.

With the test and without patch#1 it fails:

$ ./vgic_irq -l 1 -e 0
==== Test Assertion Failure ====
  arm64/vgic_irq.c:715: !ret
  pid=292 tid=292 errno=11 - Resource temporarily unavailable
  Missing resample notification for SPI 32

Mostafa Saleh (2):
  KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active
  KVM: arm64: selftests: Test irqfd resampling in vgic_irq

 arch/arm64/kvm/vgic/vgic-v3.c                | 16 +++--
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 2 files changed, 74 insertions(+), 7 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


