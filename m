Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2464606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sC0Fvfdq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDTGuCIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=; b=sC0Fvfdq4iob6NPpnytI6GymQr
	CAnBdHwErcmETqV7YTblTSM0IyQV5TGS34GUiqnyjdafqYEkz6M02PW+Pd0MtACfXJyFcoLqTQXFC
	pxLCizcteoptWhwufke44WInBxjC5wet/zpNq6QsMGcUJqns0hFSBQOec3Jzpu87qbxTrJlnXZ0OU
	UO5wW/hxaTJaEgOlI8WT7LoS2bHA/gh4ooWAqomT8B1qQUwIjPxGnjfa4FM2D9oUb8HbdvApNCOpI
	KgRgx+f8mRyOw5fALoRB0RFqDiCK4pCczqAgaGf5BrNtVaKXLBJf+x1WcauU6OVAup9mxfbmfos0V
	twM5dwVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVOQ-0000000BAN9-2SJ1;
	Tue, 15 Dec 2026 16:28:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVOM-0000000BAMT-2dkl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:28:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA9BC6191A;
	Tue, 15 Dec 2026 16:28:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797352121;
	b=jZo7Tsg3f23JzPYEFkZerIIZcNAM4oxStMtBVOcSDE01xxpl9x83HF6qKNCtfLmY+GKb
	 pvu8MOm5qdNBjLws+gGZvxMgKSzHjEa8fpH0DAvOs/bTmjG7FR9KzwOy6t/izSEKWQ+gc
	 9X+f0bU8KaBBXWpLuWc324D2DwiKc8loVNe0wbFQGH4RluNyifa8tfzbi90Rvk6EPuP4J
	 XhNvjrERZn6D+p1LOl6VHlq4gxbNdvQcRWgQg1bAg/oO18+l5A2jYVeTJkPlTzgUemGfT
	 yNXFK5rshLViy0xlD8jsEJVnlEx4jpJ18jocGs4gmP+btXTJiSXXgniVm6y3Pa2Ml3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352121;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=;
	b=Ei+yFN4RsArIrYN/GaiERG3DaQKs7HhyWw2R+ukzrtXop6NVFEqCVaiVxxJhVLzCdHbO
	 dI4m2j19DM0MrL/FaH35vem6UXnDjtCLGVBbF4yJNHIfJuQ8gdV73HxiTLnYqQQBvjWfI
	 3cRmt78fqCDu+Y2oOk4WkpVDVk/B090pGEwWHUUZ6RNrGT8CSgPcmtEMR+4T0X6llglQ3
	 F95RSEBJuhfL1jVmr1ge0UYxYnoEDtNxgiQaog4ObuKjyel6FbUO2ANp6ANusXZEUm9m+
	 Gwu/s4w1KU9ddayH19Oz5T92aZRvp8bISNtZOjFyNU8VtPp6xcURkcHW96hUud9YWnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C99161F00936;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352121;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HDTGuCIgn+bTtnC/HTQpKqinUx8ZmXgWU4m3VvNJrSJ7oVTE4nPSvC/rRLc4eTT3N
	 +cOyjJDHj57g/VwU9zOP0sybJBpoLQCJHFP0kanHhA0qmvBkfhi+cqOsC/hVAmbt3K
	 Nu5yDGzDyVJFawAnVdw3TelMyhKamTaR9fEIWb2uq2BWssLJV9PyxkdYTAwnWBaClA
	 rX2dIG7d90XWCxBkTWn737XIaqccncWnUqyyKZAgoUuWispqu4+2eI6dlmoxVgGVO5
	 /fCKnNqCyGLWFsAhzpNGyrRvLh6Cg3E3F4Wm5go4/XGs16dT2jxpuZnD4CUEWli/Po
	 ecd5BMu9m6EwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C78254269;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Subject: [PATCH 0/2] KVM: arm64: vgic-its: Fix ITS base address after a
 failed registration
Date: Tue, 15 Dec 2026 17:28:37 +0100
Message-Id: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQBBTqVcTFJPlbR0sjmRqE0
 rsbdfkt3tvIUBRG526jgqqmeWlwh47iTZYJrKmZfO9Pzrsj10kj62qsOaFyyfMcJD54gCRJkH4
 cArX6WTDq+3e+XP+2V7gjrt8d7fsHTOfb1nsAAAA=
X-Change-ID: 20261215-vgic-its-iodev-rollback-9eadadea0f9b
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352119; l=1628;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=rVs2ViJiKGcfNNQ8F7MGhg0w0BPrc9ABRpvlq4Ou5Po=;
 b=WGVINOIa42G8TKzOTlr7YkSHy2CFGlcIIPErn6o6Km32Nzbrj4n+L7Mk75wmuTy+T8cKa6i/X
 t40lbbBIMiwA/AIIFUyw16wTWn5V1Jopf504b/gRV2wwXUP0Bhmb3FC
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: raffaele.tranfaglia@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_register_its_iodev() records the ITS base address before it
registers the ITS frame on the MMIO bus, and does not undo it if the
registration fails, for example with -ENOSPC on a full bus. The ITS is
then left with a base address but no device on the bus: reading the
address returns it, the ITS registers stay accessible, and every later
attempt to set the address fails with -EEXIST, so a VMM cannot retry.

Patch 1 resets the base address to VGIC_ADDR_UNDEF when the
registration fails.
Patch 2 extends the vgic_init selftest to fill the MMIO bus with
coalesced MMIO zones, check that a failed ITS registration leaves the
address unset, and check that it can be set once there is room again.
It fails without patch 1.

vgic_init passes with KVM in VHE and nVHE mode, in an arm64 guest of
QEMU TCG with virtualization=on and GICv3. It is not tested on
hardware or in protected mode.

An AI coding assistant found this while reviewing the KVM/arm64 ioctl
paths with me, and helped me prepare these patches. I reviewed and
tested them myself.

---
Raffaele Tranfaglia (2):
      KVM: arm64: vgic-its: Clear the ITS base address if registration fails
      KVM: arm64: selftests: Test ITS base address retry after a full MMIO bus

 arch/arm64/kvm/vgic/vgic-its.c                |  2 +
 tools/testing/selftests/kvm/arm64/vgic_init.c | 68 +++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261215-vgic-its-iodev-rollback-9eadadea0f9b

Best regards,
--  
Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>



