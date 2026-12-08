Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F37A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4nFoy8Wa;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hA5bCUJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u3m+z6JUp/2ZKITYfzDVmeOTJU5xPy6ltZD7iTGC90Y=; b=4nFoy8WaC3UgaO
	wF9+3rOiUgpM9Xiex51VTfrDsGwTpUhDyeMZ98gWW9AVlIxbQJVj0Exib0nQb7a6Q9Zs16hPtGfkg
	Eu1njeSmR9gBWo7IeJ6yRFPRnZci4cDpgEmOiyLmfuKqSrWIqwdWp3BojwfOV4ETLuUIMIdkZAS7T
	1+dmqZ9UDRkMRIVvpWAZNdOjEnE4E+iq6Z7/IQeuXtA1y07gHeE84ey7X7lo8+rfbY8qqd91fqide
	zXSXQuaKOVU4RN8nzVuZ3XISSCjs9eRE+edt1xbpbHjUlh9/IsfXj6qqDgVmd21KHhzuMOMWFT/mn
	tDfgxr/zYWCZQhx11lgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajjz-00000007tTv-2WxD;
	Tue, 08 Dec 2026 01:11:35 +0000
Received: from out203-205-221-235.mail.qq.com ([203.205.221.235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajjm-00000007tPu-0zJW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:11:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796692279; bh=u3m+z6JUp/2ZKITYfzDVmeOTJU5xPy6ltZD7iTGC90Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hA5bCUJYmMiSXI1kRIfweInHFbcAxg+n2anSfWXaKsQf2TxXRSc6IfEOuq4Zsdmym
	 V21e6W1x9LrH8MVw8oLtinO+L1Vk+VXprG4QtC9VjoAXCTxAfym6vRuQz0ffgoJsXa
	 Ud7X49HgY+/fdEfI4pHeHXP6YmcxQ82FdtQFO6rA=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2491DCD9; Tue, 08 Dec 2026 09:09:09 +0800
X-QQ-mid: xmsmtpt1796692273tmf2nanw1
Message-ID: <tencent_161611BC45B9F60D8EE931433F2011CF1C08@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuLck5bY318uZvyjSPXNMvKOv/XxQVmNGQI4/NrJodKrrvuijLF4
	 2E7pmyv72GqHgj+cOrhJN9ilqkHVrfhcW0/2AbItkYbZQNwTpUWz/rGTY3/87j8gwwUtInfBgP+E
	 8PnmIDLIB7BLxize3mCH1fCwiG2dKKBovsI0h9ZPfdeYFXhdkySkASmlt/TbjCi/Wdn7GetHFiOw
	 ySXy003H0CznE30vuP7aT4bWoWJ+Nu2BFXOgKXAo8DqtTLiNYMU/3SP3mw3wWoCZGdMlCNjbGCZ7
	 uMNc037HG+zKk7KVQ8Q77Lo+mpLjfXdqFnOcbdtn7Ta9chOVpN47EXuj5xu/u8N3hNO625nQo7ka
	 MUPeVyVa4iMQJtmmPocGi0Q1Y5AlPObinOu7FehvedydsUor09sQqvZKeVeKHzizScekpUqreW+h
	 I513kc0HptcwBZtochhBrM8DZDR7ezX1xflbuvHoKFeX/tCD5PmgBKGjhoi0quzYNM7a8tL++yG1
	 QIjd5a6aoC83xv0+/rTvVgaWHFqx1OQiHRdY3TtXSg6pLIkFnJNpwOrz8ldnCqv1EJ+sBxLJlnUF
	 6vOJd6JW6GePKGhNcH43L5za6YDhY3XiPIyqh644bdQq7x2wVSpqMlJty3nChLCpP15b0G1N/JBz
	 ARfbZIQ1QxQksAa52NpLGQJ6DnENGUIfixQ+asDq4TB8so6q3fwIT6qfg+XRM1tiw3vhoVv2kvyU
	 uiglc1B3cfeKqYuXsbq0xo/h7kTNRBpJpS5xwpNMmSbkP2h0uu8zil6C4F+7KvPkTbva1bgXcNvX
	 CuThAS0UXTwd/xRZlyHOy9TiSjYBKCBXuefuB3+f9cihL2A4HpuvBSbkJhP6iEx/OEccMwPGe8M6
	 9tIhfce93nx4U8Im8mWOkYhWLtMfMfT4z6RbP4dK9p84DiLvGy3wXDdFq/TsQbZUK53svijg+Ak6
	 w7KhVOwsLDhOSgv012zW47HG8zCX8T/f2vwENAGrItBIDT1OKxsK5dKds1uCBmMiJCI38ExPyqR+
	 jjIc5Ryw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS
Date: Tue,  8 Dec 2026 09:09:03 +0800
X-OQ-MSGID: <20261208010904.51444-3-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171123_438680_D39DFE1E 
X-CRM114-Status: GOOD (  14.66  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minhang Zhang <zhangminhang@kylinos.cn>

From: Minhang Zhang <zhangminhang@kylinos.cn>

__sysreg_save_el2_return_state() and __sysreg_restore_el2_return_state()
gate the save/restore of VDISR_EL2 on ARM64_HAS_RAS_EXTN. That capability
is only registered when CONFIG_ARM64_RAS_EXTN is enabled. However,
HCR_EL2.AMO is part of HCR_GUEST_FLAGS and is set independently of that
configuration option. With AMO set, guest accesses to DISR_EL1 are
redirected to VDISR_EL2 on a RAS-capable host.

On such a host built with CONFIG_ARM64_RAS_EXTN=n, KVM skips saving and
restoring VDISR_EL2 when switching guest contexts. A value left by one
vCPU can therefore be observed by a subsequently scheduled vCPU on the
same physical CPU, including one from another VM. The guest's own
DISR_EL1 state is also not preserved correctly.

Use the host's sanitised ID_AA64PFR0_EL1.RAS field to decide whether to
save and restore VDISR_EL2, independently of CONFIG_ARM64_RAS_EXTN.
Introduce host_has_ras() and use it in both paths and ctxt_has_ras().
VHE reads the host's sanitised feature register table directly, while
nVHE uses id_aa64pfr0_el1_sys_val, the copy populated at hyp init.
has_vhe() is a compile-time constant in hyp code, so each object only
references the implementation available in its execution environment.

Fixes: c773ae2b3476 ("KVM: arm64: Save/Restore guest DISR_EL1")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
Changes in v2:
- New separate patch addressing Fuad Tabba's VDISR save/restore request.

Validation: CONFIG_ARM64_RAS_EXTN=y/n object builds for VHE and nVHE
(including the nVHE aggregate) passed. No full vmlinux link or hardware
runtime/cross-VM reproduction was performed.

 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 30 +++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..e90040d4c53c 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -117,11 +117,35 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt)
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * Whether the host implements RAS is a property of the hardware, not of
+ * CONFIG_ARM64_RAS_EXTN: ARM64_HAS_RAS_EXTN is only registered when that
+ * config is enabled, yet HCR_EL2.AMO is set unconditionally, so VDISR_EL2
+ * must be saved and restored whenever the host implements RAS.
+ *
+ * Read the sanitised ID_AA64PFR0_EL1.RAS field. VHE can reach the host's
+ * sanitised register table directly; nVHE cannot, so it uses the copy made
+ * at hyp init time. has_vhe() is a compile-time constant in hyp code, so
+ * each object only references the branch it can link against.
+ */
+static inline bool host_has_ras(void)
+{
+	u64 pfr0;
+
+	if (has_vhe())
+		pfr0 = read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1);
+	else
+		pfr0 = kvm_nvhe_sym(id_aa64pfr0_el1_sys_val);
+
+	return SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0) !=
+		ID_AA64PFR0_EL1_RAS_NI;
+}
+
 static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return false;
 
 	vcpu = ctxt_to_vcpu(ctxt);
@@ -208,7 +232,7 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!has_vhe() && ctxt->__hyp_running_vcpu)
 		ctxt->regs.pstate	= read_sysreg_el2(SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
@@ -361,7 +385,7 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
 	write_sysreg_el2(pstate,			SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!host_has_ras())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
-- 
2.25.1


