Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD08606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sSMYc7/6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=S20Ll3fv;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WbbjedSu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8xhgWbG3u6GhrFgsaXMN2wQZlKeMhq5mEJOSqTN5OTs=; b=sSMYc7/666l8hP5vBtWrnUB2/B
	ItfqCl5oJQwamEtTVDsMcnBY+tsXT/M1hAlepCxBWvYix6kauBS6TAP8URLrcAch2BZ2ERNW01+DI
	kWi9BlBxLsHqXzgXrkX4trUFaudp0VDnYKBQZ4nljPYyZnfdpAWUvseRQ1EYz2iqW7IMdAYMOUA0e
	gViSCyqhRhCE2Txy7Y2HDRn1oLkeuAST5IzWZrwwa4mab8QIMLto1a8ShOxeuIpDnQOXTv1JZTT+n
	XrtOum1xc4bf4UCe7T+bBRR//fLkvO40DWxOFoWlellbjm2kwpAkOzuLr56e7ofitfllVP8+Zockr
	HwptbDBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhEC-0000000B0Ge-36Cp;
	Wed, 02 Dec 2026 10:06:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhEB-0000000B0GL-0Ie6
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:06:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=8xhgWbG3u6GhrFgsaXMN2wQZlKeMhq5mEJOSqTN5OTs=; b=S20Ll3fvjGoqpGnXR8obugUwhJ
	V9iKRCMl9R4mNM8rbG41hd++9kIxOXwNJrBV8T0Iq4dw9bMmV5TS3zQXSSUny8NY9JSpkJnsHOCVh
	yb5Hk+thIyX9VDn29RtDZ3ozzpVtgOTH+U9TuEihyJfGv4wruYkV7UXjHSgENgz7UiRZgmMq6hAyR
	GlioBgg9XzVNf2q/EUIucYIjb6m5nFyuLeLSHt4PYBADoH73wi1dWyOiEcb+xFDC2TKS0h/37+8VP
	dygvvs0ysqgb/w/40UQQcYE8g7CKvmgfUVK5nF32xfkOwkrIjejxujvlZudvhCswuX882JemPDPvO
	80Eivaqg==;
Received: from out-99.mta1.migadu.com ([2001:41d0:203:375::63] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhE2-0000000C83I-2MJb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:06:12 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=t+3tDBHxb2MOa4zJAyt6WA1Wi/wHy370oed8Pf5B6QM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205966; v=1; x=1796810766;
 b=WbbjedSuqdwxgukILSkiP9vn40YkNJM40rDZeNxcDZMH7GbVquQ9KmL52bq7vZV7bVlqe0/A
 63sBxI8E0bakbzG4yPgNlrfpL7WzaWV7mkvzcek0VPSpYVSkE7iX9cMlkr09F3V+OpImZaFZNI4
 TjE8/2wYrbdPpuiBqD/VGb2I=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d7dfce392a96da8d;
	Wed, 02 Dec 2026 10:06:05 +0000
X-Mizu-Trace-ID: d7dfce392a96da8d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
Date: Wed,  2 Dec 2026 10:05:59 +0000
Message-ID: <20261202100559.1607674-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100610_648273_89F90A35 
X-CRM114-Status: GOOD (  11.72  )
X-Spam-Score: -0.2 (/)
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

KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
two-level IST support in the host IRS, KVM backs the guest's LPI IST
with a single kzalloc(), which warns and fails once the IST is larger
than KMALLOC_MAX_SIZE.

Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
this cycle, so no release has them.

Fixes: 71091136d1452 ("KVM: arm64: gic-v5: Handle userspace accesses to IRS MMIO region")
Suggested-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    v2:
    - Reject more than 16 ID bits, as Sascha suggested, and drop v1's
      KMALLOC_MAX_SIZE check. With 16 ID bits a linear IST is at most
      1MB.
    
    v1: https://lore.kernel.org/r/20261126100023.1286902-1-fuad.tabba@linux.dev
    
    Tested on FVP, VHE and nVHE hosts, with and without two-level IST
    support in the IRS. The vgic_v5 selftest passes. A reproducer that
    sets ID_BITS to 24 and restores an IST that wide hits the kzalloc()
    warning without this patch. With the patch, the reproducer's
    IRS_IDR2 writes with an ID_BITS of 17 or more are rejected.
    
    Based on Linux 7.4-rc3 (aebb727447640).

 arch/arm64/kvm/vgic/vgic-irs-v5.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index f73349c02656c..7a615895d997d 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -648,6 +648,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    vgic_v5_irs_ist_id_bits(&irs_caps))
 			return -EINVAL;
 
+		/* We limit the CPU interface to 16 ID bits, so match that here */
+		if (FIELD_GET(GICV5_IRS_IDR2_ID_BITS, val) > 16)
+			return -EINVAL;
+
 		/* Min LPI ID bits must be greater than or equal to the HW */
 		if (FIELD_GET(GICV5_IRS_IDR2_MIN_LPI_ID_BITS, val) <
 		    vgic_v5_irs_min_lpi_id_bits(&irs_caps))

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


