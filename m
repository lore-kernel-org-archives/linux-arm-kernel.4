Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A968A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1A1U+H6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw9xOUMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6l4tt65M3OCxHjs9Pm0ZymjQBmdgnMpzzZy2D5M+PKE=; b=N1A1U+H69EfQS0
	r84hC0VJ8nvqz4vncsjAsttYtCfTf/k+pVg/MHqyxvOLWNriygSBitKA4OxIrARZNcqbA9mlYVyD2
	QJQ0QgbLUbGBuFJUAMhLvInbCq77K+lmJyyqvQIb1BmOIBjTZGwZhB/hPHNk8ugjK9N5M8HJ468nD
	VDTkSD8tds4uyevluizypQFaHArbzYl8UnhtiML9mOsh9CqVTsrf7Avu9T41jDk/f6WKdTzyE7ePJ
	aQTFyt1tbFEpEsgjfZvSaWTgLqZFU+CembaotV7TvLkBEkeVCFtTaezJwtt7ePfiDMIao86JEz58H
	cQwyIN+mJt3eIbuEd/vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVLU-00000000my3-40DF;
	Fri, 04 Dec 2026 15:37:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKf-00000000mpe-0NGB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8275D462C7;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620201F00897;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=6l4tt65M3OCxHjs9Pm0ZymjQBmdgnMpzzZy2D5M+PKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fw9xOUMqxyzkzugs5gRnCU4lokVD2wjDRWMQ8hLyffVTZdZTdW9OmffvU6AU2z8ao
	 JXzdnfQGmzDeBpPl8XNBuNWd3fOWRxcOtowQlVMvWUDtDzcb1TVEpxkf4H5AYYhzPn
	 ehTevmE4DMtbhtcFHjyAEY8NcqvpLAXi060U2ve2B4Cq1XGDs08TPZ7OkQwLQKSAgQ
	 ow7Ipu/jMnPYoz4bi43CyfTIGvnJYD3NFWQTzBqO83OuIFq/k/42xgMJdIICEDM1x/
	 6eI6iKTBZ3DzCbHRTbYnMoMgGxtBm0J8C8soOhKIy+gDxBqiDh4vrGw7fzzFreGgHw
	 rqPiXeSA7DD8g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-13yl;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Ben Avison <bavison@riscosopen.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Akihiko Odaki <akihiko.odaki@daynix.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1
Date: Fri,  4 Dec 2026 15:36:09 +0000
Message-ID: <179639847302.1420428.15817771715875539948.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201225016.62335-1-bavison@riscosopen.org>
References: <20261201225016.62335-1-bavison@riscosopen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, bavison@riscosopen.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, akihiko.odaki@daynix.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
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

On Tue, 01 Dec 2026 22:50:16 +0000, Ben Avison wrote:
> Since commit 7af0c2534f4c ("KVM: arm64: Normalize cache configuration"),
> access_clidr() returns __vcpu_sys_reg(vcpu, r->reg), but the cp15_regs[]
> entry for the AArch32 CLIDR (MRC p15, 1, <Rt>, c0, c0, 1) names no
> register, so r->reg is 0 (__INVALID_SYSREG__) and a 32-bit EL1 guest
> reads 0: no caches, LoC 0. The register is trapped (HCR_EL2.TID2, or
> TID4 with FEAT_EVT), so the hardware's value never shows either. The
> AArch32 CLIDR is architecturally mapped to CLIDR_EL1[31:0], so it should
> read what the vCPU's CLIDR_EL1 holds, as 64-bit guests already do. Name
> CLIDR_EL1 in the entry, as its neighbour CSSELR does with CSSELR_EL1.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1
      commit: 1eca9d70e9e04e5cbd3a9efc927013b4e94ad889

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



