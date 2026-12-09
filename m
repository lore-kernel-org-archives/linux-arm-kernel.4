Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1557D606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zu3CCx+2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7LMS5Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rDgLjd6BWCayp8xeDrsTcVNqTGE/+37hgtifXd5ofyw=; b=Zu3CCx+2F4yWjw
	Of7Rj+Pg3EDgPvTnZiFpPLEwFtp441Rw2xMGeAK6nA4TXIcrUdY6/iMvoR0WX0rB8YIgAZbjHwjHW
	1E6I/tNfhZ1SJuAMtRmNH5mxf87CFF2kZtobERsv0qAY61JB9iyoQ8RPOvCxd50Fcit76NwUBKCS3
	wwkAFZNRaoFIGNiOoGcSFzZA4sdphiaRsB/SKkDMoBhggw+mtrlVDCCmLUGgyiQiW7LDTq7OeImwy
	MkWNBl9kGwpKroMXBN308tP9JDhR4f6o2dJxpxUImQnS4X/ruchhqYkgWDhJimTkorZcwWbJR0bOf
	LiBW/rziSp4OXKILGHmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLYO-0000000CreH-0qAc;
	Wed, 09 Dec 2026 17:34:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLYK-0000000Crc6-1xom;
	Wed, 09 Dec 2026 17:34:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C9454008C;
	Wed,  9 Dec 2026 17:34:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AAA31F00A04;
	Wed,  9 Dec 2026 17:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837644;
	bh=rDgLjd6BWCayp8xeDrsTcVNqTGE/+37hgtifXd5ofyw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Q7LMS5Eo0u06WMkkkG+VHAIirO/T462BSUH/ui9CL5gfqXmu3QZaVcTDMHeYe/xx9
	 oVi5m4gJkrq7QCZ8wQSYIs0Tbwos8Cq8d9XbYZpV8JgJqlBuEGabpftq6ipnuKeqoN
	 dZKnhtGIotdKGEff4wqx+Az7PlXYTp8PcA2iF8jSazRhCP5kQwhBDQASnXNx4XFQJt
	 4JoCkAWom8nKlQig2esg2PrP/7U16KsusPiXql7/RHBxHC7qOSB5hHP7T56ZOlbRGE
	 PBmJFP9JGiWXsidr0RIfPWSGmh3q0LN92KLLSzS3B3Ok+o6H91z9xlrrwcRRKpLZIr
	 lHVcTF8Ug6XYQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
Message-Id: <179683763905.688077.195214579613918021.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 22:51:20 +0800, Yige Jiang wrote:
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
> 
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
> 
> [...]

Applied, thanks!

[1/1] PCI: mt7621: Release port reset controls on host registration failure
      commit: 2f8af638116192b9f5f0924f6ff472036195ddfb

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



