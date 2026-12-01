Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A95B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pnm2uHIZ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X/EIRGwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kPYP5K1XjA2YbzSLJo+P82VeJ0cC56q4ftR8yZgzNj0=; b=Pnm2uHIZJTt0nGzo0TwkzPVEKK
	UBo4Ebs8lowvQHQknT+5BqxOZDVnUksNVvvLxJrsofFBfgP5s8PN78t5H3Lx+a7+sTfM2Itsv7s4H
	VlRiZH3vJ5cmIspKhG3Q4i5XJAQf171V21+BiM3FfLkUB3ZCdlbCw5UKeVe51vE618N1V654TYHfS
	Seb/ctHigYednjqU85l6G0BNs4aEjQ+qzzOOtTgAWM1TdOQUz0H9HMCsKvz55CJYAfhrVUca90cy3
	l1ZRkb/RJf9YGleDaCIL9XAium1sDWOB/tQDqcfhWUaaBQ69MKyg/IVGSwbcrumvFFhDXdlIxcSRO
	FPb93vfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOT6-00000008Le9-2NND;
	Tue, 01 Dec 2026 14:04:28 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOT3-00000008LdM-1P9E
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:04:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0CA67C2B9C7;
	Tue,  1 Dec 2026 14:04:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6993C603CB;
	Tue,  1 Dec 2026 14:04:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 66A2511EA1BA8;
	Tue, 01 Dec 2026 15:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796133855; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kPYP5K1XjA2YbzSLJo+P82VeJ0cC56q4ftR8yZgzNj0=;
	b=X/EIRGwO7XD0dlxBXte0HKno0G5i2cwkCcW/qLDgoNGorYcu4U6v2GY//AqIVWsUSjWq4i
	oMPNsW+Dd2AzALodqYpG3vaJQh8gnWjuPtDWTNSPcghQWhTP1WR0fRRzE5+GMDrhFtpKCF
	XUjmgeL/kGaE7pJ2TGwl1wg93IWzM19mIjgZKLL0loXLbrkekDypC/QXXXt8uvalWeyxp3
	6Xmz3QBopqUOdSRS8fkhG3DXXxljEUryZdvljylHLrwLe5oHKLr8oNIf6aSZj8OxzrMDsT
	lzTD5v45nMfYXNlmyxOKDPDWGVcKaGnu+w4Nn29yC4ij53Duhmprslev5ZN+8A==
Message-ID: <f231c60dd8e9f368ead6584c90e898c386a2f8a2.camel@bootlin.com>
Subject: Re: [PATCH v2] PCI: Fix root port reset lock ordering issue
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>,  Krzysztof Wilczy??ski	 <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring	 <robh@kernel.org>, Frank
 Li <Frank.Li@nxp.com>, Qiang Yu	 <qiang.yu@oss.qualcomm.com>, Manivannan
 Sadhasivam <mani@kernel.org>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Date: Tue, 01 Dec 2026 15:04:07 +0100
In-Reply-To: <aw6rVY004faf02mT@wunner.de>
References: <20261201110130.87336-1-paul.cercueil@bootlin.com>
	 <aw6rVY004faf02mT@wunner.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_060425_517002_A56B6E2D 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

Le mardi 01 d=C3=A9cembre 2026 =C3=A0 12:11 +0100, Lukas Wunner a =C3=A9cri=
t=C2=A0:
> On Tue, Dec 01, 2026 at 12:01:30PM +0100, Paul Cercueil wrote:
> > Currently, pci_host_reset_root_port() calls pci_lock_rescan_remove(),
> > to protect pci_bus_error_reset() racing against
> > pciehp_unconfigure_device().
>=20
> Per Qiang, this is necessary to avoid NOC errors when accessing devices
> during reset, not because of a race with pciehp:
>=20
> https://lore.kernel.org/r/aw6he+%2FVplrh036p@hu-qianyu-lv.qualcomm.com/

Understood. I'll leave you guys to it.

Cheers,
-Paul

