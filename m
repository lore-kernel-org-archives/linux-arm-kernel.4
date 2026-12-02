Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4A5606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TIX5Gu+I;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bdOm0fgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=; b=TIX5Gu+I3f73Pf
	3YIl2pRpeKxVWWyMT8ypZsF9pXlYJeKPHe41TbLLnU++r8ToKfbCLa7BFMvQs4dpmaGFXf9Kpgtzr
	t+Atbccs1PxS42vQ7CS5aquBjT92idk43rKkN15igRofGT2LmZBl9ROAWyezzD4tPRAcw25TefVHn
	Q7DVpY692K2TeMNQJoONBFZo2b8WnCN2TmUy4O9U+mrggkXUZYhHYVvTfLOLsp2i1u9sHvy/rAn3O
	AIlkNHJ3nS/4DpTPX1e2hlq5rEC0Dp9q9FLWBmkKECNkTCX5vJIX7Di5BigI+XBcZS0FItJK49yvc
	0X0GqWIZdKCB4uag6mfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHB-0000000B3Mq-3a6X;
	Wed, 02 Dec 2026 10:09:25 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH7-0000000B3GQ-0SIW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:24 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11257117f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206159; x=1796810959; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=;
        b=bdOm0fgOoPmqGZv+MAxkdzQdAwyAwCBJjidgQ+ALTPPIIfaMrRa1/T/EIV1d2wXtFL
         07cGzbDLVL5cRfKpcXtOfT2UOzGkGTFsnxlWEskXok4oNMx8zJWzuDmqiAFcBbq89vdi
         C4/p6gTAcEozuqLDZGRYREUTtp7yuYApe7xgiRbjcQJK5ZnkDQ8V5HTPHj87mM8dG3oP
         VcEU51qs4RTm/cn4HtH/cCSCRwkxJ6lfRpKfySzd4Jc5kAgpPmh0UVft4+7EUCTM2Kz8
         mz6sjOp9aVAwj/Be3RPkM8FLoOeWuAQBkIahc2+rBnnI+9hN0lESCyZ5gOwYv6fU0yL1
         n62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206159; x=1796810959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fed95ICP/4DcuinrbnvEcJYCmfFCRgp6d/AEoq1Yb/E=;
        b=FM7ckao8A6eYiLK0L8yAPk6WaecotdcxpPa1WSAwRSvkDNBUnaup1+YvyiOfAUDHcD
         V2BFaecgbhbVgqY44ONsOEbPrP5nLE99NFuscRGQuJJQrbE4p/EbMHCkU6uMELXoTbMo
         CMHC0HzWLs81rp4SThgVUsMapWCqjbLaB0mST0JkWzAfofL3Lmh3s9Lq5vDNfNXTbxCG
         LyvuoTufUt/rfC4DWZyaHnc77k046ZIMxaLnHDvtXOvx4RBH8W/u7OPp5EprpjeNrid1
         1qJB1AjK2FYSu1CrC9hWpJDa1anJE/qPWLqMBCd62UkurCuoJvbLL2nf28n/2DZ9RAfI
         RlTg==
X-Forwarded-Encrypted: i=1; AL+hErHlSCBSTtdh/KWRlStRp+3Bl40bFe9KJ9LtUARRvC0zz679WpAQkd0OxPeQHKparvOiE3eapSVnTNUicsuYzhZQ@lists.infradead.org
X-Gm-Message-State: APuU4Z91JQbSbrCtd3vCfOa2NlF0R4eRf1LXSGSRVhewkD1KvjXXSJnq
	5TnEYf0TD1+i7Cdd+ie4bPv3BrPF7Fnca7XT7o6UPW7b4ZQ0Cc7qsCoBXWzRbgjqd8Y=
X-Gm-Gg: AZFdTZcePX4E6wfbGs7rv1YlxK1XVGXyqdU0/nrBxCNRn5wGrDlGDkyf4rfVX3Tv/Zv
	kvHjnHqSzw6nkSygN3tz/LG5cIV1K0lzSoE0FnuEpgV8kM/CZ0GswFT8OfafKqgWA9rfCLor8TN
	3BgFpL69oN5QaKGr/HVUzcNaJLGzYnFmb/nkmFOdfaVgeeTkN5AkziufcLwtO+fEQLsNFtxjNML
	1sNEBdY4Wdd2CIRYjRVjXmYXnsEpnNVUFNHNxgCVvS/czUDBF3XHKPHQLWnny6y61ON6lfHN8QB
	9mYv+Yn1x0sx5FryJohZOQaJA90oSWzBItxHHZP3eQeBF5jZEkiid+ruiRF8UHsnxIFSx5DUMfe
	ZFtC0pJu46hXoK2adj8eucDZa1s3ulTUDEf31qDZEDlyJyulrTpZZVuJv42vxTe7GB1fmHdfF+y
	ZOFIXoIHW1GWgFeLm4uQxtSCRDX9opsBN2PQSU9jm46S60Pio52r+srY9tjYxNGYs/jk/3qSDee
	f31cJEiXHtup9DbTVOgMm+0PSkjKtk3Mvzppsb+I8/rzApnu2RO4Lcpf5SzPUmVl3ikofL2CzFi
	st8VZI+wdkPNKByIdCQ4BEDDEZtBkL5MemtKKuP8
X-Received: by 2002:a05:6000:4b03:b0:48d:ff71:dd9d with SMTP id ffacd0b85a97d-4abb2ce4d3dmr80196645f8f.23.1796206159328;
        Wed, 02 Dec 2026 02:09:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm80240212f8f.29.2026.12.02.02.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:09:00 +0300
Subject: [PATCH v4 5/5] KVM: arm64: nv: Check for pending unmaps in AT fast
 path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-5-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020921_191463_1A7EC76E 
X-CRM114-Status: GOOD (  12.10  )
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

Once KVM sets ->pending_unmap to true then we are not supposed to
use the shadow MMU.  Test for that in __kvm_at_s1e01_fast() and fall
back to the slow path which does not use the shadow MMU.

Fixes: c268f204f7c5 ("KVM: arm64: nv: Punt stage-2 recycling to a vCPU request")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/at.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 164fee4f0b3e..4765d400d0fc 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1454,7 +1454,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	 * happens, admit defeat immediately and use the SW (slow) path.
 	 */
 	mmu = lookup_s2_mmu(vcpu);
-	if (!mmu)
+	if (!mmu || mmu->pending_unmap)
 		return par;
 
 	if (*this_cpu_ptr(mmu->last_vcpu_ran) != vcpu->vcpu_idx)

-- 
2.53.0


