Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06185606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=akuy3/JE;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiQ1v8a4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=; b=akuy3/JEoaAD5P
	XB+ivWxI2nh+vmGMVlWUueail5nWQaFmQmkKCaMP2gFQHbUhrIljZ+Wy+vtRbbjA1COnu/vua2i44
	PZOr1oE+BMnVp5xkZBxS+0DPw8tvncQ39oghuCoshjT8U6mHbWnB5jSCpEnnTbnuyBoQ3fWYvvVWU
	f4yRGC8mLiDIrBxtIh3kqY63eXN1yRAEnP0nUNXUHqWnqJEwr4zFHv9j/vhSfCilCUI78IrqDhvcK
	EkUswrczNdBYsiCJUHdkm0l71kteDGn/1jneHuSXYr0O9WRCgqtfDTqq7Y26n/PGxNmyOCMfOhw96
	NkSqH4VTZEp6nKddDy5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Gb-00000006t2y-2cGA;
	Mon, 14 Dec 2026 09:22:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2GZ-00000006t2G-2ydz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:22:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E688661F97;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240162;
	b=2JrNbK5LJOfmgPnf2jqGzYua4lkvb98YLsh6UoW/4Ue7A5Fgw0XwQk/zYpsNeFDjyxCh
	 hKypBjuXWEspDyAL/sQS289V3PTH8o6GL7lRhX4mSN71XYMUSpXJ79ID43MbEhUBCEgf6
	 KK1EuYsrJ18fyLCbx6g6OAUJ305Xexw3ik0Zp16iU8ahKgpgmd/OfiSJNb+p5s1Jzo7xl
	 egesWmYKiJyvUgFvFBIUfIpV8jVBsSQM2SmdVOp0hRM69DO78BFOOdRpqXncgJqRL5YeN
	 vTVjQm/p/d/SG2rjTJi/jxw1HrfTISPMx4dsD/+yr16zSCH33OMYYnZED2ZJi28OSAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=;
	b=vkb255RKD1hN7xHg9v6iDMo09AVYf5FldgDmOrHT+g2W+fxC5mgVX5d9Q2jtK6omqLnr
	 fOUc4H+VBa0xvBi4S2YP90C37tGl9mYG3La3rUWRWYJBjaSIajJpAhfv0iYicRdJR+USf
	 gejB1/Tyxx+SvOAbqz/TQCHx/dOlLTo7bP/KjbYg8SemiXAfjyneaku5BWPbqE6zNlPO3
	 Accl5bEFZ4lh0yex/r0VYhteSvDQKUKaSBbenET3uQ0VuAT9+XFkh161KUtQWKv9t5NtL
	 CqGNXPcRnXs6nxmQqtmld2/3J/8fhD3u9vgbt3TldH6ymolmNpWI1rx5qYUp/ZZniag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8E3A1F01566;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240162;
	bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RiQ1v8a4rQzkRLASK5YKf84O/PelTS20L+ZsU2gVg7iJyTTOSH6SVBEQgiAiFUOJd
	 mVYw16g4GBIYGgWWj4dPXpiZ1dw/7/kJh+w+z3bo0IlB1til5AQ6+4bFX1+Gw7JGlH
	 gxnudRkUFBDl3z2JP+sYOQMToXXwmCaBupPyjX3M6w5BNojkxniljsry2buCjJIKHh
	 GoRqqCAe0wDiL94xhnqj3cipZ0OZrGesiB/+KrWC9bWJ1CdIXhsaItl5QvgSBPlD6Z
	 yuGM1oUpFFvRhDv9uHx5ZMmZ6+XQdWV+u12qo9bpOcbWcdsGosUH1M4uRylw+jPMQM
	 bSQ8QHyD6MACw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AF8C53AB2;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Mon, 14 Dec 2026 17:22:36 +0800
Subject: [PATCH v5 1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-1-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=1557;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=A9bYWuLzzteXRQ9OtGgi7jLr3v2reo64eNpBbI7vQRA=;
 b=1fjt6DMrZ0XNyw7oQq/C0oeM48EH2oGyWmAiZ+Cot2YbRrPd7k06RBMij5mY1W3BQ+BztGygU
 v7sWCsFIeowD6fVYn2R6VBZvzgm8c9SxGOabSxaPSY2MLoUxmlgyoB4
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: sesame_h@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marc Zyngier <maz@kernel.org>

When running on HW that supports FEAT_RAS without in-kernel support for
it, we end-up in the weird situation where some registers need to be
trapped because the guest cannot be shown any of the FEAT_RAS registers,
but the kernel doesn't know how to do that since CONFIG_ARM64_RAS_EXTN
is not selected. Bad emulation and side channels follow.

Rather than going after each and every register and complicate the code
to deal with this nonsense, mandate CONFIG_ARM64_RAS_EXTN when KVM is
enabled. Snowflakes that can't stomach the added kernel code can disable
KVM altogether, and I get some peace of mind.

Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR_EL2's TERR & TEA")
Reported-by: Minhang Zhang <zhangminhang@kylinos.cn>
Link: https://lore.kernel.org/r/20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..ed574d42700d 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -34,6 +34,7 @@ menuconfig KVM
 	select GUEST_PERF_EVENTS if PERF_EVENTS
 	select KVM_GUEST_MEMFD
 	select KVM_GENERIC_PRE_FAULT_MEMORY
+	select ARM64_RAS_EXTN
 	help
 	  Support hosting virtualized guest machines.
 

-- 
2.25.1



