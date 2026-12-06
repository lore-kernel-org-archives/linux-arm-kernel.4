Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B41606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MthAlGH9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=m876vYj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HehcinmwokjLGL5SeokYfcT8yNk/DRbXWSsE9KJ2Rag=; b=MthAlGH9YOwZ7M
	G0TS1ykLxCVFc9fvKOjAXSS2KD5XkWFLiUqsESRrTMjmENdKs36N52yCCh8H0/IIZLMbylU2zFgup
	O0fpLmiQnLSi3hvgvFx67Mz1k3iFscOudLia2JogeVsozgA1DAnklrIJ0BtOSihyAyRDGx43DOnwF
	tvohWzOa6EeIgPY92u7v/zQWlzPsFqIA8C2j/kVSaA1cicFGVOMSe5fMo3yq2V1o++YSajcCexLOj
	9UNL+Y9rY4ecM6v0HGXImkzMMvHQeK2CRq9ldkh5zObnOXpxlLJ6hlPsVQZdGc51+NyecMoBTJOOv
	gfxtUJw2n/bgL8G6ISPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChv-00000003d2c-3Or8;
	Sun, 06 Dec 2026 13:55:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChs-00000003czP-2PDK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:55:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C63ED1477;
	Sun,  6 Dec 2026 05:55:08 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 95FFA3F632;
	Sun,  6 Dec 2026 05:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565311; bh=fBRT07Gw/OnyK/OVp+dFEPt4xmD8zxXuZewnU3pUfYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=m876vYj46H+pKPEutHkDEzVSO6nyIJKaau3ct5XBL/VoA/kLuPEzpLxJN/c7GhgzP
	 +CBEBWIGpP/6bnkYHfF5ldtOJ+u4/yF5ahhp3+yOAUecc9l2hiItdWYdIK262hxLb5
	 PocLbxcNOLw91rFG33YYD7RKYlM9GdH9NedMVH4Q=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/10] KVM: arm64: selftests: Avoid read-modify-write for GIC write-one registers
Date: Sun,  6 Dec 2026 13:53:52 +0000
Message-Id: <20261206135354.1519499-9-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055512_711929_CFC591E0 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GICv3 field accessor in the selftest library does a
read-modify-write, which breaks write-one-to-set and write-one-to-clear
registers. For example, disabling SGI1 while SGI2 is enabled reads both
bits from ICENABLER0 and writes both back, disabling SGI2 as well.

Write only the requested bits for enable, pending, and active set/clear
registers, keeping read-modify-write for priority and trigger
configuration. Check the base register offset before adding the
per-INTID offset so SPI registers are covered too.

Fixes: 745068367ccb ("KVM: selftests: aarch64: Add function for accessing GICv3 dist and redist registers")
Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/lib/arm64/gic_v3.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/arm64/gic_v3.c b/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
index a99a53accfe9..fc9d2a354748 100644
--- a/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
+++ b/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
@@ -173,6 +173,7 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 	enum gicv3_intid_range intid_range = get_intid_range(intid);
 	u32 fields_per_reg, index, mask, shift;
 	u32 cpu_or_dist;
+	bool write_one;
 
 	GUEST_ASSERT(bits_per_field <= reg_bits);
 	GUEST_ASSERT(!write || *val < (1U << bits_per_field));
@@ -182,6 +183,11 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 	 */
 	GUEST_ASSERT(reg_bits == 32);
 
+	/* Writing back the other bits of a W1S/W1C register would change them */
+	write_one = offset == GICD_ISENABLER || offset == GICD_ICENABLER ||
+		    offset == GICD_ISPENDR || offset == GICD_ICPENDR ||
+		    offset == GICD_ISACTIVER || offset == GICD_ICACTIVER;
+
 	fields_per_reg = reg_bits / bits_per_field;
 	index = intid % fields_per_reg;
 	shift = index * bits_per_field;
@@ -192,8 +198,12 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 
 	cpu_or_dist = (intid_range == SPI_RANGE) ? DIST_BIT : cpu;
 
-	if (write)
-		gicv3_setl_fields(cpu_or_dist, offset, mask, *val << shift);
+	if (write) {
+		if (write_one)
+			gicv3_reg_writel(cpu_or_dist, offset, *val << shift);
+		else
+			gicv3_setl_fields(cpu_or_dist, offset, mask, *val << shift);
+	}
 	*val = gicv3_getl_fields(cpu_or_dist, offset, mask) >> shift;
 }
 
-- 
2.34.1


