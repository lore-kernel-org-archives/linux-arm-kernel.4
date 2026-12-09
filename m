Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BE7606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H5MIUoDQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu/O04zV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WTJ0ApbprO/S2KFiKFSVuGQAYcnyfbGeT3y+V1/+UFY=; b=H5MIUoDQltK+KV
	3qy7blM7ZvrOrd+SugR2a1vmdTeWjfke3GmvLNB56tM3b9gwWTmiSZ3lXxvy1mvW+TAaPU0Z7x25W
	JTwlztpEQbcsWcV8k4Yyt6alpWlZz/2buMZu/qfjyGtPbE+x+I6CE9/eKznFUPrIWXPw07KHyss4/
	My03yomaT19CTKF9CfvX5pCUMHI/2MMk82UrSBgJgdTDuDYECW5PtUY9yRy0hhdA8qedIEs0iVPe8
	Cg6UGbIDHznCZVWt+VbEplIntsfC/uOLjv2y/690vdn8nfZ6jPuloBRzenHy05Ru6yFcgGqUqvD0N
	L+OGucjumB72U+/E7x4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXs-0000000CrJZ-3d6I;
	Wed, 09 Dec 2026 17:33:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXr-0000000CrIo-0qNP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:33:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDCBF4363E;
	Wed,  9 Dec 2026 17:33:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB5F1F00A04;
	Wed,  9 Dec 2026 17:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837614;
	bh=WTJ0ApbprO/S2KFiKFSVuGQAYcnyfbGeT3y+V1/+UFY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Xu/O04zVAs7zBelsVjdzqipEESfHlcRx2D8FPGPyClp1PtkWEZpmAjVdFcREQLUSE
	 oOUK08NbzjAYCjKFDVMHbTRw5j0lT6c29Pdel4SA0KyBDl9oEsTSetzVjwNlzm7UxP
	 fzDAAcLZh22xijFSVykM2JQaQrNaTd46Ig/BBS6hZ4ayf6ZYdLDOc2ZTC0yas8cj6d
	 pZ5RPBJsilkJ7Ih6s1iHBmUgP4M1D2DcIz19zV2R9x09F8sKRzJzHrPEZglLk/wwO2
	 crwtwTrqLGjp2Y2oWYt6ROFkJtEWJjDGG0A05ISaCcX8exhAu6c5u41Kx3I2V2Sx3Z
	 w7sDdhegJ1lFA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: linux-pci@vger.kernel.org, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Richard Zhu <hongxing.zhu@nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Sahil Malhotra <sahil.malhotra@nxp.com>
In-Reply-To: <20261124131432.695946-1-stefan.ghetu@nxp.com>
References: <20261124131432.695946-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Fix kernel oops on user-mode external
 aborts
Message-Id: <179683760899.687900.13689136123313269106.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:28 +0530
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 15:14:32 +0200, Stefan Ghetu wrote:
> When a user-space process (e.g., memtool) accesses an OP-TEE protected
> memory region, the SoC raises an external abort (FSR code 8). The
> imx6q_pcie_abort_handler() registered for this fault code attempts to
> decode the faulting instruction by directly dereferencing the saved PC:
> 
>     unsigned long instr = *(unsigned long *)pc;
> 
> [...]

Applied, thanks!

[1/1] PCI: imx6: Fix kernel oops on user-mode external aborts
      commit: 7d85a7415b7b98dfc50eca7dfdfdd35fdec0e725

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



