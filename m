Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6995606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPW6Oxjd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y8DgnXEg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=; b=oPW6OxjdXrvHYlNKCEZFY4o5hr
	LHbte7+/onkMlQMIC0u6ykqgim9qpdXsuqkvQ9gPnX6JKoYuZWzzrSSRVbP8Dx+AoIpQPEhu+cBy9
	ANu/QtogXRixAfNCEpVcDAYxuBS6E73JKxZ/6a9dXVwGbqB6zwbE/bRpcdG17jSfgpxU7RiSzkeL9
	HwLpfWgq2/lKBIwkUTAsiq6yVn+re+TSGYYLEPq3Q9IepmuWkvGAio2keTdbBQ6f+UIq6UU0KEwD+
	pGbGrJiesXXxtQr2FUXNr/1kzuWQ6JK9I7OYNuoFu+Xp95bUDy4JUzOQbMKk/kFu2Kgqm6sMcDWE+
	Jtl5pjZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5NT-0000000ESTW-1MBg;
	Thu, 03 Dec 2026 11:53:31 +0000
Received: from mail-wm1-x347.google.com ([2a00:1450:4864:20::347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N3-0000000ERsF-37zZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:10 +0000
Received: by mail-wm1-x347.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so115858635e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298778; x=1796903578; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=;
        b=Y8DgnXEgLIoiV7Lmj6MerKcY78m3pMJCejj0t5DKdv94sCActBp+kqBCfv4gA4RpQ9
         pMoFZvoZhZw+vvQPQ8BPYwwwptmTAlxnxhuCFD7vWzHm4ILNnsYAI5ikDPnXRiXVCPMb
         lZblrY5hJsTm8FAVD4PWxPl96WFwsIH2K39TgokzuGHrKFkiz0qdCEY7i472MmWMiPD4
         j+rqhgDWIJnts5i0YxtZWWsAk3f3WzTV6MO175UjsCJSEtV2xLb7SDpHr5Lo71MiuJN7
         /ZXTyfLLyRfjgneJozsAkCxp0RDnzmCHpsKSa38RlciOasZqr8bOgY+7LDUZMIW7yTI/
         CUIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298778; x=1796903578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=;
        b=pLZRvCIOpw+aH1dJIo1cSy75Ub+0G2ug/2fDvMt/d29SeHGxQRc8wgBsaSALdi49r8
         MakQgUNwnyOdbTf4+bfLFhlWBSUdP6VOiboIcefbYo17ZXDYC3pJnSNKEDRkRGbwH1Gv
         LujrXnjwW86hs1LO9EvYEDqUxopSMtC+PkA5snqWOyK/6YiEvwIM7vFY+gSvbvYIgyTS
         6fYoNnhr6lRVc0edz1NjmAiG0GGNMML3KAfDlEmzyz0OrpIhQLjzjqMwYxHSO58Z64GT
         EGdghFdSfo5DLYaMO3RkD5vdP6uQuTp6YDXptSUfUbd5fo1d49kwgI5j+W9R0l6ullq/
         Vo+A==
X-Forwarded-Encrypted: i=1; AL+hErGttvYgvcNo+9kvIlry6xBFsDXR39VGe2tyQBftDFwVRLBiW9QQYZOlNHwprQJ4U3ZIzlY32GBlek0KUkKjX/I2@lists.infradead.org
X-Gm-Message-State: APuU4Z85mdThuuYqqMsSQMQcvQney0FpkpFypIXDs2TtQ4WyJDYMZdbe
	ZPxE9Dm8srtfTCsweBz5bTwhoe/fzuSxNYVqHZB+6Wu5xblgQV6eOocBzZu+YiQiQ8k+2Hcid9c
	5wtXK71rVE52UahjjYFy1cA==
X-Received: from wmbgz8.prod.google.com ([2002:a05:600c:8888:b0:4a1:989a:a866])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d29:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bbe25cee86mr26665015e9.32.1796298777754;
 Thu, 03 Dec 2026 03:52:57 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:59 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-15-vdonnefort@google.com>
Subject: [PATCH v6 14/24] KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035305_860837_EC1702B0 
X-CRM114-Status: GOOD (  11.15  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for supporting stage-2 huge mappings for protected VMs,
allow __pkvm_vcpu_in_poison_fault() to work with PMD_SIZE mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index da5aa3bbca72..f68384dc822a 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -994,7 +994,7 @@ int __pkvm_vcpu_in_poison_fault(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (ret)
 		goto unlock;
 
-	if (level != KVM_PGTABLE_LAST_LEVEL) {
+	if (level < KVM_PGTABLE_LAST_LEVEL - 1) {
 		ret = -EINVAL;
 		goto unlock;
 	}
-- 
2.56.1.911.g883d8bcb20-goog


