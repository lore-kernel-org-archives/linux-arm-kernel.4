Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6001B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h147+rdV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XezDXnP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+/v04keVGNElpkV3A+Gf/vT9aMtECcWY9IW6H+I5ZN8=; b=h147+rdVF7xhGQ
	Tbbf2GB7624UhrWWDoVZpmzdOqAewtzCiqml7t0JUDtFTleGcqWhZRkOVMjregAgaPYP4y4cJm1wq
	oXeClSCM819ncm8DHpVcOMW5J+QB4ibSOmAg7wXssVB/6YXcmydziINpylQMW4SL4NzQSwf4uVB3K
	sTquxjj8QSZARtVFuC51+4LvEzMW1hWJGPKN4xj0fBPuc9Fmbm6ibdK9ySNbAdlNU0x+ygky3MEQR
	v1bWqJWCL8uUSVdOviaBzWk8WsZMy7razFtHAUsOntBuBDuX4MP5AjLtaQ0IrEoasM4PaPKKuhuPL
	FzsCtyn6L6pV/zndryIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVL6-00000000mvB-1Xjo;
	Fri, 04 Dec 2026 15:36:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKf-00000000mpg-1X9E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1321A45F1D;
	Fri,  4 Dec 2026 15:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B781F0092C;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398581;
	bh=+/v04keVGNElpkV3A+Gf/vT9aMtECcWY9IW6H+I5ZN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XezDXnP3rNbv9a6SjOegtW22nO6U7Y61qsehtKyhMOOFjSIw/sYbdgmBIWhrd18LE
	 hUOOKl93V6hyACcQapJ569KbW+pCAyTgFZzdP+8M6KKrOmSVt4mMlw+XaiMkX5CRBp
	 JEDakAkDrrA2CWmjB5ZhjanBhyaZsYx7pEX5p3R0tkvatb6gt+ZYrICxHObmDNwanu
	 szzYoBzQNjPE2nYDuGHW3Hpm6hKr0boAspxdJ+rxDlrOMT4aXVEVEt+bsYSOCgZLBa
	 mUYMSDWhjZwftp9jj98zlnO6KAnyzOkwsfM5b5bmREQy9DHeSTVA8+jSYcZnhk+w0n
	 uC2RuYzS+Y38A==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKd-00000007BHq-0ODT;
	Fri, 04 Dec 2026 15:36:19 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] KVM: arm64: vgic-v3: Fix redistributor region indices above 255
Date: Fri,  4 Dec 2026 15:36:12 +0000
Message-ID: <179639847310.1420428.14982921754133566910.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, eric.auger@redhat.com, christoffer.dall@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, raffaele.tranfaglia@gmail.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 08:30:09 +0000, Raffaele Tranfaglia wrote:
> The index field of KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION is 12 bits wide,
> but kvm_vgic_addr() keeps it in a u8, so indices from 256 upwards alias
> indices 0 to 255. Reading region 256 returns region 0, the first region
> can be registered with index 256, and region 256 can never be
> registered.
> 
> Patch 1 keeps the index in a u32, the type the redistributor region
> helpers already take.
> Patch 2 extends the vgic_init selftest to cover index 256, which fails
> without patch 1.
> 
> [...]

Applied to fixes, thanks!

[1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      commit: 7aefef11bab0197242ad95f981df1a2250c74b10
[2/2] KVM: arm64: selftests: Test redistributor region indices above 255
      commit: 62e5609d453f15d4caec25d46204b957d7dc5b3a

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



