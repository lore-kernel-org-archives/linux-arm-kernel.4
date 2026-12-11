Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE46606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tc8lja0Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idCNNVtC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l1GllIrY9Cc2/mnAILh8h4VTEZFuQxlkUN6uRWMlTHM=; b=tc8lja0YUIAULh
	fuJN8CvYbA4Uc2Qz3iHnb9w2cP3MPgqzKRuDXqu48OrkWii+CtYenYlSrVyGLM20waiH0YB9f8BoR
	T4Hb7mKaNB5n1yNG1ixGRmV13BtLqZfU3SrsBRnvP0z9kDbjdHmUhF6C3soD9Ht3HiCyVhcifdgZb
	Fp6ax5UJvn8UP+JhOIMIsHeFGnDZKpz5tJmdHrKQ2PEh4pkaqZk3Zc9rBOf6ZFVEBU/8ndCiwKf/U
	rEiYFVFqMPZuvVp8Y0ZRd4B0CIcHsTFNhn1OdHoiEGp+qvNIWo/L1zEiuJGiR+qSzB1w9bujMVDUn
	p+Ap8scDxcC51OLhHCmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnQ-00000000PU5-2fgU;
	Fri, 11 Dec 2026 10:24:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnO-00000000PTY-3CUL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:24:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03AFF6260E;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CAA1F0093B;
	Fri, 11 Dec 2026 10:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984649;
	bh=l1GllIrY9Cc2/mnAILh8h4VTEZFuQxlkUN6uRWMlTHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=idCNNVtCpcKpZePI3TO0Ptj1r7GKhnKPIR0t81DV1klb73a42ms5WII77TZzx9FYy
	 MgZ5EjFliuPmLtrmYa1H+tJ+KnuEMiDJtItnZia+2cvPs6mD0gCIgyR4sS8lAH3jhm
	 wQJT8fTjMVCKUJiNM243MWL64Cg77sqPHh/Bp07hOO1FtvifwG/V4GonWPcwzyGWM6
	 xg68Yz5RYxwuacZTyriau+OSYETE3Af4IUdjHOx/5d5ZuMVOgDKWnhDJdue87B/PWn
	 AL23nSAliBxw4bUsmsHmxFo6Fs7PLTHe+8caJuKeCCJPikDkut8MP3T7Re4+JuelD4
	 ZJeVE68O7L0LA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnL-0000000A3gj-3J4t;
	Fri, 11 Dec 2026 10:24:07 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>
Subject: Re: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
Date: Fri, 11 Dec 2026 10:23:57 +0000
Message-ID: <179698462856.2285069.5549234774707230597.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210144152.3588019-1-fuad.tabba@linux.dev>
References: <20261210144152.3588019-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, seiden@linux.ibm.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, ljs@kernel.org, kajetan.puchalski@arm.com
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:41:52 +0000, Fuad Tabba wrote:
> KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
> invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
> can't read return -EFAULT instead. For those, KVM never retires an
> AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
> KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
> also WARNs each time check_base_s2_limits() fails, and the T0SZ range
> check leaves the syndrome at 0, an Address size fault.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
      commit: 8f63cf574140f465da4888f7c89e38e1d03c2389

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



