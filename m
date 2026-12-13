Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FF6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuwgmD0/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGIQEK9c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JPt8UpLauNLHk37iq99hoxOoIVMa9sRtfIz/sS9OBOA=; b=BuwgmD0/nVMiYg
	wF91fAnuXpjYgjiDCsbx8wh+30sxNWfyUqz0Awa98eNRQ1aPHCYsQlE+iwl40og2Uw0mBwUG7rgC6
	Gy8tSBpokYT4ilt37WYFQzEI/KKBQtsvBffwWCTElOogQGmbErRTLHOeaIderLKA+mwcUqSbgYEfR
	1oXIWt5AmDuAF9BbHqS/gpUgqAVPwey+T0XM2TBcIPV/I8HwAmCu4D0JJlM7TA1Uz66LRHW7n7pUv
	QRx7W6VmCiHBfZef/XtyLspcwrxc1OuhOjUKIuNhAS+d7K+mkAQwNgyXZKZWAhUIWDmWC4KWwZt25
	Fq+VHt0+JchkqI1wSIXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0L-00000005eKE-2uqx;
	Sun, 13 Dec 2026 20:17:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzZ-00000005duC-22u5
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 352DF448B9;
	Sun, 13 Dec 2026 20:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7851F01562;
	Sun, 13 Dec 2026 20:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192981;
	bh=JPt8UpLauNLHk37iq99hoxOoIVMa9sRtfIz/sS9OBOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IGIQEK9cuaXiwUah2USfgEYlypWyjGxfcqOggxXNUg3+4dHGATsPOqG3yrlPSgSVC
	 wTp9LvhqeG/Ayt0e66NC3iSQAlbupGwTTUbrCfZtDtbXuUnFRc6koqtbHpBAAgY/cu
	 L8Ah+nyq6v1icJzDucJWNVjREnkD6Fv+J8xdEml4PcFXmEZInZpzTarfg2KE1eb/5E
	 Xqs0qzUpwCnDUnJSaTldWev5BxINKJWozr870XRQgLZ/RkXXg0dC1k8ybhedejGVcq
	 Vcvj5JEQBDSFMgRo/q6bp+Ys59uTphA+o+2wtk5iGccCUosU3cC/fIAdVkCTPL2kjt
	 k5PoDzOM3L2EQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/10] arm64: sysreg: More input checks in the sysreg generator
Date: Sun, 13 Dec 2026 20:15:32 +0000
Message-ID: <179717376914.1227120.16369356227326222715.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127074426.50739-1-fuad.tabba@linux.dev>
References: <20261127074426.50739-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 07:44:16 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Split the TRFCR_ELx.TS change into its own patch. (Steffen)
>   - Reworded the leading-zero error message. (Steffen)
>   - Collected tags from Steffen and Mark Brown. (thanks!)
> 
> After finding yet another bug in the sysreg file, I think it's time to
> stop filling potholes and have the generator reject them instead.
> 
> [...]

Applied to arm64 (for-next/sysregs), thanks!

[01/10] arm64: sysreg: Map MPAM1_EL12 to MPAM1_EL1
        https://git.kernel.org/arm64/c/b9d1a90058c3
[02/10] arm64: sysreg: Remove the dead range check from parse_bitdef()
        https://git.kernel.org/arm64/c/90aaea0ef0f5
[03/10] arm64: sysreg: Reject a Sysreg and a SysregFields with the same name
        https://git.kernel.org/arm64/c/9fdfea7c3c1d
[04/10] arm64: sysreg: Don't run the end-of-file checks after an error
        https://git.kernel.org/arm64/c/315e94512d65
[05/10] arm64: sysreg: Reject a Fields or Mapping line with an undefined target
        https://git.kernel.org/arm64/c/fdf0725f8cc4
[06/10] arm64: sysreg: Drop the leading zeros from the TRFCR_ELx.TS values
        https://git.kernel.org/arm64/c/fec77beed8e7
[07/10] arm64: sysreg: Reject an enum value not written at its field's width
        https://git.kernel.org/arm64/c/905c2ebe7fc8
[08/10] arm64: sysreg: Reject a macro name defined twice
        https://git.kernel.org/arm64/c/34d0b0812280
[09/10] arm64: sysreg: Reject an out-of-range register encoding
        https://git.kernel.org/arm64/c/2d111e6cf995
[10/10] arm64: sysreg: Reject a bit position written with a leading zero
        https://git.kernel.org/arm64/c/e7d1f8c9ea5f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

