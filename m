Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635B3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZdlrRxt/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJn27Mst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=puOooluSdWCyg2tLGG/A660xBWHyc5ctANFWfjlghak=; b=ZdlrRxt/UAo4E9
	LyvJeDaTrKLoCvgvAnLYCBAPVeXe6wkJfER4S+lU/UQKE979RXKXsw+YwHa4qJZOtF34lS4uUhxBJ
	8/BKCcWHF8G5grm5pg63muqPTLgC8RkHohxtzdSHZo6SctFcE3+fbmEk977ax2XG2PUBsVZgZQfj2
	xl7zA5cjN7kJvUBL/hLKTg+G3jev7bpk7p5kwLvcihiNUlaYlf1cO9HX/yadzlCfwRPGwtfQbb9bU
	HD2dQElxljeUJ0ikLEqVWGf6cz8g0lMpzD3cXV/zDTcCmsRb4lxO2h9L5SCQzAeIfE9lKhIg4gjwO
	AZp436DFDPnwO152QWcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatL6-00000008rBT-2YWy;
	Tue, 08 Dec 2026 11:26:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatKy-00000008rA4-4587
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:26:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 600C144815;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D44D1F0092B;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729184;
	bh=puOooluSdWCyg2tLGG/A660xBWHyc5ctANFWfjlghak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SJn27MstbQM1kuCC9vbEWl1uSfyuJTHgSBKgNKU+uxOmPRfXedg3UkXtJZXEHJsD1
	 /QJHOP9YtNX91qMk/2hFcTSci89dYGIaJ6k/XFiWjfl5ikpjP2cLJT0UTTcI9gH6KI
	 tOMqfI5e5811kR4OrXVR2rq/DRIlq30Vg+wuLSjeJogrR3qWjYwhvMHjR/w4VjSsBb
	 oEItOSBJ/XDbRDcRXWB/hGeQCCkmb/mGtktnQTXsUSwZuPq7sQBOzSDyM3vyANb2IP
	 U08TfT5nZBlCDm0N+nQrbyFK7nQJlhrZvgugYdOuNILkns2bmjnQB3xqzZpHnoKxM/
	 zNjXwbU5GVhng==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xatKw-00000008c1p-18tR;
	Tue, 08 Dec 2026 11:26:22 +0000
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
	Dan Carpenter <dan@pereq.eu>
Cc: Karthik Bhargavan <karthik@pereq.eu>,
	=?UTF-8?q?Cl=C3=A9ment=20Blaudeau?= <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 0/5] KVM: arm64: nv: Fix AT emulation for nested virtualization
Date: Tue,  8 Dec 2026 11:26:17 +0000
Message-ID: <179672917118.1589750.5082063808378570137.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, dan@pereq.eu, karthik@pereq.eu, clement@cryspen.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, stable@vger.kernel.org, sashiko-bot@kernel.org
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 13:08:55 +0300, Dan Carpenter wrote:
> This series fixes 3 issues found by our formal analysis at Pereq and
> two extra bugs that were found during the review process.
> 
> * VMs were potentially using the TCR2 bits which weren't intended for
>   them.
> * It turns out that guests could write to the TCR2 bits even when those
>   bits are "hidden".
> * The VMID wasn't handled correctly.  Roll over could happen before or
>   during the AT execution leading to invalid results.
> * Sashiko pointed out that we need to test ->last_vcpu_ran
> * Also ensure that ->pending_unmap isn't set
> 
> [...]

Applied to fixes, thanks!

[1/5] KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      commit: f888858a9b6a1409ee56ee2fc5c9aaa7023f7755
[2/5] KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      commit: 5dad65aaafc66ecba797d09b6cbd05f48998b2ed
[3/5] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      commit: 838cc55b3c647bec9f604ab72e770d44db26bf18
[4/5] KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      commit: 69a716894baa402b8d780ac35949182a3420f758
[5/5] KVM: arm64: nv: Check for pending unmaps in AT fast path
      commit: e409316f7bff5e6e101439727d5e080f1597f5cb

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



