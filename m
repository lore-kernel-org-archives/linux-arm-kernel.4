Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7806606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nL+m+fxq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZilW4bL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g0WD3Wg18GbtcDP1LASvbJvpngFfJSJQlppeRax50DE=; b=nL+m+fxqJPbNhf
	OcWHepLW6zOXlbzWqM125Xywy3t8OWiSN8kKEvJ8n7fD8VFWLCm1T2JlZl54mFM2kNYGPwpb0uXNg
	J4AmH9fNZRjH5qHNwsQkchN6Jw7g4uu7NcI22VkmqO84EEPhcMQsvub4HoGezyyp3ATI3Y+PYeJoI
	KesY6jkbkdIZhT/sqDmImUWscNbusgDZhAnaWN0FCdDi4YbJYrSU3x2AhLVChxytRAb5BeB602Yfk
	AOUYjTh1KL4sysuIn/eKtBTVMYM9D/+cA4Tf9cNy+fOINsDTmaVjmwrEzhXdq4sYhTQMzyRIjjfT8
	pYhtAR3plm3+c7WAAehw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGx3-0000000C1Ka-0702;
	Wed, 09 Dec 2026 12:39:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGx1-0000000C1K2-2Vok
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:39:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DC6C40223;
	Wed,  9 Dec 2026 12:39:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1FE1F00A04;
	Wed,  9 Dec 2026 12:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819955;
	bh=g0WD3Wg18GbtcDP1LASvbJvpngFfJSJQlppeRax50DE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LZilW4bLgkhWNS88tKaUW2QDoYK38CAtYcjQXhNYSUZ5NmxeiA5+ittTuq0gnhsnB
	 FBT9zLCRXJKtMndiKO6TnJl9GLk6H+KhxJVLG+hFCt/Gac1J3eltLaWknqEE124EW2
	 ueRkqq+l20GxZVEeAnHHFUn2WypMnl/9OYNWIre8+xx10p10CfkU+BUWxQ9BYH1Q8N
	 S9+UIoDOuFHkxVeiIVvOuOhbFGRtGIp2x16C6lvlrij+fHnpiJf7uu69GDbUkIVNT0
	 FATkk52kk9ruNAuWcK14r80vHKqrvACRQkSitFVzolOzwcemKyMI9VUlHPBQXhwB88
	 dtz5q4ZZ88E7w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: linux-pci@vger.kernel.org, Nishanth Menon <nm@ti.com>, 
 Santosh Shilimkar <ssantosh@kernel.org>, 
 Vignesh Raghavendra <vigneshr@ti.com>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110100955.1046-1-zhaofeng2@cmss.chinamobile.com>
References: <20261110100955.1046-1-zhaofeng2@cmss.chinamobile.com>
Subject: Re: [PATCH 0/3] PCI: keystone: Fix device node leaks in syscon
 phandle parsing
Message-Id: <179681995200.612113.6031961719570038678.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:09:12 +0530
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


On Tue, 10 Nov 2026 18:09:51 +0800, zhaofeng2 wrote:
> ks_pcie_init_id(), ks_pcie_set_mode() and ks_pcie_am654_set_mode()
> resolve the "ti,syscon-pcie-id" / "ti,syscon-pcie-mode" phandles with
> of_parse_phandle_with_fixed_args(), which takes a reference on the
> syscon device node, but none of them drops that reference after the
> register offset has been read from args.args[0], so the syscon node
> is leaked on every probe.
> 
> [...]

Applied, thanks!

[1/3] PCI: keystone: Fix device node leak in ks_pcie_init_id()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1
[2/3] PCI: keystone: Fix device node leak in ks_pcie_set_mode()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1
[3/3] PCI: keystone: Fix device node leak in ks_pcie_am654_set_mode()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



