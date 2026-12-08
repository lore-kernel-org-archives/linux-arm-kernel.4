Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EE3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3HHn7qvv;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcNFqzcX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ezKcVJPJgxKTVnBuphpjFzt5CyO9PQC2BY3PXoLAUZg=; b=3HHn7qvvGWdQQbChnb6ZBdMpH/
	GSmEYc5fyhbq19g2yRqM4pZmBIbkW5oIfhRV4CyAftdMWoRYivjCPnIPTbGp/CAwJUMyAN2mV4xzt
	Ky8EyknOPZhISA1fcCbYyu2BPOXRuuQni3mZsINeKfZMG99cRAl+jxIbqhWCbGSM4gFz4uGIxadi0
	L8QqivOHpBdIcUzpiIOgcpAOnbFqFRU5eECI3vFyiwY0zYq6zvUArg+sb5fBB3jMMVabhoUOmsTIF
	109aG26sKOT17M6fnswtv02yyqHwpEQkl7jSplWXuaoaCrJ3ABrDwjrmEzF54g9H8+vL3XWGCjkJ6
	m2kkeL7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqK-00000008Y4L-35KM;
	Tue, 08 Dec 2026 08:46:36 +0000
Received: from out-34.mta0.migadu.com ([2001:41d0:1004:224b::22] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqA-00000008Y2G-4Bay
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:46:35 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=EJnlU54/mGcNDqTnW96hOz863RihLxfHoTROmhUCRyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719583; v=1; x=1797324383;
 b=JcNFqzcX9Xjol/ravxc5sU60+aXMynl6g4oilmO98PgWPzB+V0FlmQphi8FnAf2AD6KAMazt
 7DWER2pZNO7zLBs7gWNpWHYwrqvtFyG0QIXZeCcAMvc7D6x+idyHiWRGTSEe56He+mozN1WtaU/
 BxhVK94+hC4OROBDRsgAWm0c=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 98389048b1aec167;
	Tue, 08 Dec 2026 08:46:22 +0000
X-Mizu-Trace-ID: 98389048b1aec167
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] KVM: arm64: Fixes for a vCPU caught in a disallowed AArch32 mode
Date: Tue,  8 Dec 2026 08:46:14 +0000
Message-ID: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004633_584765_ADE7500C 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi folks,

Changes since v1 [1]:
  - Kill the VM if a guest enters AArch32 when it isn't allowed. (Marc)
  - New patches to kill a protected VM in that case as well.

If a guest enters AArch32 when it isn't allowed, KVM lets the VMM
initialize the vCPU again. With NV, that can free the VNCR page that
the virtual timer still reads. This series kills the VM instead.

The series kills a protected VM in that case as well, which KVM doesn't
do today. For that, the host tests the VM's ID_AA64PFR0_EL1 for AArch32
at EL0. This also kills a non-protected VM if its VMM removed AArch32
from the register and the guest runs AArch32 code at EL0 anyway. Let me
know if you'd rather keep that guest running.

Tested on QEMU. When a protected guest drops to AArch32 EL0, KVM_RUN
fails once with -EINVAL, and with -EIO from then on. Under KASAN with
NV, v1's reproducer gets -EIO from the second KVM_ARM_VCPU_INIT and
KASAN doesn't report anything, also with only the first patch applied.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261130144438.3176276-1-fuad.tabba@linux.dev/

Fuad Tabba (4):
  KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't
    allowed
  KVM: arm64: Remove AArch32 from the host's view of protected VMs
  KVM: arm64: Update the host's copy of a protected vCPU's mode on every
    exit
  KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is
    allowed

 Documentation/arch/arm64/asymmetric-32bit.rst |  4 ++--
 arch/arm64/kvm/arm.c                          |  8 +++-----
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            | 16 ++--------------
 arch/arm64/kvm/hyp/nvhe/switch.c              | 11 +++--------
 arch/arm64/kvm/sys_regs.c                     | 11 +++++++++++
 5 files changed, 21 insertions(+), 29 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


