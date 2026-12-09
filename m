Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB47606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0meIkJmQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5C6r/06+FEbaMwimoAsMFU6Cj8gos9JP12cpu3qBsws=; b=0meIkJmQzbhU//
	c265w5J9vmiMhoPD013feZuXVMIrV0ire6ZukEpR50AjM79QbUEJNYFxnCpHcbOnwFmAC1Zwg+Odn
	6iYa801NUVhBKlillhsNGxzIvmpcps72lF+tiTLZc28bQuGUesam4/QwQ6Gb6feL606Rj9hq8uTQZ
	kP89SmdKe6mqytNkC21MLPnDu/GZoXx9c5MBRyucm253kGopuNsUmJ1OfWXbClqRYSRi+O+clBOLK
	sKAZc62DV93NT2JlvZA3dR2nxTLD/PU4xLtebxcfCLsYylaTWY83PyDsOTHUDfM5xEqNYSwrJJ07a
	7z3nAdA3o/a8T9Xm2quw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1w-0000000Cmbq-0iyF;
	Wed, 09 Dec 2026 17:00:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1t-0000000Cmae-2JbR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:00:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AAF162592;
	Wed,  9 Dec 2026 17:00:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014981F00A04;
	Wed,  9 Dec 2026 17:00:27 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing
 their arguments
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201113427.342670-2-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
 <20261201113427.342670-2-a.s.protopopov@gmail.com>
Date: Wed, 09 Dec 2026 22:30:24 +0530
Message-Id: <179683562435.82809.18271074707301703282.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=904;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=DFiaOFAAf3Pp7vV+agzFyz4ZTibG8kgK0142Qy5wkLE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYkrpddURA5VnqsGofB+zRwRl9FjP6BgIrY4n
 oM2FGyuxGeJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmJKwAKCRBVnxHm/pHO
 9bx+B/oCXmWG6DpQ17XDHzoiligBinSW9UOkExBSsEZRB5c6kGQ0g3SOiFohdF/1uxTM2BUAtVz
 GaFLzl37hDvAGXOJl/gEDHh6696jxfBufzy2vd49Cz2vY9HEJ39MG+ix2Lu3PLhlvm8OH9Keswm
 O3szBxMbbh2PUyCjvLpJjAEVBMKVxOi2KtBtGZ3PegM1UeBDKVwfM4QBE+Y9NILjJ8pB+euGJWP
 WeDKo/TEbHcRFlgb5hCT0ocXBNS1GwN9n7khTkPc5qhseHWQp4vWR4jMZavhP//Y9uGudC/5XE6
 O47kE4RU6hOpk+T8ZTLihqXmS9aFloLBgaqRCwoDHxgnGnRB
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 11:34 +0000, Anton Protopopov wrote:
> The of_parse_phandle_with_fixed_args() function returns the node in
> args.np with a reference. The j721e_pcie_ctrl_init() and
> j721e_enable_acspcie_refclk() functions use only the argument and
> never put the node. The j721e_pcie_ctrl_init() function runs on each
> attempt to probe and on each resume, so every system resume leaks
> one or two node references. Put the nodes after reading the
> arguments.
> 
> Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Duplicate of:
https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/cadence&id=52aea5b45089feb62135665fb6c09e5db45013ac

- Mani



