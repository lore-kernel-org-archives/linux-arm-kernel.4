Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD6E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XosuCtjV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=bOg1qTj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=; b=XosuCtjV9UuuJk
	+iZCUuTw4KmxIH5EHSBWQZbXT3fHixkl4AJggk9Ue2z2x6QoSSURB7VTaexbjJXt3R8ZwEQFTwEQs
	p2lkvULC2nEbgl03VVcXXcyhZek0n+XLxsXtdGf0xd5zyRAx5cs7629yZrUtc4Aj6Xz7fD1dxjXdd
	VDqhWIfM37SLzTuY96bGLIEPqbK6wpBFGVluaPS1t5C8qZBFOO1FBuFJugDruDAVNcQemFrJIiWWP
	+8ImrRhLJ8uh7HKUQhiRIBrZWtImL2nmBke27QWGz087X57Tu+Ds8D1HQa0qkziwMdeT+4jPGHJap
	u1wkWM6qIZNgyJ6TSs8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5oy-0000000Fwgl-1rMF;
	Thu, 17 Dec 2026 07:22:36 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ov-0000000FweL-0Dj2;
	Thu, 17 Dec 2026 07:22:34 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797492147; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=M+n/urD0cnb+EV6o0ahoDfc4W4gYuZqq4sYarKKakczUnLLIJZHQcKikZOvt4NuUlYS7uEc889geEtVXDQ6O7+IQFh2i8eglg1xNAO7ndSz+GQxPpgp8ghczK/fNL5W+42vp6kimbcvgWavSkSMd8c1dWSQTw8wbBi6r2BZb2k8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797492147; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=; 
	b=Lsjhsjl5jSDDfI8jgcS/w/m77kCYswGhKP2kDGnAVwfgmUyy+vCBro8xWstXsDxI9Zx2KUDOR/ePLwXO9HpEGH5d487L+LR/DjhzicOKUb1BBzMEsjSESyWNxZhS2fj/7r/uhsKST2BMsiSfBVa1XBooUE+tRs3UGG0qsYOq8n4=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=bOg1qTj8PsUJf/56VzSLprJuegijqoHR9IPZGmj1LhXnGbUzz5jPrpk99uLr4QIEr0+NOzxNWzWHyaQbRvzrl4ndLWfKmTtGWpwnlRWBolm2q7xuYYDKcbQGpeHlfxs8DZCFPyqq5kevXJaniSWB1AS3SRRUq3tSFlhfP6OBiBw=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=80NZI5WvEYbAjxiBISTewTln3GamUZUkRKM5b8ePckg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797492143864845.619122922789;
	Thu, 17 Dec 2026 08:22:23 +0100 (CET)
Date: Thu, 17 Dec 2026 09:22:22 +0200
From: Igor Velkov <iav@iav.lv>
To: Lucas Tanure <tanure@linux.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261217-090733-re-e9718c38@iav.lv>
In-Reply-To: <20261215225803.459886-1-tanure@linux.com>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <20261215225803.459886-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_232233_359940_767F7EDD 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 22:58 +0000, Lucas Tanure wrote:
> 0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
> of PCIE_CFG0 does not take the link to L2 here

On ODROID-HC4 (S905X3), v2 backported to v7.4-rc6 (plus N_FTS 255 on the
Root Port), the same pulse takes the link from L1 to L2: with the
ASM1061 unbound from its driver, LTSSM is 0x14 on entry to
meson_pcie_pme_turn_off() and 0x15 (L2_IDLE) on entry to
meson_pcie_stop_link(), 4 of 4 suspends, no timeout. So L1 itself is not
the obstacle on SM1. That leaves what differs on your side: the T7 glue
(bit 12) or the NVMe; I can test neither here.

Thanks for testing.

Igor

