Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8123606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BqumoB2t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8IxqkUF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wATbyDQrcO8RzKtffnQXQBHWIMiLghyv8BTcMUngp1w=; b=BqumoB2t/cFHhO
	/O0RaeP2AvPKYd5pYMq1upxgKI2Momp/59FhGNvc1iUNa1p4DHqaGzdWdoi4ZVvvR2YpTzFbC9gn/
	Kpyoz4uHKEkMMAyc0b9VCZUDB5SSzTh0cKYwGtlSBUQUqMvZuVq8F/IdW4taGe6Lj4ZavGyhk8PB5
	MLjFeXv0yKWeFYEF4B/DBXtSgqADZZXNXhaqfU6CqJsUbjfsm0yqPM1iZo8jbpglpliBQsyYx/Xke
	tWbzJwAfa7B+/08to+Pj/3w2X5YizSGqt1spB8XspXKK0NFDGcTIc2bjg/5lpcDKUH1VEesFiyLxo
	8hTE6U+Ci7VHIhKsZvMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGwo-0000000C1Gb-3sGJ;
	Wed, 09 Dec 2026 12:39:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGwn-0000000C1GV-0vSV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:39:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00EA2415AA;
	Wed,  9 Dec 2026 12:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDCD1F0092B;
	Wed,  9 Dec 2026 12:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819940;
	bh=wATbyDQrcO8RzKtffnQXQBHWIMiLghyv8BTcMUngp1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=n8IxqkUFgI9thr7Z6K7NgXT0wac+fg5sX1mFV3s7K7zD4A4tzxWKLN50i3OArAHDM
	 55h7og8TRC5xpNxUbOHo2vkXc+uKuDDFUGinxm2k5bp4N9MTy0faBT9P/QoSn8dndl
	 CJ7F94v30dNDGSAIsNVoDz0YIMciJXMfp7mSsL6rUiR7gFecNzzwY3vUxaf2g5p1xi
	 VoaAFkor1ZtTOOJ6Zgytr9x2/0Oe6aL1fcjpwg3YFA0+thErcZPWkOeIyt+XtL0wcj
	 fM1CILCXkxie548mPKjNk0+J3bAMjx0yO5iiaGjQipAL6JR7AJXNa2DmW+UHlnVguz
	 J1dwo0lhriP8g==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, linux-omap@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110070944.996-1-zhaofeng2@cmss.chinamobile.com>
References: <20261110070944.996-1-zhaofeng2@cmss.chinamobile.com>
Subject: Re: [PATCH 0/2] PCI: j721e: fix OF node reference leaks
Message-Id: <179681993796.612011.3175403820565739935.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:08:57 +0530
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


On Tue, 10 Nov 2026 15:09:41 +0800, zhaofeng2 wrote:
> j721e_pcie_ctrl_init() and j721e_enable_acspcie_refclk() resolve
> syscon phandles with of_parse_phandle_with_fixed_args(), which takes
> a reference on the resolved device node.  Neither of them drops it,
> so the referenced device node is leaked at probe; and since
> j721e_pcie_resume_noirq() re-invokes j721e_pcie_ctrl_init() on every
> resume, the leaks repeat on each suspend/resume cycle.
> 
> [...]

Applied, thanks!

[1/2] PCI: j721e: Fix OF node reference leak in j721e_pcie_ctrl_init()
      commit: 52aea5b45089feb62135665fb6c09e5db45013ac
[2/2] PCI: j721e: Fix OF node reference leak in j721e_enable_acspcie_refclk()
      commit: 52aea5b45089feb62135665fb6c09e5db45013ac

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



