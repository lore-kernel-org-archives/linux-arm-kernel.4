Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F6C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 02:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOdEVtLw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vDdgX3VGMkXP6mOPmV+OYXRnsyNA0fdyDIMSf+6hUiI=; b=kOdEVtLwsyyVLo
	/pE//S8Nz4mn2WnqO4uxeMVxjj08oTgoIJNZ4pbEHlGV1GX3F3FsdmaBZeBWUK1rcrhHUxnSPBK9l
	CSzpoW0Qcapq62JgJKlTxg2x7OXyvgxZcIO1kfDguZYaKNnvTuLkMocFzLsVraLG5TVhIqxQ4M5mP
	Nm3iYwFxbijFxcXfrx5kcMK01PvTZKcCqzQxrnnWzb4ZMAMpE1LvC8fmv/CCeOAPRPpVCPu2gQAth
	UWbui/3FxZOcy2hdEB6F4e7vp0NzJMUMA1jRdTjDDkDTUSHM8O5qQnH2K2ZuTFtFUvzXWzBG+63GH
	XgH/PLSl4UyTKTn1EaHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMnr-00000003Ifo-2Yeo;
	Tue, 29 Dec 2026 02:19:07 +0000
Received: from fraoci-sdnproxy-2.icoremail.net ([130.61.118.208])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMnp-00000003Iep-2MDT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 02:19:07 +0000
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowECWnhJ9GDNrKlM0AA--.62844S2;
	Tue, 29 Dec 2026 10:18:50 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: kvmarm@lists.linux.dev,
	maz@kernel.org,
	oupton@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	Sascha.Bischoff@arm.com,
	jic23@kernel.org,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lkp@intel.com,
	julia.lawall@inria.fr
Subject: [PATCH 2/2] KVM: arm64: gic-v5: Annotate the IRS lock requirement for VPE setup
Date: Tue, 29 Dec 2026 10:18:35 +0800
Message-Id: <20261229021835.1852982-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
References: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: MgGowECWnhJ9GDNrKlM0AA--.62844S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1xuFy7Gr47AF45uFW7Arb_yoW8GFyrpF
	s8uas7ZryfWF47Xa4Dt3Z3ZF1Y9398Jry5W3yrJ34xAr1UZFWkZa4Sy3WSqr4qgr9agrW8
	Zw13t3WYvr13K37anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Eb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26rWY6Fy7MxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnfnY5UUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAUsR
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_181905_887330_CB21CFD3 
X-CRM114-Status: UNSURE (   7.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_v5_irs_set_up_vpe() asserts that vgic_v5_irs_lock is held, but
the lock requirement is invisible to callers during context analysis.
Its only caller, vgic_v5_db_set_vcpu_affinity(), already holds the
lock across the VPE_MAKE_VALID case.

Add __must_hold() so that the compiler can check future callers too.
Keep the lockdep assertion for runtime checking.

Developed with assistance from OpenAI Codex.

Fixes: d749533c006d ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261227220657.2XuULUJ3-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/0da64c5e-22aa-df6e-67d6-55bd27099a5c@inria.fr/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99a..6e3dbc24bf2 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -339,6 +339,7 @@ static int vgic_v5_irs_set_vist_invalid(u16 vm_id, bool spi_ist)
 
 static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 				  irq_hw_number_t db_hwirq)
+	__must_hold(&vgic_v5_irs_lock)
 {
 	u64 vmap_vper, dbr, selr;
 	u32 statusr, cr0;
-- 
2.34.1


