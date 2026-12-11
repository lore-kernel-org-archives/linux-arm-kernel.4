Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128D3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqRrH1cl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=gEro2H/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; b=oqRrH1clvAFpk0
	zEksJX+CHFtQnJidn/WlBMpMGzaraxx2WPgUM0FbMp0wgSEXeXdty7GeAjJrjHGjMwtBk5k86CBHs
	ZOzRiztMszWKu74O3LMNjZ6UyyPFK1XYUcwv9wmuQ4V+0ULq0vG2Qq/Mg2i2IMg9GQStEylz3/Kj3
	RHh8cp+fwCLI7lsQYYk7CoPniDJnhS/VG1BGL6elDzes8xL2v7klbQiNst0gGTBW6lXyOabpL0viP
	xLqOrXSvCQSj/pZZwCM+tmBayjNTeaHFm8ztyb1oI+lLKC8d1zn23bRqXNc6QxM9mTfdmf+cRMbGR
	AICWj/0WUh4AbmWsbdsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8gw-000000023Xu-0nz1;
	Fri, 11 Dec 2026 22:02:14 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8gt-000000023X9-06pr;
	Fri, 11 Dec 2026 22:02:12 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797026522; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Gi/+p0w4YgP0c+RUMgKgLaJjPJlq2t6iHYEjj7jIIovvqYpVmw37ugnBxxDDum0nZUJsMu4G/jRD4ZW1m9cbm+Zd6lMAQC3eVgURxwE+fqFjPT8EX29pAHsNzJrtoXHMqIxrtCDOhUAxRMfy2HQYT2sTn4zZrUFz2anTmBwInnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797026522; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; 
	b=QQ7EOYyNAiNfaNbpoGrqdd1QbykVBZR0AAnDF6jfLHXxOLtCHB8ie81foO4YLp3GexnWzCOtQYG6A3oHLGMkYxmSghMzhltqgfOAzGAJrX63lEH0Z6xtBCpilldpfJqarEyTvEvgvmWCR4RB01rBIuDeYe7vPaa9LAvJtS2YyZo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=gEro2H/fUv6gfNCqetszqTicATeTJtVYwGIsQTz2xiVvPFmYJUWPC8D+EAlnWrtHlUBLAbDkXoimkjAJc4dGUZy0LyiUQOZWUnCQG83E4PlJYhaVZQQQREXUBsHAC2synV08ZlbLsEtQVg1fyNHZyTwcjaybqUH9LUA7ImUzh1M=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=AJDjArkj1z31Q0xBsF/2rTE39Vwo2u+f+L4S4dItjA8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797026518010657.0078253553837;
	Fri, 11 Dec 2026 23:01:58 +0100 (CET)
Date: Sat, 12 Dec 2026 00:01:56 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Cc: Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261211-re-sashiko-meson-pm-v2@iav.lv>
In-Reply-To: <sashiko-outbox-264487@kernel.org>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <sashiko-outbox-264487@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_140211_359032_FED44758 
X-CRM114-Status: UNSURE (   4.71  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. The broken_l1ss_resume, freeze_noirq with force and the
readback after the bit 12 pulse are real; fixed in v3, which will also
use dev->pm_domain.

The shared PHY reset on resume is real for a dual-port AXG (S400). I
have no AXG board; I'll look at keeping that reset out of the resume
path.

The double deinit after a failed resume is in dw_pcie_host_deinit(),
common to DWC drivers; not addressed in this series.

