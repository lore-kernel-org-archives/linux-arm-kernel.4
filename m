Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93087606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j5YnlmxA;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UQ0guO6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=; b=j5YnlmxADdTDjy
	CM6+/y/ryxHcYUxITE/gSY3JssY3aIfQ7kkiKUSOCn58f1VR71q6Ici+efkrKWoNdwnJsK1bWl+oN
	GBTw3X4YxQhGNyXE0Nt+4U4SxVvMZdriNcAGG411n5QizDgnxVIml5XHqwAuVNm35KjzQx6EzEtYV
	dphaUiaCaem2R7q11dMg3HVvCYek9+TDqx6V8KIURo6xVvDI/Ev34Z8ZEvFu4zKdSKeE1WrPXb+tg
	gjAzWvydiJHnie8i6x6SXtbituYyOcIPIf060GLCu6Frn1uogU++h1Opp2hz4ooNslMwzlQ4x5Yqg
	2jLdVd2/zGU42aGpse3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH5-0000000B3FZ-1JUI;
	Wed, 02 Dec 2026 10:09:19 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH1-0000000B39O-2NEJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:17 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9824338f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206154; x=1796810954; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=UQ0guO6s3bLjtGjVYyV7GE3ndQsi3IelYMhvG8GdIoI2l1qdTBe5x6774hp7FFR2lX
         IHiUD3nUjz9BtSajWbmoIJeSUbs4BX93h1OdLUrMf6DFBTfcgE83ehre9STOUxhLilUf
         FU9eXndmphqljAPdP/8krNVD0TLlQDAUEKpUvA+YrtReO256lchOiB9ty2GLNNYYh7U4
         cdyIyofOPEVIqz7UQCSWmCAi1og5T//59UPC5+frsHn3WahqbBHatmP5+ZfqhBm3o3va
         yV1FXddqkmU1LHhlbMqibkjyn4sycBJVXEaA3T9LhrqqMRa8kPNpl3BA3e/nq9Px0fuL
         l9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206154; x=1796810954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=UF01sy56rXzhV5KvmVhhH8ex187tjXO5Oz+i92FR5oLurst8dTYaoVp1Z0Rq3St7Ba
         UN70tvs8U5zCJ4YCxswLIpB6POiekbv3sHQUZQ4cho0jo0f9mwFlaLMIimm4EWpLnE3N
         F4QSKXRaeWY3FyQLLLlaSYjlXotn+fbXSB8UFv4W1q0G70ynJnZxxUMTUotohzL5cskH
         OYvC7ffFqFl3iwNMAbXDMv2L08BPQEwUpLwOI70RehrAljONGvIk1RTto7tkgUOX/HAM
         GDW03BaaDDuQyN4X0d175LBfInYmokm9WrP9+Gpu34TNqvVlyBI3c2LQAWlusb3aCnVI
         N8lg==
X-Forwarded-Encrypted: i=1; AL+hErF4J5gD5eADVL8DOnRoo1EJkJQCp/GsaqXviQexzypmsZUcJqa0ztJ8pZOjdJWcvoZd4QIURiu1fJzqpgRGB/a/@lists.infradead.org
X-Gm-Message-State: APuU4Z9/bIaNJ5L12woGLV71DFGn8khRk0eDTPifZLOChD+ncDhXkXhh
	YA87MIfD5f0H4bDmoIJehQkJLQ4mnteQkv82kSCUVryEgmwhsT0h/kqHDZKnROIBtB8+spdFjhO
	2iGNjpXDjxA==
X-Gm-Gg: AZFdTZcsCuvhNJ0em/GXN9qA8sWC5Kz8CgRUyViXdpjOgLzzFN349i/BCObmVIi45EO
	/42wmIDgXGesdDCzezL+NwT4wcw76YDsEKUlvH2GxlL2QD7Sudi1v3KEF+VZ4WOyts+o4U4CUNL
	zkPVmrvGIJHSiS+ZZpSeOgMjqX5YiZCyi31yG7SuiMCivw7Sh/Kod7x8PpSeOi+IKMtOOqvX3ER
	O3ixXyN8cOZHdnauXingjO5goeRNflD/vYb3INGIwToURMXyMGby7xAhO7M1OOX9DhB/lDra/tb
	ETCp4rpRUZ1NFFhAQezad++WmjHiquCUWUWVlXE42aPrLSDg9CoBKXBLq1h/NW8qQGu72Qypfxt
	f6D1LsFlMQ9LmxsshMm5KKHwC905WtzWEdfvbZuz3agHAWx5efwUJO6XG7dySspnYEX6k2C2PK9
	FcugtT8aoPus+oxMrxBYf6K0JKXAHLj1L4VPFs63lbeI43D6qgZAc4eTKg6jI58F8Bq8Lbdz10S
	MbLUXX8LO95NHr9nhTbEaPMc9bfPdehr90nxu9QjzP3Qm+dPPEXX+Z+Jk6fa2VP7qxzsiJeYShZ
	hhNB90u0+IUXdR098khQZRoR6WmQIJGRSgY3PZ4X
X-Received: by 2002:a05:6000:111:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4abb4c7aab0mr60776134f8f.45.1796206153525;
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm70811945f8f.25.2026.12.02.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:58 +0300
Subject: [PATCH v4 3/5] KVM: arm64: nv: Update the shadow MMU's VMID for AT
 emulation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-3-6baf9cfdae8e@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020915_661035_8ECE6BB8 
X-CRM114-Status: GOOD (  15.93  )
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

There is a missing kvm_arm_vmid_update() before the __load_stage2()
in __kvm_at_s1e01_fast().  The bug affects nested virtualization on
arm64.

In KVM a "stage 2" refers to the VM's page table mappings. The
__kvm_at_s1e01_fast() function emulates the AT instruction, which
translates a virtual address the way the MMU would and returns the
result.

Each stage 2 has a VMID, which the hardware uses to tag TLB and
walk-cache entries, so that one VM never uses another's entries.  There
are only 2^8 or 2^16 VMIDs, which is quite limited, so vmid.c hands
them out by generation.  When they run out, a rollover starts a new
generation and flushes the TLBs: the VMIDs active on a CPU at that
moment are kept, and every other VMID can be given to another VM.

The kvm_arm_vmid_update() function checks the VMID's generation, takes
a new VMID if it is from an old generation, and marks it as active on
this CPU.  Without this, the shadow MMU's VMID could be an old one that
now belongs to another VM, or a rollover on another CPU could hand it
to another VM while we are using it.  Either way the AT fills TLB entries
tagged with another VM's VMID.

To fix this, call kvm_arm_vmid_update() to update the VMID before loading
the shadow stage 2.  That marks it as active on the CPU.  Then at the end
of the function, undo that.  Restore the original VMID as active while
checking for and handling rollover.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: Unchanged
v3: Unchanged
---
 arch/arm64/kvm/at.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 893bf88f2f75..4a1767704d22 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1476,6 +1476,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1530,8 +1531,11 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
-	if (mmu_cs)
+	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
+	}
 
 	return par;
 }

-- 
2.53.0


