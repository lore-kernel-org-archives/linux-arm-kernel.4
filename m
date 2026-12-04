Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705AA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NgtwyLAZ;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OxBZZbZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u15vkRbaslqjUePDfHvYv1c0A00tMHvco3LCKbqbwTA=; b=NgtwyLAZBkkppL
	0ZRH7wuqBVZ4zq6ahrhib55zoegC5+8anpSh/HMiyob/hk40u3SU93ntLBPFs5anCOneVAofzPM4L
	lTuDXdmE4OQ0SzusXLqOsU+WBcAokQmGidzY6m4NBLxHO4njyqLgFWd9VM7zyiGb1PSgBwpWS9H5C
	TFYNBXN7AccCWXdB/vRd1qf1rFLtrp4LmXzQq09NXCeFFkxBzHmMQoKZT//ptavXhoCX00+Pvd0aU
	dkmVn7CC7bRcTKNWhM411rqVG/WkXaaf8FHCG3v2IxSuh2BkJyjL9YBio+/6nKo+0HX4D+loNAFon
	9EbaoKxdcgbuOXItS4lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPM3-0000000HJOO-1JMd;
	Fri, 04 Dec 2026 09:13:23 +0000
Received: from out203-205-221-190.mail.qq.com ([203.205.221.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPM0-0000000HJL8-12XM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:13:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796375598; bh=u15vkRbaslqjUePDfHvYv1c0A00tMHvco3LCKbqbwTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OxBZZbZh9f5vTgV35Tq4PH7GXlBAb3u2hBHuf0UsVwHBgZP9Awa6I2Ab3XcDq+yBm
	 b6hxBMQw3Zou/zHCScKwfiL3GwbEY7tGUtHuAJm8taJ77y0A2RmV9OrqNonqFFcAl6
	 OcdAZRb9DGiz9X3OySJy4rQ8c1eSGVAdqhMRmjiM=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3302723C; Fri, 04 Dec 2026 17:12:48 +0800
X-QQ-mid: xmsmtpt1796375589tojyyrv2c
Message-ID: <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X5R4LQ2Ol3H8N0vFzvhtkeD90Zvof1ahh93ssZo0p1QQL5yQMfL
	 JB+hsMPv+b3dqUfVSpJSrIsumU5I2FmZBf7hPtyILnC9pWBOjTFo4UUBEavpcpeGZDBNsEBynmfo
	 0WD9kGBlx8iiUAQcIV0ig18Ua0Eqg0w5mgOdCp5Es8/yatQ9Dv1PwHXXqM2jWtiNnaSnWCXYVBiz
	 th8FNYn1I/LHpQXoFZbmxocUvBwF6mZpG+zT7bTyiOIGCiQC9gUT2VM/CLWP84ayFTGnkX3w12DW
	 9aosjM74JI/xMftUwI/0VyrzOdO83n0+TVvk+MMDjSq83pswutICVH0PbDuH3Jjww+DDtiLDxOdv
	 /arwHhZoM7I9tah5Jcvz7QSr9/+fU51LSyPc1yZxCNoLlEYRljHEoIjLyqgREwdJmVQt568pFXZA
	 oZFX6cxm6ZE6slJeoxVeMG1Q9emNdputgjiKPD5sM8zUYc3NNZvJAvfx7qxqZY2SULGgEq34CJRE
	 Z2RQF8Kt+dquF5S9aYGWzQMDHK8Au5yDlujp1PYM41M4KiIYv2ybnz7i87xxnqau/R/dq0/2m6U7
	 5eJGdRmClfiwNJbHN+YdVT5QA7d1whNVWfFKNPB4m7xL7lYbeLsukDOMgA5gRP4A5et3jD78ncQn
	 FmDTIiNDny8/myynCKuB4do090LXt5ZSKuNFRcvT3/7L1OsB/LrvLRT8hC7yD0w8jiRa97efb3yp
	 2g5LSGh4Ik+T/1vvV5ZLScfPXKSekR/jLB/za7hl1S5WraT5yxtY0Eqz6vSGgyTBIenCe6R/4myv
	 T6hX6Ki2SlwUbb1JTQS1L7kPMgYUCISaI/57ephRUIiYNNxabuZA0K1eB/8xt2+IJmK/mJ4sX37w
	 dP6rN7aW/JVqq9r4DFc9NwakIs+MNPGxIJ/ASHauZ1YK66e/Db6hlULI/r8EAajjsXn4Eb4ecio3
	 VPd4Od5O36L+iK9MS5lJf2Iiq3FtbHLFQJegMZ7IEvf/NHMSUhYCPJzhSRUErK+k3xtVOH5aSlgY
	 tECWVJQg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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
	Cornelia Huck <cohuck@redhat.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Dongjiu Geng <gengdongjiu@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KVM: arm64: Only clamp MTE_frac when the VM has MTE
Date: Fri,  4 Dec 2026 17:12:25 +0800
X-OQ-MSGID: <20261204091225.775137-3-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204091225.775137-1-sesame_h@qq.com>
References: <20261204091225.775137-1-sesame_h@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011320_629889_3397FD15 
X-CRM114-Status: GOOD (  13.08  )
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

On a host with ID_AA64PFR1_EL1.MTE == 2 and MTE_frac == 0xf,
set_id_aa64pfr1_el1() rewrites a userspace MTE_frac value of 0 to 0xf.
This preserves compatibility with older KVM versions that hid MTE_frac,
without advertising asynchronous tag check faults that the host does
not support.

The rewrite also applies to VMs without MTE. For these VMs,
sanitise_id_aa64pfr1_el1() clears both MTE and MTE_frac, so userspace
reads MTE_frac == 0. Writing that value back changes it to 0xf, which
does not match the sanitised value of this non-writable field.

When restoring the register to a VM whose ID registers have not yet
been finalised, this causes arm64_check_features() to return -E2BIG,
which set_id_reg() translates to -EINVAL for KVM_SET_ONE_REG. This can
prevent userspace from restoring a VM even though MTE is disabled.

Checking the VM's MTE capability alone is insufficient: nested
virtualisation also hides MTE and MTE_frac, even when that capability
is enabled.

Use the MTE field from KVM's sanitised ID register, which includes both
the VM's MTE capability and the nested virtualisation restrictions.
Only apply the compatibility rewrite when that field reports MTE2,
leaving MTE_frac at zero for VMs where KVM hides MTE.

Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3eb872c11428..bdb8da50d74f 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2364,8 +2364,9 @@ static int set_id_aa64pfr1_el1(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd, u64 user_val)
 {
 	u64 hw_val = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
+	u64 vm_val = kvm_read_sanitised_id_reg(vcpu, rd);
 	u64 mpam_mask = ID_AA64PFR1_EL1_MPAM_frac_MASK;
-	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, hw_val);
+	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, vm_val);
 	u8 user_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, user_val);
 	u8 hw_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, hw_val);
 
-- 
2.25.1


