Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D51606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nbhMecht;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgQt9hGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yho7YDFGIcsO4eMbB6nUHN/844PinyvA5WTyIjnNfDU=; b=nbhMechtjlC4om
	tyY9JuBSPAGmoDTkxZNpmESCIakxryJb4o43vUUqna9w5Y871upoexjayAfZAXDDdus/bUj8v6Mfd
	VHAIdrmE5VdrNAbCGXRCwlMqW2RIDIzvMV+kt4X36v1WZS2bkPd+U+9yuNMLatlJjYiL3cpT2LEMc
	ilPH317XKDJB2qSkGy4Ug34U6zB7rwcNvOVTjvtm7RYgISsAQAG+AZq9dfhSGrQ0nn3Iou04tQAWC
	U0Zx6PcLyP2FoQqqEqXVUObwqp4LNCLsB9IFuy7H7FqO8NP9qRTza8tSkLHLk2bCOsF+YNxyjLCdn
	n42P5gN7v062vGDQxB5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnXf-00000005S8B-1sxp;
	Sun, 13 Dec 2026 17:39:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnXd-00000005S81-3EF2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:39:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20F1742360;
	Sun, 13 Dec 2026 17:39:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195131F00936;
	Sun, 13 Dec 2026 17:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183561;
	bh=Yho7YDFGIcsO4eMbB6nUHN/844PinyvA5WTyIjnNfDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgQt9hGvuf1ogUiwsJGCRSq973knG53+v56lvKAfbQIZIdi9m7h4v0dJuqpk8pt9d
	 HHFEWUjVvm1ZRazfOkZ7rKpcSeUEr24z+u8vZKxy4FeSbdQ1PbSF/r/12jM2XvCuGo
	 3y5gdlSrz3t0OkSNUnvLOZRP1P7z14SkythUPM2nFhX1mrKToGluOI59QNKrK2/g6U
	 0W18RE5hWuMOCwBgKJHPalCL1ZyIEaFwyOvsxVpdgPsEnGoy7JcjZtAakEXhQi0fyV
	 9k7ml8NNzWRehaJelYmMv51NhtEMlGrZdUYJllHwPghlekNmADREOJgQ1gIQ/nPIzW
	 JtIJDPYTcBPZg==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-next@vger.kernel.org
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Sun, 13 Dec 2026 12:39:17 -0500
Message-ID: <20261213173918.1574091-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:03:45PM +0100, Linus Walleij wrote:
> This v5 version applied for fixes!

88af039582e5 ("Merge branch 'devel' into for-next") resolves the
conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
per-controller IRQ register base") in sunxi_irq_base_reg() like this:

	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
		IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;

That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
the IRQ registers end up 0x200 too high. It should be:

	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
	       hw_bank * IRQ_MEM_SIZE;

R_PIO on the H3, H5 and A64 has a 0x400 mapping at 0x1f02c00, so there
the write that masks the IRQs in the probe lands on the next page.
sun8i-h3-orangepi-pc in qemu with earlycon:

  sun8i-h3-pinctrl 1c20800.pinctrl: initialized sunXi PIO driver
  Unable to handle kernel paging request at virtual address f09ae010 when write
  PC is at sunxi_pinctrl_init_with_flags+0xba8/0xbe4

With the second form it probes both controllers and gets as far as
mounting root.

On real boards this is before the serial console is up. KernelCI has
sun50i-a64-pine64-plus and sun50i-h5-libretech-all-h3-cc booting a tree
that merges your for-next, and since Saturday both print nothing after
"Starting kernel ...":

https://files.kernelci.org/baseline-arm64-broonie-6b1de39d1849c4b872093cf9/log.txt.gz
https://files.kernelci.org/baseline-arm64-broonie-6b1de3a61849c4b872093d00/log.txt.gz

next-20261211 still has the older for-next, so linux-next gets this on
Monday.

-- 
Thanks,
Sasha

