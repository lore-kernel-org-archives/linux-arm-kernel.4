Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D3C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2OHcblu0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qqpCYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/b0a+wC8q+godyDvSgLvIUyne1uSdS/SrKoSuHEq2CM=; b=2OHcblu0iUZlQA
	RmhhWryyjdK3ihu2YXMy8tYnd9hWrEDxuOzGr9Cb+vHpKszcNUIqBT4zXocb9NVGhIDEFNpaO6v9H
	20En/xTo0sBF50mbex9KDbDo0rfAQIVx3WivNgjP3O8NFLcOO0tt0MsoVF2wxsUIDrT2r+ifBPxkV
	D8lOasRXDR7a8aHa2dJwF2B9CDKiw42oNucbsACsBN3M1sXio+m1ciWOJ6CJqU685oPX55w8sb63Z
	CBSTa5VPRPpbHH8T3CnadbErmMWvf6ZFN8v7URFB/6wRy7gbzKqGvkdi00Jx2xlE/KDodftZ0E0VM
	ITafMOFQ6HF99rPVgVbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZECJ-0000000Fzrh-0xPR;
	Thu, 03 Dec 2026 21:18:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZECH-0000000FzrF-1OLo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:18:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 930DF60D29;
	Thu,  3 Dec 2026 21:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A8A1F000C2;
	Thu,  3 Dec 2026 21:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332712;
	bh=/b0a+wC8q+godyDvSgLvIUyne1uSdS/SrKoSuHEq2CM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+qqpCYL/o5dRG3yc7/3rvKKEP26tD4Rgt6Pg7nuUGdyIh7ysXSSpKvvYS+Tt64p9
	 xRC7tKYbf2/dC2avWkAImR258LK+FQQ6O7IMksNQEminlNFjLtgdh3gRsA+Mtbp3u7
	 AZp5Wdy5Q3xjTd89zcy2o/1iM1TF59p2lG8XIU5FZZnJguoli9felyRrN5h83svAeX
	 DXU5Kj4zt0PHyv8Kozwi+1SCc32Gq9ImSFAPDFwfRqVgv+GSnexxIWeAdhr7lGSDz9
	 0Of0/xav/njntO0Vjoyf3Y5Wzx+F9YtN4NYUCmJ2REsRoSsj6ZavYyCPNwS+EXZcnR
	 H3W80O0INQWQg==
From: Sven Peter <sven@kernel.org>
To: Neal Gompa <neal@gompa.dev>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Joshua Peisach <jpeisach@ubuntu.com>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Janne Grunau <j@jannau.net>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Alyssa Milburn <amilburn@zall.org>
Subject: Re: [PATCH v2 0/7] Apple M3, M3 Pro/Max/Ultra PCIe device trees
Date: Thu,  3 Dec 2026 22:18:16 +0100
Message-ID: <179633266302.37676.15809465977473533459.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261108-apple-m3-pcie-v2-0-0e5ffec71da4@jannau.net>
References: <20261108-apple-m3-pcie-v2-0-0e5ffec71da4@jannau.net>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 08 Nov 2026 15:22:34 +0100, Janne Grunau wrote:
> Hej,
> 
> this series contains the device tree changes for PCIe support on all
> M3, M3 Pro, M3 Max and M3 Ultra devices.
> The PCIe controller on these SoCs is compatible to the M2 Pro/Max one.
> So add the new per SoC compatibles to the dt-bindings and add PCIe
> device nodes for all M3, M3 Pro, M3 Max and M3 Ultra devices.
> The series contains a fix for the M3 (t8122) power-state devices tree
> nodes. A power-state required for the PCIe controller and the NVMe was
> not correctly represented. MacOS keeps this power-state always on and so
> does the device tree for M2 Pro/Max. Do the same on M3.
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/7] arm64: dts: apple: t8122: Keep ps_apcie_phy_sw always-on
      https://github.com/AsahiLinux/linux/commit/5cb176a19ebd
[2/7] dt-bindings: PCI: apple,pcie: Add M3 generation compatibles
      https://github.com/AsahiLinux/linux/commit/00fdfef7c08b
[3/7] arm64: dts: apple: t6030: Add PCIe nodes
      https://github.com/AsahiLinux/linux/commit/f21e184f6800
[4/7] arm64: dts: apple: t6031: Add PCIe nodes
      https://github.com/AsahiLinux/linux/commit/e7853274b254
[5/7] arm64: dts: apple: t8122: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/0d2fbb192c9c
[6/7] arm64: dts: apple: t603x-j514-j516: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/b6435b30e43a
[7/7] arm64: dts: apple: t6032-j575d: Add PCIe device nodes
      https://github.com/AsahiLinux/linux/commit/d86d0dd52a9d

Best regards,
-- 
Sven Peter <sven@kernel.org>


