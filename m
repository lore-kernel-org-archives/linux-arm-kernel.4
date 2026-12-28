Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D94606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NkGvWjoU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HWIdVXuMa/M/Yk74XtYi80364HYzve0I7JVVOX/B+VI=; b=NkGvWjoUK00MLRDioNpJDYhiig
	4uWVRzFa2AZpcL9Uo9/0GPxibApy2ogvjfNxcNjosHcbbp/qd4CKgOK2QqbCbPqX3tcjpVAze97ia
	VnEuDVnhOSpBxcN0VlrsuSuO1zS9WXoWMGluoxCEUKObxYVuuJdKbcjNv352Mhqhp1iFrw1RQXI/j
	SdU2NpJWo3ET5szzXItXJwGms9rUYFlb+fwHxRSlVCXMmiUbXbE9m4fWgt202Plf8d1vambL0BFoN
	2ktjg+sDfZzLaMyxI7WSj8aYy8K5ImBppk99aKfpgiP6CEaGG+gEdqFiRZ0yDOyOEVHI/zXZ+oqKH
	nOE/PD8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHws-00000002szm-3UxF;
	Mon, 28 Dec 2026 21:08:06 +0000
Received: from fraori-sdnproxy-3.icoremail.net ([132.226.202.154])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHwo-00000002sy7-0yuf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:08:05 +0000
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEBGzxiLzzJrYjEzAA--.61061S2;
	Tue, 29 Dec 2026 05:07:35 +0800 (CST)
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
Subject: [PATCH 0/2] KVM: arm64: vgic: Enable context checking of the VPE setup lock
Date: Tue, 29 Dec 2026 05:07:17 +0800
Message-Id: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: MgGowEBGzxiLzzJrYjEzAA--.61061S2
X-Coremail-Antispam: 1UD129KBjvJXoWrtrWUZryfWF48GrWUWw4rZrb_yoW8JrWDpa
	sxJ3W3AFZ7GF4SgF4ayan3A343tw18Jr4rtrWfGw1xAF1j9ryxJ3WrtwnrurW5Wr92qrWU
	Xw4kKrn5uryUGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6F4l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUB2QDUUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAKsP
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_130802_566503_6891E86D 
X-CRM114-Status: UNSURE (   5.17  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Checking the IRS lock requirement reported by Coccinelle exposed
a build failure. Clang could not parse the queue_irq_unlock
annotation because struct vgic_irq was still incomplete.

Patch 1 moves struct irq_ops below struct vgic_irq so the annotation
can be checked. Patch 2 makes the existing IRS lock requirement
visible to the compiler at VPE setup call sites.

I independently reproduced the build failure and verified the fix
with Clang 23 on arm64 defconfig, using the following make arguments
with CONFIG_WARN_CONTEXT_ANALYSIS=y:

  CONTEXT_ANALYSIS_vgic/vgic-v5.o=y arch/arm64/kvm/vgic/vgic-v5.o

I also reran must_hold.cocci and the arm64 GCC build. The VPE
warning disappeared and the other four diagnostics were unchanged.
The tests covered compilation and static analysis only.

Developed with assistance from OpenAI Codex.

zengwenzheng (2):
  KVM: arm64: vgic: Define struct vgic_irq before struct irq_ops
  KVM: arm64: gic-v5: Annotate the IRS lock requirement for VPE setup

 arch/arm64/kvm/vgic/vgic-v5.c |  1 +
 include/kvm/arm_vgic.h        | 80 +++++++++++++++++------------------
 2 files changed, 40 insertions(+), 41 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1


