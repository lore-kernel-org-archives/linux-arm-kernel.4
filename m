Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01390606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HuBpHJjN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=C0VVpoyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=; b=HuBpHJjNegxBR6
	Gpyh+ptmRFRpGwdaJsLgiJvkBmRbTbJezxyCgGgA5VM5zTqGABDOy5bBfJfiW+dHjh6PBsA9IvZTa
	Tt3/XNQfYkJDdHl+uhpk1AHrt90LQOjISzTOIKBG2weng8oz7IwTfzf5gOAnirVj3zEeuwgLOa2Ys
	islMgYmjkk/CLZPK5idbqOnQou9usjZtmrQd1yCG+N8KOR/yW1yLcctGJoWenJIMqTGtCXh7Ur/7M
	d6YIxduFnHgUOO7IpbWIZ3nLiUFZ01aM8wzB5mdeh8NM5V7IhGJm+beUtTymqrlBAnOYw18hpnwur
	uz1snhiHeymITdzvNF5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduI3-0000000Eqlr-0In3;
	Wed, 16 Dec 2026 19:03:51 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduI0-0000000EqlA-0r9X;
	Wed, 16 Dec 2026 19:03:49 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797447821; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=MaMob3mFEWqJB34lcfuzrxc5GqE6nxqO64NFk7aRjsH2hRLfjxqVUnnVja/MjUaexpAWTzuGHV3vsIF/7VbTxu14oleOmiUQKsYYOXTuG5LITQwUHQ+oAFx1ARoD/BaCLM/BNIZzefHa/BwE7r2oecHkdjE8MGiUaacv3yItcFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797447821; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=; 
	b=AJu7wDTD+QuNBbiQEqhlAfun4G2yEMN/RxNSHFiDuouDRgpF6TjSGWHSRFwF4zX1qNkU7IeCZGeR8Y37udHHE/MtSz5gcU4YdZJaFz3T56YcLpFtnAx+CRDpQwlMsqVIk9x/0Hbf1ZAsBevaS0y7rVQfHo7uvCP9E+UfrwJt+KE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=C0VVpoynOUiKc8zSyZLykyCCCjlDgOymqyv7hWelvt9mwXCCgXa8/tMMGWQNyf5hQ/7pu18vTeqIPlC9tPnfCt91ohtn0H/HcYluue5hlICN5o1fbPsvEtShAEfmQWzsj0iVKf96unq8lCja/xlgSiL/7syNiVUP68tjmqJBTTk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=RJl6VRLT8OLNH9QukdiKKYXBw2NDqLhR4MQgJOktlgE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797447819036462.3069709941617;
	Wed, 16 Dec 2026 20:03:39 +0100 (CET)
Date: Wed, 16 Dec 2026 21:03:37 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Andrew Murray <amurray@thegoodpenguin.co.uk>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261216-205045-re-4fed118c@iav.lv>
In-Reply-To: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv> <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_110348_533673_8DA68949 
X-CRM114-Status: GOOD (  12.52  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> > On SM1 the controller sits in the PCIE power domain, which genpd
> > switches off in the noirq suspend phase.  The driver has no PM
> > callbacks, so the controller comes back unprogrammed and the first
> > config access to the Root Port after resume hangs the CPU.
> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
> domain.

The flag is per domain. genpd requires an always-on domain to be on at
init, so meson-ee-pwrc would have to power the PCIE domain at probe on
every SM1 board, also where PCIe is disabled, and genpd would never
switch it off. Setting the flag only when the bootloader left the
domain on, as the driver does for VPU, makes the fix depend on the
bootloader.

Hibernation would then rely on the boot kernel: the board is powered
off or reset after the image is written, and on restore the controller
is as the boot kernel left it. On SM1 these callbacks handle both.

Igor

