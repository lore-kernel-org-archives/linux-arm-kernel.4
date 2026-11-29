Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24F7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 18:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N3Abbazn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Zohj1vEw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CHosJ+ehSyuIlKS5CkFkkkpdhIA53nv3qpjreEaDKUY=; b=N3AbbaznJIXpj+
	/p1Appj5ISu20BJXH8OgxdVDnxGjltSDRa7Ng+3ZbBmj+k37vEN+zUndnZPSDjd1fI8kVfUU7mpn5
	R3vYH4rc66HGZiD/D6m1yi17lgHEAgRcdVCAA7Pb5uDRSpNQeiT6ULElVzxw8EGnqY9vbtWGieXRK
	Xc/vJO3HpGRfruxsG477wPAJPV0BwLAkWMUP3bgdnM6oEeo3ow8POxsFWRjVBL4T1ueymE+XX+5uD
	44MqsdYN2eSGCSXXaiyPymuycU80IBiiRJxRK7ZLmZa5UBynZfhK2fd2abuuK0Z05JNAL6lXpaCMp
	FhMeOI4wDkDlq0cqgMRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjWF-00000002L9c-17Xg;
	Sun, 29 Nov 2026 18:20:59 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjWB-00000002L98-2nSk;
	Sun, 29 Nov 2026 18:20:58 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1795976440; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=FzTdP6i8S6LpW5J0GBHPz0EbN4BeP0yP5bsv+gW/hXklwOtslcMvBOVCZZ53jvN6M7/GPbcw/Lnj3wflqw527qozCXiV38JIlIF0OhrQ3YlqQAHcyp2l3/ufwWqKXNsPVffwvJHK7yPVxnA7tclIAdV40bpPtfnkVltZE8JxDbw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1795976440; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=CHosJ+ehSyuIlKS5CkFkkkpdhIA53nv3qpjreEaDKUY=; 
	b=lEKnYPoX0rqyBfoWSy4NAUbrR3lo5KXHNU6PXTnIGgGhTIcajyjO5vFvDEWnHSydRUGAbyGzsrlM7bChoKJoxwYX55HR6E1baGzBKmVKmUcWigB/ml1qsMic3FIX6IMf4l8iXJokFOpxJVYOxiIy0cszYxunmVp3UvUBfJ2JDXY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Zohj1vEwkjuTi519MB91VJwKiDvuGcT6WIifSQZF0+foJkfGUvlZ2DBTWGYcDltFLCzcdHLtSOOANKGCdFCDsi7gCiHwhu03CHGXENIiOH9ASHAguA5Bqr5k2plqVCIOavE9oVa6fYcohIQqfwX331R9q3pkRgdPuwIOeqWOUyY=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=CHosJ+ehSyuIlKS5CkFkkkpdhIA53nv3qpjreEaDKUY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1795976437952383.2108449917009;
	Sun, 29 Nov 2026 19:20:37 +0100 (CET)
Date: Sun, 29 Nov 2026 20:20:36 +0200
From: Igor Velkov <iav@iav.lv>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Enrique Hernández Bello <ehbello@gmail.com>, shawn.lin@rock-chips.com, lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, heiko@sntech.de, dlemoal@kernel.org, devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive delay configurable
Message-ID: <20261129-rockchip-pcie-ltssm-order-1@iav.lv>
In-Reply-To: <179596114526.2288.5995800864070065544.b4-reply@b4>
References: <20261104215848.2087944-1-ehbello@gmail.com> <20261104215848.2087944-3-ehbello@gmail.com> <179596114526.2288.5995800864070065544.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_102056_003079_1E8EA8B5 
X-CRM114-Status: UNSURE (   7.48  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 19:35 +0530, Manivannan Sadhasivam wrote:
> Basically, I just moved the LTSSM start after PERST# deassert and increased the
> status check to 1s as per the spec.

The diff does not move the start of training: rockchip_pcie_init_port()
already sets PCIE_CLIENT_LINK_TRAIN_ENABLE for the RC, in the
PCIE_CLIENT_CONFIG write before the core resets are released. The moved
write only sets the bit again, so the 1 s timeout is the only change.
To start training after PERST#, init_port() would have to clear the bit
for the RC (PCIE_CLIENT_LINK_TRAIN_DISABLE).

Enrique, a test on the ROCK Pi 4C that needs no register change:
move msleep(PCIE_T_PVPERL_MS) to before rockchip_pcie_init_port().
The pulse stays ~100 ms, but training starts only just before PERST#
is released.

--
Igor Velkov <iav@iav.lv>

