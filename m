Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6EB606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dF76Z/kK;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RW+1tLut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=; b=dF76Z/kKQ59Kg/i6kMoqg2VdoT
	YaHMkcNbaOE3A5+Bl30Fho0x7umWGDeQmzCSo80YoEXiToebZG3VywmTl+9RpiB83WAUzLwbITUvy
	mSPGBMH6NlSs18yFwcdRvxxcq709oWMq0kNB2iJtfSUSbkNw8DnP8JRtG9PFT3YMcN4aLk2caUHYZ
	D9J3f78c3mfYucTSAHVhDSS4F8ybc1jCB9I2PB4HPVIKGzEFUkHD1MIVnaNkP3BX1FKMAv5vxGxXa
	90kaUPGmfV/gJuuWJd74eiWYpqBbw2NiCz+k/vU1gYhaY2mpQgZDdvBRwy97N3VDPJJgh3CgCFUNM
	n4Aox4/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Nf-0000000EShy-23eL;
	Thu, 03 Dec 2026 11:53:43 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5N8-0000000ES0t-3tHm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:53:18 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4a4654add56so98785355e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298787; x=1796903587; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=;
        b=RW+1tLutk3nhN/Hxz8EXfbiDoOC2rx7Fu6/RAADxyYrUwWoV7BfxKbkOARZLrc8NOG
         Sq+NLYsTEIe9O8fvm7AP6MFIuu7f7p8kkKIkoitH+BnWIMxHsweyW0uv6aqBHKJDA5Xl
         2WWwa+DhfVFoD77aWWFDWTnjZL8tCEfiBVpZlpo3G7Tx2D+REuXjrJ+Kg1XFHHJnSQuP
         bLSa/cm/H78RSriCLxR7+hB1Hu15Nb5NFUXNdX0XHk9pgs6v2bX+NzUWyKtUZYJRALO2
         Xnf/6jXzB5G1uPzBiLKWIGcP5lEh1ONXpwRaLy4H1OUZ2fUslaesPTKPshduRo+MhqZy
         H5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298787; x=1796903587;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=;
        b=amlA5VrRz98lxDh2WgQCT8qGpze1hDO1TZDOLumBpsbZxo1nn7cJqv+/e1oD5erIZY
         LCaZ0UJlZeJifX2t/9nmr9w+DZmNeVEBj6imqCS6id/V2nRQlezuZfUbmx2wCpvC7e5j
         iv0bb30CzOxMA30iK34w3UeQs4SLHU4vp+Mkmdpe4wvMh/qOSt1pJhAt3Y7R68NjEMI/
         8siy55qSck8PXmzju7i63xs8aSf3mWVLsurb2cPFsKx72AcL1SmhVxcqc3dAtbq5kKnB
         R9lC8LSbABjTxsJD4PlnRMwmc1wJA0J4gx4FhGfXwF8yVhjy1xpahFRhFlmpKwriqw+f
         F0PQ==
X-Forwarded-Encrypted: i=1; AL+hErGOEsTjFPMI87XvXlDnc7gjglINyojObpeZdklIB9C9pzbzoXeeBJejuOd1deHPskIcpB7zs+4kh0zdSmhdcCAV@lists.infradead.org
X-Gm-Message-State: APuU4Z/tCSmDG1VPKWTjeCwQ5R6/H1OQ+euywwMnPlszDy2edbjPwzwt
	O/p95PA4IkdL6mj+qejp4G61561QLjV/K3XsxY+mDGJWwfTqZYL+Tu5QCOx/BPY0ZeN+baVlCJ0
	3b97T1b7llRythY3Rw3+c2g==
X-Received: from wmxt3-n1.prod.google.com ([2002:a05:600d:8643:10b0:4a1:810f:3937])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr883362595e9.25.1796298786919;
 Thu, 03 Dec 2026 03:53:06 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:08 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-24-vdonnefort@google.com>
Subject: [PATCH v6 23/24] KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to
 host sharing
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035311_221812_7AB13D1B 
X-CRM114-Status: GOOD (  14.24  )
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

Pages shared by the guest with the host are annotated into the guest
stage-2. If the shared page is backed by a huge mapping, we need to
split it first.

Raise a PKVM_HYP_REQ_SPLIT for the host on the guest HVC MEM_SHARE, if a
block exists (-E2BIG) and replay the HVC (by rewinding the ELR).

As the guest HVC MEM_SHARE is single-page only, MEM_UNSHARE is ensured
to find a PTE-level mapping and does not need to request a split.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index d92f4da1c180..b563100588b6 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -1169,16 +1169,34 @@ static u64 __pkvm_memshare_page_req(struct kvm_vcpu *vcpu, u64 ipa)
 	return ARM_EXCEPTION_TRAP;
 }
 
+static u64 pkvm_request_split(struct pkvm_hyp_vcpu *hyp_vcpu, u64 gfn, u64 nr_pages)
+{
+	struct pkvm_hyp_req *req = &hyp_vcpu->host_vcpu->arch.pkvm_hyp_req;
+	u64 elr;
+
+	req->type = PKVM_HYP_REQ_SPLIT;
+	req->split.gfn = ALIGN_DOWN(gfn, PMD_SIZE / PAGE_SIZE);
+	req->split.nr_pages = ALIGN(gfn + nr_pages, PMD_SIZE / PAGE_SIZE) - req->split.gfn;
+
+	/* Rewind the ELR so we return to the HVC once the block is split */
+	elr = read_sysreg(elr_el2);
+	elr -= 4;
+	write_sysreg(elr, elr_el2);
+
+	return ARM_EXCEPTION_PKVM_HYP_REQ;
+}
+
 static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 {
 	struct pkvm_hyp_vcpu *hyp_vcpu;
 	u64 ipa = smccc_get_arg1(vcpu);
+	u64 gfn = hyp_phys_to_pfn(ipa);
 
 	if (!PAGE_ALIGNED(ipa))
 		goto out_guest;
 
 	hyp_vcpu = container_of(vcpu, struct pkvm_hyp_vcpu, vcpu);
-	switch (__pkvm_guest_share_host(hyp_vcpu, hyp_phys_to_pfn(ipa), 1)) {
+	switch (__pkvm_guest_share_host(hyp_vcpu, gfn, 1)) {
 	case 0:
 		ret[0] = SMCCC_RET_SUCCESS;
 		goto out_guest;
@@ -1189,6 +1207,9 @@ static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 		 */
 		*exit_code = __pkvm_memshare_page_req(vcpu, ipa);
 		goto out_host;
+	case -E2BIG:
+		*exit_code = pkvm_request_split(hyp_vcpu, gfn, 1);
+		goto out_host;
 	}
 
 out_guest:
-- 
2.56.1.911.g883d8bcb20-goog


