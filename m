Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FA7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSqTvIle;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtxdN/v/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RMLtevl0IyaAX3xUnQa/JhjliYQNJmmGmtGGWiHt8LQ=; b=oSqTvIleMMYw/Z
	vyQwijW4jco5pQGxYOXdFk11wqRrSxk0kz27aJsTtATSZmJKEpV9+RYJQXnNSPJ9nP/tfTTr8sL08
	L2vDYKO0Vw1cX6DXjL0dI4PLnptTd7r29t5Nq+Hzueg195F5BUghUBflWB2CWOZ2mCehjY6x2U8mG
	Mkg2Gx1OSXTDPFAV+N7tprxdb/LsybIDNqab7ESl6wyVicAPLJQjRKMxDPwDFio436pTg+RBs7Glp
	tmwBJoiRLbZ8771JFhEzDjjFpOzkzClPB81IKs+quAWyqZKa7FdF+ti2ZI7XAlZyv/D6X/frT0Kz8
	ucfcyxMByrttEo/KL8Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKp-00000000msK-3Gtk;
	Fri, 04 Dec 2026 15:36:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKf-00000000mpd-0NJG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B9F94606D;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6091F000CE;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=RMLtevl0IyaAX3xUnQa/JhjliYQNJmmGmtGGWiHt8LQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtxdN/v/bZhZH+l1AIOnkQ5g2GgOsffC9NJxQ62RBn3PtImqaFuNn3pG6NevsswiN
	 crWZ2thoBomTLk7jY6kKFNmYtcX7rW6zOEnxfm2zzxJtNrPAlq7Jk9279YC0jYPYzD
	 FZW54asetwbSPUYc3LN2dR9fG8wU7TCSkV/bItAsx2olB0BYgQbNud4CI+sfTx8T07
	 wwfQB0Ma06pY+6ePIKsAEDSfsci3e9EsT3AsdXav2sWkSeSMku73jE9ua0RvO29jc3
	 P1hdhbwH35Vl5UFXU+pAys2N2k7aBYwqq2U+AnK0kCBL45LJdF+G3epiRi9y7y+9Hu
	 hauAnq4Ngbt9g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-2Cqc;
	Fri, 04 Dec 2026 15:36:18 +0000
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
	Mark Brown <broonie@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
Date: Fri,  4 Dec 2026 15:36:10 +0000
Message-ID: <179639847313.1420428.13195913163275974743.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
References: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, broonie@kernel.org, ljs@kernel.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, stable@vger.kernel.org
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

On Sat, 28 Nov 2026 21:33:52 +0000, Mark Brown wrote:
> A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
> local emulation.  The descriptor for it uses access_vm_reg(), which
> is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
> for a read.
> 
> Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
> a straightforward read path.  For the write path this drops the use of
> kvm_toggle_cache() which checks if cache flushes or disabling of
> HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
> so a write to it cannot trigger a flush.  If the caches were already on
> we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
> present on systems with FEAT_S2FWB this should not occur, but in any
> case it would be a performance rather than correctness issue.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Handle trapped reads of SCTLR2_EL2
      commit: bafb0d70cc7982aff58fb78c08a5c69bf767c812

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



